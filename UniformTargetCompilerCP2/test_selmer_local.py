from fractions import Fraction
from itertools import product
from math import gcd
import unittest

from selmer_local import archimedean_soluble, finite_cover_soluble, primitive_projective_solutions


def ring(modulus):
    return (1, lambda a, b: (a + b) % modulus, lambda a, b: (a * b) % modulus,
            range(modulus), [value for value in range(modulus) if gcd(value, modulus) == 1])


def brute_projective(modulus, coefficients):
    b1, b2, b3, d21, d31 = coefficients
    normalized = set()
    for vector in product(range(modulus), repeat=4):
        unit = next((z for z in vector if gcd(z, modulus) == 1), None)
        if unit is None:
            continue
        z0, z1, z2, z3 = vector
        if ((b1 * z1 ** 2 - b2 * z2 ** 2 - d21 * z0 ** 2) % modulus or
                (b1 * z1 ** 2 - b3 * z3 ** 2 - d31 * z0 ** 2) % modulus):
            continue
        inverse = pow(unit, -1, modulus)
        normalized.add(tuple((z * inverse) % modulus for z in vector))
    return normalized


class SelmerLocalTests(unittest.TestCase):
    def test_obstruction_at_higher_dyadic_precision(self):
        # Split E has roots 0, 1, 2. The class (1,3,3) survives mod 2.
        self.assertTrue(finite_cover_soluble(*ring(2), 1, 1, 1, 1, 0))
        self.assertFalse(finite_cover_soluble(*ring(8), 1, 3, 3, 1, 2))

    def test_compatible_case_and_first_unit_at_infinity(self):
        solutions = list(primitive_projective_solutions(*ring(9), 1, 1, 1, 1, 2))
        self.assertIn((0, 1, 1, 1), solutions)
        self.assertEqual(len(solutions), len(set(solutions)))
        self.assertTrue(finite_cover_soluble(*ring(9), 1, 1, 1, 1, 2))

    def test_exact_generator_agrees_with_exhaustive_projective_normalization(self):
        for m in (4, 8, 9):
            for coefficients in ((1, 1, 1, 1, 2), (1, 3, 3, 1, 2), (2, 3, 6, 1, 2)):
                coefficients = tuple(value % m for value in coefficients)
                self.assertEqual(set(primitive_projective_solutions(*ring(m), *coefficients)),
                                 brute_projective(m, coefficients))

    def test_real_sign_interval_exactly(self):
        roots = (Fraction(1, 3), Fraction(3, 2), Fraction(8, 7))
        self.assertTrue(archimedean_soluble(roots, (1, 1, 1)))
        self.assertTrue(archimedean_soluble(roots, (1, -1, -1)))
        self.assertFalse(archimedean_soluble(roots, (-1, 1, -1)))
        with self.assertRaises(ValueError):
            archimedean_soluble(roots, (-1, 0, 1))


if __name__ == "__main__":
    unittest.main()