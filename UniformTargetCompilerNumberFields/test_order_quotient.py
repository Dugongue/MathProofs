from fractions import Fraction
from itertools import product
import json
import unittest

from bilinear import analyze_pairing
from order_quotient import _factor, residue_factor, residue_factors


def _multiply_in_field(a, b, polynomial):
    degree = len(polynomial) - 1
    values = [0] * (2 * degree - 1)
    for i, j in product(range(degree), repeat=2):
        values[i + j] += a[i] * b[j]
    while len(values) > degree:
        lead = values.pop()
        for shift, coefficient in enumerate(polynomial[1:], 1):
            values[-shift] -= lead * coefficient
    return values


class OrderQuotientTests(unittest.TestCase):
    def assert_field_projection(self, facts, residue):
        polynomial = residue["polynomial"]
        degree = len(polynomial) - 1
        denominator = residue["denominator"]
        columns = [[Fraction(v, denominator) for v in image] for image in residue["basis_images"]]

        def project(vector):
            return [sum(a * b for a, b in zip(vector, row, strict=True)) for row in zip(*columns)]

        self.assertEqual(project(facts["unit"]), [1] + [0] * (degree - 1))
        for i, j in product(range(len(columns)), repeat=2):
            expected = _multiply_in_field(columns[i], columns[j], polynomial)
            self.assertEqual(project(facts["table"][i][j]), expected)
        expected_generator = [-polynomial[1]] if degree == 1 else [0, 1] + [0] * (degree - 2)
        self.assertEqual(project(residue["primitive"]), expected_generator)
        self.assertEqual(len(residue["kernel"]), len(columns) - degree)
        for null in residue["kernel"] + residue["nilradical"]:
            self.assertEqual(project(null), [0] * degree)
        self.assertEqual(json.loads(json.dumps(residue)), residue)

    def test_actual_gaussian_adjoint_center(self):
        facts = analyze_pairing([[[1, 0], [0, -1]], [[0, 1], [1, 0]]])
        self.assertIsNone(facts["factor"])
        residue = residue_factor(facts)
        self.assertEqual(residue["polynomial"], [1, 0, 1])
        self.assertEqual(residue["kernel"], [])
        self.assert_field_projection(facts, residue)

    def test_actual_dual_number_adjoint_center(self):
        facts = analyze_pairing([[[1, 0], [0, 0]], [[0, 1], [1, 0]]])
        residue, = residue_factors(facts)
        self.assertEqual(residue["kernel"], residue["nilradical"])
        radical, = residue["nilradical"]
        for k in range(2):
            self.assertEqual(sum(a * b * facts["table"][i][j][k]
                                 for i, a in enumerate(radical) for j, b in enumerate(radical)), 0)
        self.assert_field_projection(facts, residue)

    def test_two_quadratic_factors_without_integer_roots(self):
        table = [[(0, 0, 0, 0) for _ in range(4)] for _ in range(4)]
        table[0][0] = (1, 0, 0, 0)
        table[0][1] = table[1][0] = (0, 1, 0, 0)
        table[1][1] = (-1, 0, 0, 0)
        table[2][2] = (0, 0, 1, 0)
        table[2][3] = table[3][2] = (0, 0, 0, 1)
        table[3][3] = (0, 0, 2, 0)
        facts = {"table": table, "unit": [1, 0, 1, 0]}
        residues = residue_factors(facts)
        self.assertEqual([r["polynomial"] for r in residues], [[1, -2, -1], [1, -2, 2]])
        for residue in residues:
            self.assert_field_projection(facts, residue)
        self.assertEqual({tuple(v) for v in residues[0]["kernel"]}, {(1, 0, 0, 0), (0, 1, 0, 0)})
        self.assertEqual({tuple(v) for v in residues[1]["kernel"]}, {(0, 0, 1, 0), (0, 0, 0, 1)})

    def test_nonmonogenic_order_requires_fractional_basis_images(self):
        # Basis (1, 2α, 2α²) with α³ = 2. Reduction modulo 2 rules out
        # generation by one integral element of the order.
        facts = {"table": [[(1, 0, 0), (0, 1, 0), (0, 0, 1)],
                           [(0, 1, 0), (0, 0, 2), (8, 0, 0)],
                           [(0, 0, 1), (8, 0, 0), (0, 4, 0)]], "unit": [1, 0, 0]}
        residue, = residue_factors(facts)
        self.assertEqual(len(residue["polynomial"]), 4)
        self.assertEqual(residue["denominator"] % 2, 0)
        self.assert_field_projection(facts, residue)

    def test_exact_higher_factors(self):
        self.assertEqual(_factor([1, 0, -1, 0, -2]), [[1, 0, -2], [1, 0, 1]])
        self.assertEqual(_factor([1, 0, 0, 0, 1]), [[1, 0, 0, 0, 1]])
        self.assertEqual(_factor([1, 0, 0, 1, 0, 0, -6]), [[1, 0, 0, -2], [1, 0, 0, 3]])


if __name__ == "__main__":
    unittest.main()
