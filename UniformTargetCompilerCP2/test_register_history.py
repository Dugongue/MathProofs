"""Independent integer evaluation of the packed register-history reduction."""

from dataclasses import dataclass, replace
import unittest

from register_history import compile_registers


class TraceBuilder:
    """Interpret the elementary relations before their Diophantine lowering."""

    def __init__(self, values):
        self.inputs = iter(values)
        self.constraints = []

    def nat(self):
        value = next(self.inputs)
        self.constraints.append(type(value) is int and value >= 0)
        return value

    @staticmethod
    def const(value):
        return value

    @staticmethod
    def add(left, right):
        return left + right

    @staticmethod
    def sub(left, right):
        return left - right

    @staticmethod
    def mul(left, right):
        return left * right

    @staticmethod
    def power(base, exponent):
        return base ** exponent

    def eq(self, left, right):
        self.constraints.append(left == right)

    def lt(self, left, right):
        self.constraints.append(left < right)

    def subset_bits(self, left, right):
        self.constraints.append(left >= 0 and right >= 0 and (left & right) == left)

    def circuit(self):
        sentinel = object()
        if next(self.inputs, sentinel) is not sentinel:
            raise ValueError("unused packed history witness values")
        return all(self.constraints)


@dataclass(frozen=True)
class PackedWitness:
    steps: int
    width: int
    slots: int
    pcs: tuple
    histories: tuple
    branches: tuple
    finals: tuple

    def inputs(self):
        branch_values = tuple(mask for pair in self.branches for mask in pair)
        return (self.steps, self.width, self.slots, *self.pcs,
                *self.histories, *branch_values, *self.finals)

    def satisfies(self, machine):
        return compile_registers(machine, TraceBuilder(self.inputs()))


def run(machine, limit=20):
    """Return the deterministic instruction trace, including the halt."""
    program = machine["program"]
    registers = list(machine["registers"])
    pc = 0
    trace = []
    for _ in range(limit + 1):
        trace.append((pc, tuple(registers)))
        if pc == len(program):
            return trace
        kind, *arguments = program[pc]
        if kind == "jump":
            (pc,) = arguments
        elif kind == "inc":
            register, pc = arguments
            registers[register] += 1
        elif kind == "dec":
            register, zero, positive = arguments
            if registers[register] == 0:
                pc = zero
            else:
                registers[register] -= 1
                pc = positive
        else:
            raise ValueError(f"unknown instruction kind {kind!r}")
    raise ValueError("no halt within the test's step limit")


def pack(machine, trace, width=None):
    program = machine["program"]
    steps = len(trace) - 1
    if width is None:
        minimum_register = max(machine["registers"], default=0) + steps + 1
        width = max((minimum_register - 1).bit_length(),
                    (2 * len(program) + 2).bit_length() - 1)
    base = 1 << (width + 1)
    powers = [base ** time for time in range(len(trace))]
    pcs = tuple(sum(position for (pc, _), position in zip(trace, powers) if pc == index)
                for index in range(len(program) + 1))
    histories = tuple(sum(values[index] * position
                          for (_, values), position in zip(trace, powers))
                      for index in range(len(machine["registers"])))
    branches = []
    for index, (kind, *arguments) in enumerate(program):
        if kind != "dec":
            continue
        reg = arguments[0]
        branches.append(tuple(sum(
            position for (pc, values), position in zip(trace, powers)
            if pc == index and (values[reg] > 0) == is_positive
        ) for is_positive in (False, True)))
    return PackedWitness(steps, width, sum(powers), pcs, histories,
                         tuple(branches), trace[-1][1])


