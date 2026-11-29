"""Compile a Mathlib Nat.Partrec.Code numeral to a finite register program.

The initial registers are nonnegative integers. Register 0 is the result,
register 1 contains the input, and the remaining registers are scratch.
Execution starts at instruction 0 and halts only at len(program). An inc
adds one. A dec branches on zero, or subtracts one and takes its positive
branch. A jump just changes the instruction pointer.

Compilation traverses the finite code syntax, using Mathlib's natural pairing
only to decode syntax. The resulting instructions implement pairing, floor
square root by successive odd-number subtraction, and unpairing. They evaluate
the given code at run time, with the same termination and result as Code.eval.
"""

from machine import unpair


class _Program:
    def __init__(self, argument):
        self.registers = [0, argument]
        self.instructions = []
        self.labels = {}

    def register(self):
        index = len(self.registers)
        self.registers.append(0)
        return index

    def mark(self, label):
        self.labels[label] = len(self.instructions)

    def inc(self, register):
        self.instructions.append(("inc", register, len(self.instructions) + 1))

    def dec(self, register, zero, positive):
        self.instructions.append(("dec", register, zero, positive))

    def take(self, register, on_zero):
        self.dec(register, on_zero, len(self.instructions) + 1)

    def jump(self, target):
        self.instructions.append(("jump", target))

    def finish(self):
        def pc(target):
            return target if isinstance(target, int) else self.labels[target]

        program = []
        for instruction in self.instructions:
            match instruction:
                case ("inc", register, target):
                    program.append(("inc", register, pc(target)))
                case ("dec", register, zero, positive):
                    program.append(("dec", register, pc(zero), pc(positive)))
                case ("jump", target):
                    program.append(("jump", pc(target)))
        return {"registers": self.registers, "program": program}

    def clear(self, register):
        loop, done = object(), object()
        self.mark(loop)
        self.dec(register, done, loop)
        self.mark(done)

    def move_add(self, source, target):
        """Empty source into target, adding to any existing value."""
        loop, done = object(), object()
        self.mark(loop)
        self.take(source, done)
        self.inc(target)
        self.jump(loop)
        self.mark(done)

    def add_preserving(self, source, target):
        temporary = self.register()
        loop, done = object(), object()
        self.mark(loop)
        self.take(source, done)
        self.inc(temporary)
        self.inc(target)
        self.jump(loop)
        self.mark(done)
        self.move_add(temporary, source)

    def copy(self, source, target):
        self.clear(target)
        self.add_preserving(source, target)

    def try_subtract(self, left, right, difference, on_less, on_enough):
        """Branch on left < right, retaining the difference when sufficient."""
        pending = self.register()
        self.copy(left, difference)
        self.copy(right, pending)
        loop = object()
        self.mark(loop)
        self.take(pending, on_enough)
        self.dec(difference, on_less, loop)

    def square(self, value, result):
        pending = self.register()
        self.copy(value, pending)
        self.clear(result)
        loop, done = object(), object()
        self.mark(loop)
        self.take(pending, done)
        self.add_preserving(value, result)
        self.jump(loop)
        self.mark(done)

    def pair(self, left, right, result):
        smaller, larger, done = object(), object(), object()
        self.try_subtract(left, right, self.register(), smaller, larger)
        self.mark(smaller)
        self.square(right, result)
        self.add_preserving(left, result)
        self.jump(done)
        self.mark(larger)
        self.square(left, result)
        self.add_preserving(left, result)
        self.add_preserving(right, result)
        self.mark(done)

    def unpair(self, value, left, right):
        remainder, root, odd, trial = (self.register() for _ in range(4))
        self.copy(value, remainder)
        self.clear(root)
        self.clear(odd)
        self.inc(odd)
        loop, split, subtract = object(), object(), object()
        # At every loop head remainder = value - root² and odd = 2*root+1.
        self.mark(loop)
        self.try_subtract(remainder, odd, trial, split, subtract)
        self.mark(subtract)
        self.clear(remainder)
        self.move_add(trial, remainder)
        self.inc(root)
        self.inc(odd)
        self.inc(odd)
        self.jump(loop)

        self.mark(split)
        below, at_least, done = object(), object(), object()
        self.try_subtract(remainder, root, trial, below, at_least)
        self.mark(below)
        self.copy(remainder, left)
        self.copy(root, right)
        self.jump(done)
        self.mark(at_least)
        self.copy(root, left)
        self.copy(trial, right)
        self.mark(done)


def _emit(program, numeral, argument, result):
    """Emit one code fragment, yielding its child fragments in execution order."""
    if numeral == 0:
        program.clear(result)
    elif numeral == 1:
        program.copy(argument, result)
        program.inc(result)
    elif numeral in (2, 3):
        other = program.register()
        if numeral == 2:
            program.unpair(argument, result, other)
        else:
            program.unpair(argument, other, result)
    else:
        payload, tag = divmod(numeral - 4, 4)
        if tag == 3:
            fixed, index, inner, candidate = (program.register() for _ in range(4))
            program.unpair(argument, fixed, index)
            search, found = object(), object()
            program.mark(search)
            program.pair(fixed, index, inner)
            yield payload, inner, candidate
            program.take(candidate, found)
            program.inc(index)
            program.jump(search)
            program.mark(found)
            program.copy(index, result)
        else:
            first, second = unpair(payload)
            if tag == 0:
                left, right = program.register(), program.register()
                yield first, argument, left
                yield second, argument, right
                program.pair(left, right, result)
            elif tag == 2:
                intermediate = program.register()
                yield second, argument, intermediate
                yield first, intermediate, result
            else:
                fixed, count, index, inner, step = (program.register() for _ in range(5))
                program.unpair(argument, fixed, count)
                program.clear(index)
                yield first, fixed, result
                loop, done = object(), object()
                program.mark(loop)
                program.take(count, done)
                program.pair(index, result, inner)
                program.pair(fixed, inner, step)
                yield second, step, result
                program.inc(index)
                program.jump(loop)
                program.mark(done)


def compile_code(e, argument=None):
    """Return the register program for Code.ofNatCode(e) on argument (default e)."""
    if type(e) is not int or e < 0:
        raise ValueError("code must be a natural number")
    if argument is None:
        argument = e
    if type(argument) is not int or argument < 0:
        raise ValueError("argument must be a natural number")
    program = _Program(argument)
    pending = [_emit(program, e, 1, 0)]
    while pending:
        child = next(pending[-1], None)
        if child is None:
            pending.pop()
        else:
            pending.append(_emit(program, *child))
    return program.finish()