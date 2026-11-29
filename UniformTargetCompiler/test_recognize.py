import json
from itertools import combinations
from pathlib import Path
import subprocess
import sys
import unittest

from recognize import recognize


def sphere(dimension, initial_vertex=0):
    """Boundary of a simplex, with labels chosen for convenient wedging."""
    vertices = range(initial_vertex, initial_vertex + dimension + 2)
    return [list(face) for face in combinations(vertices, dimension + 1)]


def wedge(first_dimension, second_dimension):
    first = sphere(first_dimension)
    second = sphere(second_dimension, first_dimension + 1)
    return first + [[0 if label == first_dimension + 1 else label for label in face]
                    for face in second]


def projective_plane():
    """Kühnel's CP² from the affine-plane construction of Bagchi–Datta.

    Construction described in Gaifullin §2.4, DOI 10.4213/sm10017e.
    """
    special = [{x + 3 * y for x in range(3)} for y in range(3)]
    other = [{x + 3 * y for y in range(3)} for x in range(3)]
    for slope in (1, 2):
        for intercept in range(3):
            other.append({x + 3 * ((slope * x + intercept) % 3) for x in range(3)})
    facets = {tuple(sorted(left | right)) for left, right in combinations(other, 2)
              if left & right}
    for level, line in enumerate(special):
        next_line = special[(level + 1) % 3]
        for point in next_line:
            facets.add(tuple(sorted(line | (next_line - {point}))))
    return [list(face) for face in sorted(facets)]


def torus():
    """Three-by-three periodic square grid cut along diagonals."""
    def vertex(x, y):
        return x % 3 + 3 * (y % 3)

    facets = []
    for x in range(3):
        for y in range(3):
            diagonal = [vertex(x, y), vertex(x + 1, y + 1)]
            facets.append(diagonal + [vertex(x + 1, y)])
            facets.append(diagonal + [vertex(x, y + 1)])
    return facets


class RecognitionTests(unittest.TestCase):
    def test_even_spheres_attain_bound(self):
        for dimension in (2, 4, 6):
            with self.subTest(dimension=dimension):
                report = recognize(sphere(dimension))
                self.assertEqual(report["top_rational_cohomology_degree"], dimension)
                self.assertEqual(report["comparison_degree_limit"], 2 * dimension)
                self.assertEqual(report["first_relation_degree"], 2 * dimension)
                self.assertEqual(
                    report["first_failing_postnikov_degree_if_simply_connected"],
                    2 * dimension - 1,
                )

    def test_odd_spheres_and_contractible(self):
        for dimension in (3, 5):
            with self.subTest(dimension=dimension):
                report = recognize(sphere(dimension))
                self.assertIsNone(report["first_relation_degree"])
                self.assertEqual(report["branch_if_simply_connected"], "rational_h_space")
        report = recognize([[0, 1, 2, 3]])
        self.assertEqual(report["betti_numbers"], [1, 0, 0, 0])
        self.assertEqual(report["comparison_degree_limit"], 0)
        self.assertIsNone(report["first_relation_degree"])

    def test_odd_wedge_has_mixed_relation(self):
        report = recognize(wedge(3, 3), include_cup_table=True)
        self.assertEqual(report["betti_numbers"], [1, 0, 0, 2])
        self.assertEqual(report["indecomposable_dimensions"], [0, 0, 0, 2])
        self.assertEqual(report["first_relation_degree"], 6)
        self.assertEqual(report["cup_products"], [])

    def test_projective_plane_cup_square(self):
        report = recognize(projective_plane(), include_cup_table=True)
        self.assertEqual(report["face_counts"], [9, 36, 84, 90, 36])
        self.assertEqual(report["betti_numbers"], [1, 0, 1, 0, 1])
        self.assertEqual(report["indecomposable_dimensions"], [0, 0, 1, 0, 0])
        self.assertEqual(report["first_relation_degree"], 6)
        self.assertEqual(report["first_failing_postnikov_degree_if_simply_connected"], 5)
        self.assertEqual(len(report["cup_products"]), 1)
        self.assertEqual(report["cup_products"][0]["left"], [2, 0])
        self.assertEqual(report["cup_products"][0]["right"], [2, 0])
        wedge_report = recognize(wedge(2, 4))
        self.assertEqual(wedge_report["betti_numbers"], report["betti_numbers"])
        self.assertEqual(wedge_report["first_relation_degree"], 4)

    def test_torus_has_exterior_algebra_but_h1_obstruction(self):
        report = recognize(torus(), include_cup_table=True)
        self.assertEqual(report["betti_numbers"], [1, 2, 1])
        self.assertEqual(report["indecomposable_dimensions"], [0, 2, 0])
        self.assertIsNone(report["first_relation_degree"])
        self.assertTrue(report["rational_h1_obstruction"])
        self.assertIsNone(report["branch_if_simply_connected"])
        self.assertEqual(len(report["cup_products"]), 1)

    def test_noncanonical_vertex_order_and_disconnected_input(self):
        labels = [2, "b", 1, "isolated"]
        report = recognize(
            {"vertices": labels, "maximal_simplices": [[1, 2], ["b", 2], [1, "b"]]}
        )
        self.assertFalse(report["connected"])
        self.assertEqual(report["component_count"], 2)
        self.assertEqual(report["components"][0]["vertices"], labels[:3])
        self.assertEqual(report["components"][0]["betti_numbers"], [1, 1])
        self.assertEqual(report["components"][1]["vertices"], ["isolated"])
        self.assertEqual(report["components"][1]["betti_numbers"], [1])
        self.assertEqual(recognize([])["component_count"], 0)

    def test_rejects_invalid_facets(self):
        cases = [
            [[0, 0]],
            [[True]],
            [[0, "b"]],
            {"vertices": [0], "maximal_simplices": [[0, 1]]},
            {"vertices": [0]},
        ]
        for data in cases:
            with self.subTest(data=data):
                with self.assertRaises(ValueError):
                    recognize(data)

    def test_cli(self):
        script = Path(__file__).with_name("recognize.py")
        completed = subprocess.run(
            [sys.executable, "-B", str(script), "-", "--cup-table"],
            input=json.dumps(sphere(2)),
            text=True,
            capture_output=True,
            check=True,
        )
        result = json.loads(completed.stdout)
        self.assertEqual(result["first_relation_degree"], 4)
        self.assertEqual(result["cup_products"], [])


if __name__ == "__main__":
    unittest.main()
