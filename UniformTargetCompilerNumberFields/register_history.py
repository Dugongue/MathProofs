"""Translate a register machine's finite accepting history into integral circuit equations."""

from dio_circuit import Builder


def compile_registers(machine, builder=None):
    """Use jump, inc and guarded dec with an implicit halt at the end of the program."""
    initial = machine["registers"]
    program = machine["program"]
    if any(type(v) is not int or v < 0 for v in initial):
        raise ValueError("Initial registers must be natural numbers")
    c = builder if builder is not None else Builder()
    zero, one, two = [c.const(n) for n in range(3)]
    def total(wires):
        ans = zero
        for wire in wires:
            ans = c.add(ans, wire)
        return ans

    # Each base-Q digit contains one snapshot. Half the digit is reserved
    # for the indicator of a nonzero register value.
    steps, width = c.nat(), c.nat()
    half = c.power(two, width)
    base = c.mul(two, half)
    c.lt(c.add(c.const(max(initial, default=0)), steps), half)
    c.lt(c.const(2 * len(program) + 2), base)
    last = c.power(base, steps)
    end = c.mul(base, last)
    slots = c.nat()
    c.eq(c.mul(c.sub(base, one), slots), c.sub(end, one))
    low_mask = c.mul(c.sub(half, one), slots)
    full_mask = c.mul(c.sub(base, one), slots)
    pcs = [c.nat() for _ in range(len(program) + 1)]
    for pc in pcs:
        c.subset_bits(pc, slots)
    c.eq(total(pcs), slots)
    c.eq(pcs[-1], last)
    histories = [c.nat() for _ in initial]
    markers = [c.add(h, low_mask) for h in histories]
    for h in histories:
        c.subset_bits(h, low_mask)

    arrivals = [[] for _ in pcs]
    increments = [[] for _ in initial]
    decrements = [[] for _ in initial]
    def target(index):
        if type(index) is not int or not 0 <= index < len(pcs):
            raise ValueError("Bad instruction target")
        return index
    def register(index):
        if type(index) is not int or not 0 <= index < len(initial):
            raise ValueError("Bad register index")
        return index

    for pc, instruction in zip(pcs, program):
        kind, *args = instruction
        if kind == "jump":
            (destination,) = args
            arrivals[target(destination)].append(pc)
        elif kind == "inc":
            reg, destination = args
            increments[register(reg)].append(pc)
            arrivals[target(destination)].append(pc)
        elif kind == "dec":
            reg, if_zero, if_positive = args
            register(reg)
            z, p = c.nat(), c.nat()
            for branch in (z, p):
                c.subset_bits(branch, slots)
            c.eq(c.add(z, p), pc)
            c.subset_bits(c.mul(half, p), markers[reg])
            c.subset_bits(c.mul(half, z), c.sub(full_mask, markers[reg]))
            arrivals[target(if_zero)].append(z)
            arrivals[target(if_positive)].append(p)
            decrements[reg].append(p)
        else:
            raise ValueError("Unknown instruction")
    for index, incoming in enumerate(arrivals):
        c.eq(pcs[index], c.add(one if index == 0 else zero, c.mul(base, total(incoming))))
    for init, h, inc, dec in zip(initial, histories, increments, decrements):
        final_value = c.nat()
        c.lt(final_value, half)
        c.eq(c.add(c.add(h, c.mul(end, final_value)), c.mul(base, total(dec))),
             c.add(c.add(c.mul(base, h), c.const(init)), c.mul(base, total(inc))))
    return c.circuit()
