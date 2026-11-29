import unittest

from code_register import compile_code
from machine import evaluate, pair


def pair_code(first, second):
    return 4 + 4 * pair(first, second)


def prec(first, second):
    return 5 + 4 * pair(first, second)


def comp(first, second):
    return 6 + 4 * pair(first, second)


def search(code):
    return 7 + 4 * code


def execute(machine, limit):
    registers = machine["registers"].copy()
    program = machine["program"]
    pc = 0
    for _ in range(limit):
        if pc == len(program):
            return registers[0]
        match program[pc]:
            case ("inc", register, target):
                registers[register] += 1
                pc = target
            case ("dec", register, zero, positive):
                if registers[register]:
                    registers[register] -= 1
                    pc = positive
                else:
                    pc = zero
            case ("jump", target):
                pc = target
    return registers[0] if pc == len(program) else None


class RegisterCompilerTests(unittest.TestCase):
    def check_run(self, code, argument, expected, limit=300_000):
        self.assertEqual(evaluate(code, argument, 1_000)[0], expected)
        machine = compile_code(code, argument)
        self.assertEqual(execute(machine, limit), expected, (code, argument))
        self.assertEqual(machine["registers"][:2], [0, argument])
        self.assertTrue(all(value == 0 for value in machine["registers"][2:]))
        for instruction in machine["program"]:
            targets = instruction[2:] if instruction[0] == "dec" else instruction[-1:]
            self.assertTrue(all(0 <= pc <= len(machine["program"]) for pc in targets))

    def test_zero_succ_and_projections(self):
        self.check_run(0, 42, 0)
        self.check_run(1, 42, 43)
        for left, right in ((0, 0), (0, 2), (3, 0), (3, 3), (2, 3), (4, 2)):
            self.check_run(2, pair(left, right), left)
            self.check_run(3, pair(left, right), right)

    def test_pair_composition_and_diagonal(self):
        for left, right in ((0, 0), (3, 0), (0, 3), (4, 4), (2, 3), (4, 2)):
            self.check_run(pair_code(2, 3), pair(left, right), pair(left, right))
        self.check_run(comp(1, 2), pair(5, 3), 6)
        self.assertEqual(execute(compile_code(1), 200), 2)

    def test_primitive_recursion(self):
        # Base a+1. Each step adds one to the previous value.
        increment_previous = comp(1, comp(3, 3))
        code = prec(1, increment_previous)
        for a, count in ((2, 0), (2, 1), (1, 4)):
            self.check_run(code, pair(a, count), a + 1 + count)
        # With zero base, a step returning its index must yield count-1.
        code = prec(0, comp(2, 3))
        self.check_run(code, pair(3, 4), 3)

    def test_minimization_and_divergence(self):
        identity = pair_code(2, 3)
        predecessor = comp(prec(0, comp(2, 3)), pair_code(0, identity))
        subtract = prec(identity, comp(predecessor, comp(3, 3)))
        for fixed, start in ((0, 0), (3, 0), (3, 1), (1, 3)):
            self.check_run(search(subtract), pair(fixed, start), max(fixed, start))
        constant_one = comp(1, 0)
        divergent = search(constant_one)
        self.check_run(divergent, 0, None, 700)
        self.check_run(search(divergent), 0, None, 700)

    def test_compile_deep_code_without_running_it(self):
        code = 0
        for _ in range(1_050):
            code = search(code)
        machine = compile_code(code)
        self.assertTrue(machine["program"])
        self.assertEqual(machine["registers"][1], code)

    def test_reject_invalid_natural_numbers(self):
        for code in (-1, True, "0"):
            with self.assertRaises(ValueError):
                compile_code(code)
        with self.assertRaises(ValueError):
            compile_code(0, -1)


if __name__ == "__main__":
    unittest.main()