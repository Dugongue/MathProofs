import math
import unittest

from dio_circuit import Builder
from sphere_cw import evaluate_circuit


class WitnessTrace(Builder):
    """Expose witness slots for concrete small arithmetic checks."""

    def __init__(self):
        super().__init__()
        self.slots = []

    def integer(self):
        name = super().integer()
        self.slots.append((name,))
        return name

    def nat(self):
        value = super().nat()
        roots = tuple(slot[0] for slot in self.slots[-4:])
        self.slots[-4:] = [roots]
        return value


def four_squares(value):
    pairs = {}
    for a in range(math.isqrt(value) + 1):
        for b in range(math.isqrt(value - a * a) + 1):
            pairs[a * a + b * b] = (a, b)
    for left, pair in pairs.items():
        if value - left in pairs:
            return pair + pairs[value - left]
    raise AssertionError("no four-square representation")


def assignment(builder, values, default=-1):
    raw = dict.fromkeys(builder.circuit()["variables"], default)
    for slot, value in zip(builder.slots, values):
        raw.update(zip(slot, (value,) if len(slot) == 1 else four_squares(value)))
    return raw


def pell(parameter, exponent):
    x, y = 1, 0
    for _ in range(exponent):
        x, y = parameter * x + (parameter * parameter - 1) * y, x + parameter * y
    return x, y


def positive_power_witness(base, exponent):
    wanted = base ** exponent
    w = max(base, exponent)
    parameter, wz = pell(w + 1, w)
    modulus = 2 * parameter * base - base * base - 1
    x, y = pell(parameter, exponent)
    u, v = pell(parameter, 2 * exponent * y)
    other = 1 + 4 * y * ((parameter - 1) * pow(4 * y, -1, u) % u)
    s, t = pell(other, exponent)
    return [
        wanted, 1, base - 1, 1, exponent - 1,
        w, parameter, modulus, wz // w,
        x, y, u, v, s, t, other,
        parameter - 2, y - exponent, other - 2, v - 1,
        (other - 1) // (4 * y), (other - parameter) // u, v // (y * y),
        (s - x) // u, (t - exponent) // (4 * y),
        parameter - base, (x - y * (parameter - base) - wanted) // modulus,
        modulus - wanted - 1, w - base, w - exponent,
    ]


class DiophantineCircuitTests(unittest.TestCase):
    def test_integer_operations_and_natural_slack(self):
        builder = WitnessTrace()
        n = builder.nat()
        signed = builder.integer()
        difference = builder.sub(n, signed)
        builder.eq(difference, builder.const(11))
        builder.lt(signed, n)
        builder.le(n, builder.const(7))
        values, valid = evaluate_circuit(
            builder.circuit(), assignment(builder, [7, -4, 10, 0])
        )
        self.assertTrue(valid)
        self.assertEqual(values[difference], 11)
        _, invalid = evaluate_circuit(
            builder.circuit(), assignment(builder, [7, -4, 9, 0])
        )
        self.assertFalse(invalid)

    def test_power_zero_cases_allow_inactive_witnesses(self):
        for base, exponent in ((0, 0), (0, 3), (4, 0)):
            with self.subTest(base=base, exponent=exponent):
                builder = WitnessTrace()
                output = builder.power(builder.const(base), builder.const(exponent))
                expected = int(exponent == 0)
                selectors = [int(base > 0), max(base - 1, 0),
                             int(exponent > 0), max(exponent - 1, 0)]
                witness = assignment(builder, [expected, *selectors], default=-13)
                values, valid = evaluate_circuit(builder.circuit(), witness)
                self.assertTrue(valid)
                self.assertEqual(values[output], expected)
                _, invalid = evaluate_circuit(
                    builder.circuit(), assignment(builder, [1 - expected, *selectors])
                )
                self.assertFalse(invalid)

    def test_positive_power_with_pell_witnesses(self):
        for base, exponent in ((1, 1), (2, 1)):
            with self.subTest(base=base, exponent=exponent):
                builder = WitnessTrace()
                output = builder.power(builder.const(base), builder.const(exponent))
                witness = positive_power_witness(base, exponent)
                self.assertEqual(len(witness), len(builder.slots))
                values, valid = evaluate_circuit(builder.circuit(), assignment(builder, witness))
                self.assertTrue(valid)
                self.assertEqual(values[output], base ** exponent)
                witness[0] += 1
                _, invalid = evaluate_circuit(builder.circuit(), assignment(builder, witness))
                self.assertFalse(invalid)

    def test_congruence_negative_quotient_and_zero_modulus(self):
        builder = WitnessTrace()
        builder._congruent(builder.const(1), builder.const(7), builder.const(3))
        builder._congruent(builder.const(4), builder.const(4), builder.const(0))
        _, valid = evaluate_circuit(builder.circuit(), assignment(builder, [-2, -99]))
        self.assertTrue(valid)
        builder._congruent(builder.const(4), builder.const(5), builder.const(0))
        _, valid = evaluate_circuit(builder.circuit(), assignment(builder, [-2, -99, 1]))
        self.assertFalse(valid)

    def test_subset_bits_zero_and_first_out_of_range(self):
        positive = positive_power_witness(2, 1)
        inactive_base_two = [1, 1, 1, 0, 0] + [0] * (len(positive) - 5)
        inactive_base_three = [1, 1, 2, 0, 0] + [0] * (len(positive) - 5)
        for a, expected in ((0, True), (1, False)):
            with self.subTest(a=a):
                builder = WitnessTrace()
                builder.subset_bits(builder.const(a), builder.const(0))
                position = inactive_base_two if a == 0 else positive
                divisions = ([1, 0, 0, 0, 1, 0, 0] if a == 0
                             else [0, 1, 0, 0, 0, 1, 0])
                witness = positive + position + inactive_base_three + divisions
                self.assertEqual(len(witness), len(builder.slots))
                _, valid = evaluate_circuit(builder.circuit(), assignment(builder, witness))
                self.assertEqual(valid, expected)

    def test_digit_identity_up_to_seven(self):
        for b in range(8):
            base = 2 ** (b + 1)
            expanded = (1 + base) ** b
            for a in range(10):
                digit = (expanded // base ** a) % base
                expected = math.comb(b, a) if a <= b else 0
                self.assertEqual(digit, expected)
                self.assertEqual(bool(digit % 2), a & ~b == 0)


if __name__ == "__main__":
    unittest.main()
