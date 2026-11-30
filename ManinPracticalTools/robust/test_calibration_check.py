"""Reproducible checks for exact grid calibration. Run with python -m unittest."""

from fractions import Fraction
import json
from pathlib import Path
import random
import unittest

from calibration_check import high_edges, make_scan_plan, parse_case, ray_crossing, solve, triangles


HERE = Path(__file__).parent


def make_case(x_ticks, y_ticks, response, error=(1, 1), tolerance=(0, 0), target=(0, 0)):
    return {
        "axes": [{"name": "x", "values": x_ticks}, {"name": "y", "values": y_ticks}],
        "outputs": [
            {"name": name, "target": z, "error": e, "tolerance": t}
            for name, z, e, t in zip(("a", "b"), target, error, tolerance)
        ],
        "readings": [[response(x, y) for x in x_ticks] for y in y_ticks],
    }


class CalibrationTests(unittest.TestCase):
    def test_example_and_certificate_are_reproducible(self):
        with (HERE / "lighting_example.json").open(encoding="utf-8-sig") as source:
            case = json.load(source)
        result = solve(case, localize=True)
        self.assertEqual(result["verdict"], "adaptive_exact_hit")
        cert = result["robust_exact_hit"]
        self.assertEqual(abs(cert["winding"]), 1)
        self.assertLess(Fraction(cert["dial_intervals"][0][1]) - Fraction(cert["dial_intervals"][0][0]), 60)
        error, grid = parse_case(case)[3::2]
        edges = {}
        for triangle in triangles(grid):
            for p, q in high_edges(triangle, error):
                edges[p[:2], q[:2]] = ray_crossing(p[2:], q[2:])
                edges[q[:2], p[:2]] = -edges[p[:2], q[:2]]
        loop = [tuple(map(Fraction, point)) for point in cert["closed_control_loop"]]
        self.assertEqual(loop[0], loop[-1])
        self.assertEqual(sum(edges[p, q] for p, q in zip(loop, loop[1:])), cert["winding"])

    def test_fixed_rank_one_model_with_decimal_values(self):
        result = solve(make_case([0, 4], [0, 4], lambda x, y: (x, 10), ("1/4", "1/4"), (1, 1), (2, 10)))
        safe = result["fixed_setting"]
        self.assertEqual(result["verdict"], "fixed_setting")
        self.assertIsNone(result["robust_exact_hit"])
        for interval, accepted in zip(safe["response_intervals"], [(1, 3), (9, 11)]):
            lower, upper = map(Fraction, interval)
            self.assertGreaterEqual(lower, accepted[0])
            self.assertLessEqual(upper, accepted[1])

    def test_expanded_box_touches_only_one_corner(self):
        result = solve(make_case([-4, 4], [-4, 4], lambda x, y: (x, y), (1, 1), (0, 0), (5, 5)))
        self.assertEqual(result["verdict"], "unresolved")
        possible = result["one_possible_setting"]
        self.assertEqual(possible["one_admissible_response"], ["5", "5"])
        self.assertEqual(possible["controls"], ["4", "4"])
        impossible = solve(make_case([-4, 4], [-4, 4], lambda x, y: (x, y), (1, 1), (0, 0), (0, 6)))
        self.assertEqual(impossible["verdict"], "impossible_under_envelope")

    def test_closed_error_boundary_and_just_beyond(self):
        on_edge = solve(make_case([-1, 1], [-1, 1], lambda x, y: (x, y)))
        beyond = solve(make_case([-1, 1], [-1, 1], lambda x, y: (x, y), (Fraction(1001, 1000), 1)))
        self.assertEqual(abs(on_edge["robust_exact_hit"]["winding"]), 1)
        self.assertIsNone(beyond["robust_exact_hit"])

    def test_inner_loop_winding_when_outer_boundary_is_constant(self):
        values = list(range(-2, 3))

        def response(x, y):
            return (3, 0) if max(abs(x), abs(y)) == 2 else (3 * x, 3 * y)

        cert = solve(make_case(values, values, response), localize=True)["robust_exact_hit"]
        self.assertIsNotNone(cert)
        for interval in cert["dial_intervals"]:
            self.assertGreaterEqual(Fraction(interval[0]), -1)
            self.assertLessEqual(Fraction(interval[1]), 1)

    def test_grid_search_plan_and_meter_guard_band(self):
        with (HERE / "lighting_example.json").open(encoding="utf-8-sig") as source:
            case = json.load(source)
        result = solve(case, localize=True)
        plan = result["scan_plan"]
        self.assertTrue(plan["available"])
        total = 1
        for axis in plan["axes"]:
            step = Fraction(axis["step"])
            self.assertLessEqual(step, 3)
            self.assertEqual(Fraction(axis["first"]) + axis["steps"] * step, Fraction(axis["last"]))
            total *= axis["steps"] + 1
        self.assertEqual(total, plan["total_settings"])
        self.assertEqual(plan["reading_acceptance_half_widths"], ["19/10", "14/5"])
        no_plan = make_scan_plan(result["robust_exact_hit"], (2, 3), [(1, 2), (0, 1)])
        self.assertFalse(no_plan["available"])

    def test_high_stripe_with_no_winding(self):
        result = solve(make_case([-2, 2], [-1, 1], lambda x, y: (x, 1)))
        self.assertIsNone(result["robust_exact_hit"])
        self.assertEqual(result["verdict"], "unresolved")

    def test_overlapping_threshold_and_grid_edges(self):
        result = solve(make_case([-2, -1, 0, 1, 2], [-2, -1, 0, 1, 2], lambda x, y: (x, y)))
        self.assertEqual(abs(result["robust_exact_hit"]["winding"]), 1)

    def test_error_rectangle_containment_for_affine_maps(self):
        rng = random.Random(135)
        for _ in range(50):
            a, b, c, d = [rng.randint(-4, 4) for _ in range(4)]
            p, q = [rng.randint(-3, 3) for _ in range(2)]
            err1, err2 = [Fraction(rng.randint(1, 4), 2) for _ in range(2)]
            determinant = a * d - b * c
            contains = determinant != 0 and all(
                abs((d * u - b * v) / determinant) <= 1 and abs((a * v - c * u) / determinant) <= 1
                for u in (-err1 - p, err1 - p) for v in (-err2 - q, err2 - q)
            )
            case = make_case([-1, 1], [-1, 1], lambda x, y: (a * x + b * y + p, c * x + d * y + q), (err1, err2))
            result = solve(case, localize=True)
            self.assertEqual(bool(result["robust_exact_hit"]), contains, case)

    def test_malformed_inputs_rejected(self):
        case = make_case([-1, 1], [-1, 1], lambda x, y: (x, y), (0, 1))
        with self.assertRaises(ValueError):
            solve(case)
        case = make_case([1, 0], [-1, 1], lambda x, y: (x, y))
        with self.assertRaises(ValueError):
            solve(case)


if __name__ == "__main__":
    unittest.main()
