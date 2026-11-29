from copy import deepcopy
from fractions import Fraction
from importlib.util import find_spec
from itertools import chain, islice
import unittest

from rank_stable import (RationalArithmetic, nontorsion_stages, rank_one_extension_stages,
                         rank_one_exact_local_stages, rank_stable_twist_stages,
                         selmer_upper_stages, verify_nontorsion,
                         verify_rank_one_extension, verify_selmer_upper, verify_stable_twist)
from rank_stable_sage import _vectors


def first_claim(stream, count):
    return next(claim for claim in islice(stream, count) if claim is not None)


class RankStableTests(unittest.TestCase):
    def setUp(self):
        self.field = RationalArithmetic()

    def test_certified_stable_twist_over_rationals(self):
        class TinySearch(RationalArithmetic):
            @staticmethod
            def integral_elements():
                return chain(map(Fraction, (0, -7, 3)),
                             (value for value in RationalArithmetic.integral_elements()
                              if value not in (0, -7, 3)))

        certificate = first_claim(rank_stable_twist_stages(TinySearch()), 600)
        self.assertEqual(certificate["positive"]["point"], (Fraction(-1), Fraction(4)))
        self.assertEqual(certificate["rank_zero_twist"]["survivors"], 4)
        self.assertTrue(verify_stable_twist(self.field, certificate))

    def test_direct_rank_one_certificate(self):
        certificate = first_claim(rank_one_extension_stages(
            self.field, self.field, lambda x: x, (0, 7, -3)), 40)
        self.assertTrue(verify_rank_one_extension(self.field, self.field, lambda x: x, certificate))
        self.assertEqual(certificate["extension_upper"]["survivors"], 8)
        self.assertFalse(verify_rank_one_extension(self.field, self.field, lambda x: 2 * x,
                                                   certificate))

    def test_local_and_global_certificate_tampering(self):
        upper = first_claim(selmer_upper_stages(self.field, (0, -7, 3), 2), 30)
        self.assertTrue(verify_selmer_upper(self.field, upper))
        one, *rest = upper["exclusions"]
        self.assertFalse(verify_selmer_upper(self.field, {**upper, "exclusions": (one, one, *rest)}))
        (_, second), kind, place, precision = one
        fake = (((Fraction(0), second), kind, place, precision), *rest)
        self.assertFalse(verify_selmer_upper(self.field, {**upper, "exclusions": fake}))
        point = first_claim(nontorsion_stages(self.field, (0, 7, -3)), 30)
        self.assertTrue(verify_nontorsion(self.field, point))
        wrong = deepcopy(point)
        first, second = wrong["good_reductions"]
        wrong["good_reductions"] = (first, (second[0], second[1], second[2] + 1))
        self.assertFalse(verify_nontorsion(self.field, wrong))
        self.assertFalse(verify_nontorsion(self.field, {**point, "point": (0, 0)}))

    def test_finite_controls_and_alternate_square_class_representatives(self):
        positive_roots = (0, 7, -3)
        self.assertTrue(all(result is None for result in
                            selmer_upper_stages(self.field, positive_roots, 2, max_precision=3)))
        upper = first_claim(selmer_upper_stages(self.field, (0, -7, 3), 2,
                                               max_precision=3), 20)
        # A unit square at the certified prime preserves the normalized
        # finite congruence test and exercises the noncanonical lookup.
        alternatives = []
        for (first, second), kind, place, precision in upper["exclusions"]:
            scale = 2 if kind != "finite" or place != 2 else 3
            alternatives.append(((first * scale**2, second), kind, place, precision))
        self.assertTrue(verify_selmer_upper(self.field, {**upper, "exclusions": alternatives}))

    def test_complete_local_adapter_path(self):
        class ExactRationalLocal(RationalArithmetic):
            def _symbol(self, prime, value):
                a, b = value.numerator, value.denominator
                parity = 0
                while a % prime == 0:
                    a //= prime
                    parity ^= 1
                while b % prime == 0:
                    b //= prime
                    parity ^= 1
                modulus = 8 if prime == 2 else prime
                residue = a * pow(b, -1, modulus) % modulus
                unit = residue if prime == 2 else (1 if pow(residue, (prime - 1) // 2, prime) == 1 else 2)
                return parity, unit

            def local_cover_image(self, prime, roots):
                identity = self._symbol(prime, Fraction(1))
                image = {(identity, identity)}
                for i, root in enumerate(roots):
                    a, b, c = [root - value for value in roots]
                    values = [a, b, c]
                    values[i] = values[(i + 1) % 3] * values[(i + 2) % 3]
                    image.add(tuple(self._symbol(prime, value) for value in values[:2]))
                expected = 8 if prime == 2 else 4
                for point in self.field_elements():
                    if len(image) == expected:
                        return image
                    differences = tuple(point - value for value in roots)
                    if all(differences) and self._symbol(prime, differences[0] * differences[1] *
                                                          differences[2]) == identity:
                        image.add(tuple(self._symbol(prime, value) for value in differences[:2]))

            def local_cover_member(self, prime, image, first, second):
                return (self._symbol(prime, first), self._symbol(prime, second)) in image

        extension = ExactRationalLocal()
        certificate = first_claim(rank_one_exact_local_stages(
            self.field, extension, lambda x: x, (0, 7, -3), (-1, 4)), 10)
        self.assertTrue(verify_rank_one_extension(self.field, extension, lambda x: x, certificate))
        self.assertIn("complete_local", {row[1] for row in certificate["extension_upper"]["exclusions"]})
        with self.assertRaises(ValueError):
            next(rank_one_exact_local_stages(self.field, extension, lambda x: x,
                                             (0, 7, -3), (0, 0)))

    def test_sparse_field_coordinate_enumeration(self):
        self.assertEqual(len(set(_vectors(3, 2))), 18)
        self.assertTrue(all(sum(map(abs, row)) == 3 for row in _vectors(4, 3)))

    @unittest.skipUnless(find_spec("sage") is not None, "Sage runtime unavailable")
    def test_sage_backend_smoke(self):
        from sage.all import QuadraticField
        from rank_stable_sage import SageArithmetic

        field = SageArithmetic(QuadraticField(5, "a"))
        p, _ = next(field.prime_degrees())
        residue = field.quotient(p, 2)
        self.assertEqual(len(residue.elements), p.norm() ** 2)
        self.assertEqual(residue.mul(residue.one, residue.one), residue.one)
        self.assertEqual(len(field.square_classes(field.bad_primes((0, 1, 2)))),
                         len(set(field.square_classes(field.bad_primes((0, 1, 2))))))


if __name__ == "__main__":
    unittest.main()