class RegisterHistoryTests(unittest.TestCase):
    def test_zero_step_halt(self):
        for registers in ([], [0, 9]):
            with self.subTest(registers=registers):
                machine = {"registers": registers, "program": []}
                trace = run(machine)
                self.assertEqual(trace, [(0, tuple(registers))])
                accepting = pack(machine, trace)
                self.assertEqual((accepting.steps, accepting.slots, accepting.pcs),
                                 (0, 1, (1,)))
                self.assertTrue(accepting.satisfies(machine))
                self.assertFalse(replace(accepting, pcs=(0,)).satisfies(machine))

    def test_increment_jump_and_independent_registers(self):
        machine = {"registers": [7, 0], "program": [("inc", 0, 1), ("jump", 2)]}
        trace = run(machine)
        self.assertEqual(trace, [(0, (7, 0)), (1, (8, 0)), (2, (8, 0))])
        accepting = pack(machine, trace)
        base = 1 << (accepting.width + 1)
        self.assertEqual(accepting.pcs, (1, base, base ** 2))
        self.assertEqual(accepting.histories, (7 + 8 * base + 8 * base ** 2, 0))
        self.assertTrue(accepting.satisfies(machine))
        self.assertFalse(replace(accepting, finals=(7, 0)).satisfies(machine))
        self.assertFalse(replace(accepting, histories=(accepting.histories[0], base))
                         .satisfies(machine))
        self.assertFalse(replace(accepting, pcs=(base, 1, base ** 2)).satisfies(machine))
        self.assertFalse(replace(accepting, pcs=(1 + base, base, base ** 2))
                         .satisfies(machine))

    def test_disjoint_conditional_routes(self):
        machine = {"registers": [1, 0], "program": [
            ("dec", 0, 2, 1),
            ("inc", 1, 3),
            ("inc", 0, 5),
            ("dec", 1, 5, 4),
            ("dec", 1, 5, 2),
        ]}
        trace = run(machine)
        self.assertEqual(trace, [
            (0, (1, 0)), (1, (0, 0)), (3, (0, 1)), (4, (0, 0)), (5, (0, 0))
        ])
        accepting = pack(machine, trace)
        base = 1 << (accepting.width + 1)
        self.assertEqual(accepting.branches, ((0, 1), (0, base ** 2), (base ** 3, 0)))
        self.assertTrue(accepting.satisfies(machine))
        self.assertFalse(replace(accepting, branches=((0, 1), (0, base ** 2),
                                                      (base ** 3, base ** 3)))
                         .satisfies(machine))

    def test_positive_and_zero_visits_to_the_same_instruction(self):
        machine = {"registers": [2], "program": [("dec", 0, 2, 1), ("jump", 0)]}
        trace = run(machine)
        self.assertEqual(trace, [(0, (2,)), (1, (1,)), (0, (1,)),
                                 (1, (0,)), (0, (0,)), (2, (0,))])
        accepting = pack(machine, trace)
        base = 1 << (accepting.width + 1)
        self.assertEqual(accepting.branches, ((base ** 4, 1 + base ** 2),))
        self.assertTrue(accepting.satisfies(machine))
        self.assertFalse(replace(accepting, branches=((1 + base ** 4, base ** 2),))
                         .satisfies(machine))

    def test_guard_and_packed_borrow_tampering(self):
        # The two guards have the same destination, so route legality alone
        # cannot detect skipping a positive decrement.
        machine = {"registers": [1], "program": [("dec", 0, 1, 1)]}
        skipped = pack(machine, [(0, (1,)), (1, (1,))])
        self.assertFalse(replace(skipped, branches=((1, 0),)).satisfies(machine))
        self.assertTrue(pack(machine, run(machine)).satisfies(machine))

        machine = {"registers": [0], "program": [("dec", 0, 1, 1)]}
        genuine = pack(machine, run(machine))
        self.assertTrue(genuine.satisfies(machine))
        base = 1 << (genuine.width + 1)
        borrowed = replace(genuine, histories=((base - 1) * base,),
                           branches=((0, 1),), finals=(base - 1,))
        self.assertFalse(borrowed.satisfies(machine))

    def test_forged_halt_of_loop(self):
        machine = {"registers": [], "program": [("jump", 0)]}
        forged = pack(machine, [(0, ()), (1, ())])
        self.assertFalse(forged.satisfies(machine))


if __name__ == "__main__":
    unittest.main()
