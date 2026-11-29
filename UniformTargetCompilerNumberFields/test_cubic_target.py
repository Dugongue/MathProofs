from itertools import combinations
import json
from pathlib import Path
import subprocess
import sys
import unittest

from cubic_target import (
    _axes, _pinched_sphere, cubic_certificate, cubic_target, cubic_target_labels, match_cubic_target,
)
from generic_facets import compile_system
from junction import _orient_block


SCRIPT = Path(__file__).with_name("cubic_target.py")


class CubicTargetTests(unittest.TestCase):
    def cli(self, *args):
        result = subprocess.run([sys.executable, "-B", str(SCRIPT), *args], check=True,
                                capture_output=True, text=True, timeout=180)
        return json.loads(result.stdout)

    def test_signed_connected_sum_has_one_closed_simplicial_rim(self):
        facets, image = _pinched_sphere(((0, 1, -1), (1, 2, 1), (0, 0, -1)))
        _, _, signs = _orient_block(facets, facets[0])
        self.assertEqual(len(signs), len(facets))
        self.assertEqual(sum((-1) ** (k - 1) * len({face for facet in facets for face in combinations(facet, k)})
                             for k in range(1, 5)), 0)
        target = [set(face) for axis in _axes() for face in combinations(axis, 3)]
        self.assertTrue(all(any({image[v] for v in facet} <= face for face in target) for facet in facets))

    def test_cli_emits_concrete_maximal_facets(self):
        facets = self.cli()
        self.assertEqual(facets, cubic_target())
        self.assertEqual(max(map(len, facets)), 5)
        self.assertLess(len(facets), 6000)
        self.assertEqual(len(facets), len({tuple(face) for face in facets}))
        self.assertTrue(all(list(sorted(set(face))) == face for face in facets))

    def test_cli_verifies_cup_kernel_and_cubic_residue(self):
        report = self.cli("--verify")
        self.assertEqual(report["betti_numbers"], [1, 0, 3, 0, 3])
        self.assertEqual(report["first_relation_degree"], 4)
        self.assertEqual(report["field_polynomial"], [1, 0, 0, -2])
        expected = {(((0, 0), 1), ((1, 2), 4)), (((0, 1), 1), ((2, 2), 1)),
                    (((0, 2), 2), ((1, 1), 1))}
        self.assertEqual({tuple((tuple(monomial), value) for monomial, value in row["terms"])
                          for row in report["relations"]}, expected)
        computed = report["computed_residue"]
        self.assertEqual(len(computed["polynomial"]), 4)
        self.assertEqual(computed["kernel"], [])

    def test_certificate_relabeling_and_generic_source_assembly(self):
        original = cubic_target()
        labels = [f"v{(73 * i + 11) % 249}" for i in range(249)]
        relabeled = [[labels[v] for v in reversed(face)] for face in reversed(original)]
        self.assertEqual(cubic_target_labels(relabeled), labels)
        self.assertIsNone(cubic_target_labels(relabeled[:-1]))
        data = cubic_certificate(labels)
        self.assertEqual((data["degrees"], data["scale"], data["input_annihilator"], data["exponent"]),
                         ([2, 2], 1, 1, 2))
        target_faces = {frozenset(face) for facet in relabeled for k in range(1, len(facet) + 1)
                        for face in combinations(facet, k)}
        for _, _, mapping in data["outputs"]:
            image = dict(mapping)
            self.assertTrue(all(frozenset(image[v] for v in facet) in target_faces for facet in data["top"]))
        system = {"left_variables": ["a"], "right_variables": ["b"],
                  "equations": [{"terms": [["a", "b", 1]], "rhs_basis": [[1, 2, 1]]}]}
        instance = compile_system(data, system)
        self.assertEqual(max(map(len, instance["X"])), 5)
        image = dict(instance["f"])
        self.assertEqual(set(image), {v for face in instance["A"] for v in face})
        self.assertTrue(all(frozenset(image[v] for v in facet) in target_faces for facet in instance["A"]))

    def test_selectable_models_and_exact_parity(self):
        for m, n, count, exponent in ((3, 311, 3925, 1), (5, 435, 5561, 1), (10, 745, 9651, 2)):
            with self.subTest(m=m):
                facets = cubic_target(m)
                self.assertEqual(len(facets), count)
                labels = [f"v{n-v}" for v in range(n)]
                relabeled = [[labels[v] for v in reversed(face)] for face in reversed(facets)]
                certificate = cubic_certificate(labels, m)
                self.assertEqual(match_cubic_target(relabeled, (2, 3, 5, 10)), (m, labels))
                self.assertIsNone(match_cubic_target(relabeled, (2,)))
                self.assertEqual(certificate["tensor"][0][1][2], m)
                self.assertEqual(certificate["tensor"][1][2][2], m)
                self.assertEqual(certificate["exponent"], exponent)
        self.assertEqual(self.cli("--m", "3"), cubic_target(3))

    def test_invalid_radicands_rejected(self):
        for radicand in (True, 0, 1, -2, 8, 16, 64):
            with self.subTest(m=radicand), self.assertRaisesRegex(ValueError, "cube-free"):
                cubic_target(radicand)
        result = subprocess.run([sys.executable, "-B", str(SCRIPT), "--m", "8"],
                                capture_output=True, text=True, timeout=30)
        self.assertEqual(result.returncode, 2)
        self.assertIn("cube-free", result.stderr)


if __name__ == "__main__":
    unittest.main()
