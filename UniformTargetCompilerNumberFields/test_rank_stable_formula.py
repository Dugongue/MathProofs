import unittest
from fractions import Fraction
from math import factorial, gcd

from dio_circuit import Builder
from rank_stable_formula import (RankStableFormula, _Fraction, _Point, compact_norm_parameters,
                                 norm_bound)
from sphere_cw import evaluate_circuit


class RationalOrderBuilder(Builder):
    """Interpret a degree-one integral-basis coordinate as a constant."""

    def const(self, value):
        if isinstance(value, (tuple, list)):
            value, = value
        return super().const(value)


def crt_nonzero(value):
    if value == 0:
        return (0, 0)
    modulus = abs(value)
    two_part = modulus & -modulus
    odd_part = modulus // two_part
    v = pow(3, -1, two_part)
    v += two_part * ((pow(2, -1, odd_part) - v) * pow(two_part, -1, odd_part) % odd_part)
    return (v, ((2 * v - 1) * (3 * v - 1)) // value)


def fraction_values(value):
    value = Fraction(value)
    return (value.numerator, value.denominator, *crt_nonzero(value.denominator))


def point_values(point):
    x, y = (0, 0) if point is None else point
    return (int(point is None), *fraction_values(x), *fraction_values(y))


def constant_fraction(builder, value):
    value = Fraction(value)
    return _Fraction(builder.const(value.numerator), builder.const(value.denominator))


def constant_point(builder, point):
    x, y = (0, 0) if point is None else point
    return _Point(builder.const(int(point is None)),
                  constant_fraction(builder, x), constant_fraction(builder, y))


def addition_values(left, right, coefficient_2=0, coefficient_4=0):
    """Produce the trace of one addition using exact scalar fraction arithmetic."""
    if left is None or right is None:
        result = left if right is None else right
        choices, slope, dx, y = (0, 0, 0), 0, 0, 0
    else:
        x, y = map(Fraction, left)
        x_right, y_right = map(Fraction, right)
        dx = x_right.numerator * x.denominator - x.numerator * x_right.denominator
        if x != x_right:
            choices = (1, 0, 0)
            slope = (y_right - y) / (x_right - x)
        elif y + y_right == 0:
            choices, slope = (0, 1, 0), 0
        else:
            choices = (0, 0, 1)
            slope = (3 * x * x + 2 * coefficient_2 * x + coefficient_4) / (2 * y)
        x_result = slope * slope - coefficient_2 - x - x_right
        result = None if choices[1] else (x_result, slope * (x - x_result) - y)
        y = y.numerator
    return result, (*point_values(result), *choices, *fraction_values(slope),
                    *crt_nonzero(dx), *crt_nonzero(y))


def parameter_values(point):
    x, y = map(Fraction, point)
    return (*point_values(point), *crt_nonzero(x.numerator), *crt_nonzero(y.numerator))


def checks(builder, witnesses):
    circuit = builder.circuit()
    assignment = dict(zip(circuit["variables"], witnesses, strict=True))
    return evaluate_circuit(circuit, assignment)[1]


def formula(exponent=1, coefficients=(0, 0, -2), denominator=1, *, compact_norm=False):
    builder = RationalOrderBuilder()
    compiled = RankStableFormula(builder, 1, coefficients, exponent, [(1,)],
                                 coefficient_denominator=denominator, compact_norm=compact_norm)
    return builder, compiled


class RankStableFormulaTests(unittest.TestCase):
    def test_addition_infinity_secant_tangency_and_vertical_lines(self):
        point = (3, 5)
        doubled = (Fraction(129, 100), Fraction(-383, 1000))
        for left, right in ((None, point), (point, None), (None, None),
                            (point, point), (point, (3, -5)), (point, doubled)):
            with self.subTest(left=left, right=right):
                builder, compiled = formula(coefficients=((0,), (0,), (-4,)), denominator=2)
                result = compiled._add_points(constant_point(builder, left),
                                              constant_point(builder, right))
                answer, witnesses = addition_values(left, right)
                compiled._same_point(result, constant_point(builder, answer))
                self.assertTrue(checks(builder, witnesses))
                self.assertFalse(checks(builder, (1 - witnesses[0], *witnesses[1:])))
        builder, compiled = formula(coefficients=(1, -2, 0))
        order_two = (0, 0)
        result = compiled._add_points(constant_point(builder, order_two),
                                      constant_point(builder, order_two))
        answer, witnesses = addition_values(order_two, order_two, 1, -2)
        self.assertIsNone(answer)
        compiled._same_point(result, constant_point(builder, None))
        self.assertTrue(checks(builder, witnesses))

    def test_known_multiplication_by_three_and_formal_parameter_ratio(self):
        # (3,5) on y²=x³−2 is nontorsion by the Nagell–Lutz divisibility test.
        point = (3, 5)
        doubled, first = addition_values(point, point)
        triple, second = addition_values(doubled, point)
        self.assertEqual(doubled, (Fraction(129, 100), Fraction(-383, 1000)))
        builder, compiled = formula(exponent=3)
        result = compiled._multiply_point(constant_point(builder, point))
        compiled._same_point(result, constant_point(builder, triple))
        self.assertTrue(checks(builder, (*first, *second)))

        builder, compiled = formula()
        output = compiled._ratio()
        expected = (-Fraction(point[0], point[1])) / (-doubled[0] / doubled[1])
        compiled._field_equal(output, constant_fraction(builder, expected))
        witnesses = (*parameter_values(point), *parameter_values(doubled),
                     *fraction_values(expected))
        self.assertTrue(checks(builder, witnesses))
        self.assertFalse(checks(builder, (*witnesses[:-4], *fraction_values(expected + 1))))

    def test_coprime_two_generator_ideal_and_local_congruence(self):
        builder, compiled = formula()
        value = _Fraction(builder.const(6), builder.const(8))
        ideal = compiled._numerator_ideal(value)
        compiled._local_congruence(builder.const(1), constant_fraction(builder, Fraction(1, 4)),
                                   ideal)
        ideal_values = (3, 0, 4, 0, -1, 0, 1, 0,
                        1, 0, 0, 0, 1, 0, 0, 0)
        congruence_values = (4, 1, -1, 0, 1, 0)
        self.assertTrue(checks(builder, (*ideal_values, *congruence_values)))
        self.assertFalse(checks(builder, (*ideal_values, 3, *congruence_values[1:])))
        self.assertFalse(checks(builder, (6, 0, 8, 0, *ideal_values[4:], *congruence_values)))

    def test_complete_active_definition_with_a_nontorsion_curve(self):
        # Over Q choose a curve whose known formal-parameter ratio is 24!.
        # This one ratio supplies both required witnesses for α=0.
        scale = factorial(norm_bound(1))
        m = scale // 2
        a4, a6 = -6 - m * m, 2 * m * m + 5
        point, other = (1, -m), (2, -1)
        discriminant_factor = 4 * a4 ** 3 + 27 * a6 ** 2
        self.assertNotEqual(discriminant_factor % (m * m), 0)  # Nagell–Lutz
        orders = []
        for prime in (5, 31):
            self.assertNotEqual(discriminant_factor % prime, 0)
            orders.append(1 + sum(
                (y * y - x ** 3 - a4 * x - a6) % prime == 0
                for x in range(prime) for y in range(prime)
            ))
        self.assertEqual(gcd(*orders), 1)  # T=1 kills the rational torsion.

        builder, compiled = formula(coefficients=(0, a4, a6))
        compiled.constrain(builder.const(0))
        ratios = (*parameter_values(other), *parameter_values(point), *fraction_values(scale))
        ideals = (scale, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0)
        divisibility = (1, 0)
        congruence = (1, 1, 0, 0, -1, 0)
        witnesses = (0, 1, *ratios, *ratios, *ideals, *divisibility, *congruence)
        self.assertTrue(checks(builder, witnesses))
        self.assertFalse(checks(builder, (*witnesses[:-6], 0, *congruence[1:])))

    def test_compact_polynomial_bound_and_exact_active_witness(self):
        self.assertEqual(compact_norm_parameters(1), (2, 9))
        self.assertEqual(compact_norm_parameters(6), (12, 129))
        n, constant = compact_norm_parameters(2)
        # Exact norms over Q(i), including values near roots and far away.
        for a in (*range(-8, 9), -10 ** 6, 10 ** 6):
            for b in (-10 ** 6, -2, -1, 1, 2, 10 ** 6):
                norm = constant ** 2
                for j in range(1, n + 1):
                    norm *= (a - j) ** 2 + b ** 2
                self.assertGreater(norm, 4 * (a * a + b * b))

        scale = factorial(norm_bound(1))
        m = scale // 2
        a4, a6 = -6 - m * m, 2 * m * m + 5
        point, other = (1, -m), (2, -1)
        ratios = (*parameter_values(other), *parameter_values(point), *fraction_values(scale))
        n, constant = compact_norm_parameters(1)
        small_h_zero = constant * factorial(n)
        ideals = (scale, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0)
        congruence = (1, 1, 0, 0, -1, 0)

        builder, compiled = formula(coefficients=(0, a4, a6), compact_norm=True)
        compiled.constrain(builder.const(0))
        scaled_divisibility = (scale // small_h_zero, 0)
        witnesses = (0, 1, *ratios, *ratios, *ideals, *scaled_divisibility, *congruence)
        self.assertTrue(checks(builder, witnesses))
        self.assertFalse(checks(builder, (0, 1, *ratios, *ratios, *ideals,
                                          scale // factorial(n), 0, *congruence)))

        for compact in (False, True):
            with self.subTest(compact=compact):
                builder, compiled = formula(coefficients=(0, a4, a6), compact_norm=compact)
                compiled.constrain_rational(builder.const(0))
                division = scale // small_h_zero if compact else 1
                coprime = (0, 1, 0, 1, 1, 0)
                active = (1, *ratios, *ratios, *coprime, division, -1)
                self.assertTrue(checks(builder, active))
                self.assertFalse(checks(builder, (*active[:-2], division + 1, -1)))
                self.assertFalse(checks(builder, (*active[:-1], 0)))

    def test_subset_exception_and_integral_basis_formula(self):
        builder, compiled = formula()
        value = builder.integer()
        compiled.constrain(value)
        variables = builder.circuit()["variables"]
        # Use the root α=1 and leave every guarded inactive witness zero.
        root_witness = (1, 1, 0, *([0] * (len(variables) - 3)))
        self.assertTrue(checks(builder, root_witness))
        self.assertFalse(checks(builder, (0, 0, *root_witness[2:])))
        for degree in (1, 2, 20):
            n = norm_bound(degree)
            self.assertGreater(n, 23 * degree)
            self.assertGreater(10 ** (n - 20 * degree), (4 * n) ** degree)


if __name__ == "__main__":
    unittest.main()
