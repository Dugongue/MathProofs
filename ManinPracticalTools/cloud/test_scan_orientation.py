import contextlib
import csv
from fractions import Fraction as Q
import io
from itertools import combinations, product
from pathlib import Path
from random import Random
from tempfile import TemporaryDirectory
import unittest

import scan_orientation as tool


HERE = Path(__file__).resolve().parent
EX = HERE / "examples"


def point(name, normal, error=0, position=(0, 0, 0)):
    return tool.Point(name, tuple(map(Q, position)), tuple(map(Q, normal)), Q(error), {})


def independent_interval(a, b):
    corners = product(
        *((x - sample.error, x + sample.error) for sample in (a, b) for x in sample.normal)
    )
    values = [sum(c[i] * c[i + 3] for i in range(3)) for c in corners]
    return min(values), max(values)


class OrientationTests(unittest.TestCase):
    def setUp(self):
        self.generator = Random(163481)

    def test_cylinder_certifies_including_closing_edge(self):
        points = tool.read_cloud(EX / "cylinder.csv")
        edges = tool.radius_neighbors(points, Q("0.8"))
        result = tool.audit(points, edges)
        self.assertEqual((result["status"], result["neighbor_pairs"]), ("CERTIFIED", 8))
        self.assertIn(("sample-0", "sample-7"), edges)
        self.assertGreater(Q(result["minimum_aligned_dot"]), Q("0.65"))
        signs = result["orientation"]
        self.assertEqual({name for name, sign in signs.items() if sign < 0}, {"sample-2", "sample-4", "sample-5"})

    def test_off_tree_half_twist_has_an_exact_conflict(self):
        points = tool.read_cloud(EX / "half_twist.csv")
        edges = tool.radius_neighbors(points, Q("0.8"))
        full = tool.audit(points, edges)
        self.assertEqual(full["status"], "CONFLICT")
        witness = full["witness"]
        self.assertEqual(witness["type"], "sign_reversing_loop")
        self.assertEqual(witness["path"][0], witness["path"][-1])
        self.assertEqual(len(set(witness["path"])), 8)
        parity = 1
        for edge in witness["edges"]:
            low, high = independent_interval(points[edge["a"]], points[edge["b"]])
            self.assertEqual((low, high), tuple(map(Q, edge["dot_interval"])))
            sign = edge["required_sign_product"]
            self.assertTrue((sign == 1 and low > 0) or (sign == -1 and high < 0))
            parity *= sign
        self.assertEqual(parity, -1)
        for omitted in edges:
            cut = tool.audit(points, [edge for edge in edges if edge != omitted])
            self.assertEqual(cut["status"], "CERTIFIED")

    def test_crease_yields_exact_review_interval(self):
        points = tool.read_cloud(EX / "crease.csv")
        edges = tool.read_neighbors(EX / "crease_neighbors.csv", points)
        self.assertEqual(tool.audit(points, edges), {
            "status": "REVIEW", "samples": 2, "neighbor_pairs": 1,
            "isolated_samples": 0, "unresolved_pairs": 1,
            "review_pairs": [{"a": "left", "b": "right", "dot_interval": ["-131/2500", "73/1000"]}],
        })

    def test_orthogonal_corner_and_exact_zero_are_distinguished(self):
        x = point("x", (1, 0, 0))
        perpendicular = point("y", (0, 1, 0))
        uncertain = point("y", (1, 3, 0), 1)
        edge = [("x", "y")]
        conflict = tool.audit({"x": x, "y": perpendicular}, edge)
        self.assertEqual(conflict["witness"]["type"], "orthogonal_pair")
        self.assertEqual(tool.audit({"x": x, "y": uncertain}, edge)["status"], "REVIEW")

    def test_review_identifies_required_sign_from_alternate_path(self):
        points = {
            "x": point("x", (1, 0, 0), Q(1, 10)),
            "y": point("y", (0, 1, 0), Q(1, 10)),
            "middle": point("middle", (1, 1, 0), Q(1, 10)),
        }
        edges = [("middle", "x"), ("middle", "y"), ("x", "y")]
        result = tool.audit(points, edges)
        self.assertEqual(result["status"], "REVIEW")
        pair, = result["review_pairs"]
        self.assertEqual((pair["a"], pair["b"], pair["required_sign_product"]), ("x", "y", 1))

    def test_radius_hash_matches_naive_exact_search_at_negative_coordinates(self):
        for radius in (Q(1), Q(1, 2), Q(3, 2)):
            points = {
                str(i): point(str(i), (1, 0, 0), position=tuple(Q(self.generator.randrange(-9, 10), 3) for _ in range(3)))
                for i in range(80)
            }
            expected = sorted(
                (a, b) for a, b in combinations(sorted(points), 2)
                if sum((u - v) ** 2 for u, v in zip(points[a].position, points[b].position)) <= radius**2
            )
            self.assertEqual(tool.radius_neighbors(points, radius), expected)

    def test_certification_matches_brute_force_for_random_sample_networks(self):
        for run in range(120):
            points = {}
            for i in range(5):
                coords = tuple(self.generator.randrange(-4, 5) for _ in range(3))
                if max(map(abs, coords)) <= 1:
                    coords = (2, 1, 0)
                points[str(i)] = point(str(i), coords, self.generator.choice((Q(0), Q(1, 4), Q(1))))
            edges = [edge for edge in combinations(points, 2) if self.generator.random() < 0.55]
            if not edges:
                self.assertEqual(tool.audit(points, edges)["status"], "NO_NEIGHBORS")
                continue
            intervals = {(a, b): independent_interval(points[a], points[b]) for a, b in edges}
            all_flips = [dict(zip(points, bits)) for bits in product((1, -1), repeat=len(points))]
            feasible = any(all(
                low > 0 if flips[a] * flips[b] == 1 else high < 0
                for (a, b), (low, high) in intervals.items()
            ) for flips in all_flips)
            result = tool.audit(points, edges)
            self.assertEqual(result["status"] == "CERTIFIED", feasible, msg=f"run {run}")
            if feasible:
                flips = result["orientation"]
                aligned_margins = [
                    low if flips[a] * flips[b] == 1 else -high
                    for (a, b), (low, high) in intervals.items()
                ]
                self.assertEqual(Q(result["minimum_aligned_dot"]), min(aligned_margins))
            switched = {
                name: point(name, tuple(((-1) ** i) * v for v in p.normal), p.error)
                for i, (name, p) in enumerate(points.items())
            }
            self.assertEqual(tool.audit(switched, edges)["status"], result["status"])

    def test_exact_certification_of_2500_sample_grid(self):
        points = {
            f"{x},{y}": point(f"{x},{y}", (0, 0, (-1) ** (x + y)), Q(1, 50), (x, y, 0))
            for x in range(50)
            for y in range(50)
        }
        result = tool.audit(points, tool.radius_neighbors(points, Q(1)))
        self.assertEqual((result["status"], result["neighbor_pairs"]), ("CERTIFIED", 4900))
        self.assertEqual(Q(result["minimum_aligned_dot"]), Q(2399, 2500))

    def test_cli_exports_only_a_certified_input_without_overwriting(self):
        with TemporaryDirectory() as directory, contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
            output = Path(directory) / "oriented.csv"
            self.assertEqual(tool.main([str(EX / "half_twist.csv"), "--radius", "0.8", "--write-oriented", str(output)]), 1)
            self.assertFalse(output.exists())
            args = [str(EX / "cylinder.csv"), "--radius", "0.8", "--write-oriented", str(output)]
            self.assertEqual(tool.main(args), 0)
            with output.open(newline="", encoding="utf-8") as handle:
                rows = {r["id"]: r for r in csv.DictReader(handle)}
            self.assertEqual(rows["sample-2"]["applied_sign"], "-1")
            self.assertEqual(Q(rows["sample-2"]["ny"]), 1)
            self.assertEqual(rows["sample-2"]["component_root"], "sample-0")
            self.assertEqual(tool.main(args), 3)

    def test_invalid_empty_and_isolated_inputs(self):
        x = point("x", (1, 0, 0))
        result = tool.audit({"x": x}, [])
        self.assertEqual((result["status"], result["isolated_samples"]), ("NO_NEIGHBORS", 1))
        isolated = tool.audit({"x": x, "y": point("y", (1, 0, 0)), "z": point("z", (1, 0, 0))}, [("x", "y")])
        self.assertEqual((isolated["status"], isolated["component_count"], isolated["isolated_samples"]), ("CERTIFIED", 2, 1))
        with TemporaryDirectory() as directory:
            cloud = Path(directory) / "cloud.csv"
            cloud.write_text("id,x,y,z,nx,ny,nz,error\nx,0,0,0,1,0,0,1\n", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "excluding zero"):
                tool.read_cloud(cloud)
            edges = Path(directory) / "pairs.csv"
            edges.write_text("a,b\nx,x\n", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "invalid neighbor"):
                tool.read_neighbors(edges, {"x": x})


if __name__ == "__main__":
    unittest.main()