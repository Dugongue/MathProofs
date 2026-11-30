import itertools
import json
import math
from pathlib import Path
import random
from fractions import Fraction as Q
import unittest

from rotary_audit import audit, load_job


HERE = Path(__file__).resolve().parent


def job_with(stations, transitions, lower="-3/4", upper="3/4", reserve="0"):
    return {"home_turns": "0", "travel_turns": [lower, upper], "reserve_turns": reserve,
            "stations": stations, "transitions": transitions}


def transition(name, start, end, advance, price=None):
    data = {"id": name, "from": start, "to": end, "turns": advance}
    if price is not None:
        data["handoff"] = {"center": "1/2", "half_width": "1/10", "cost": price}
    return data


def brute_feasible(job, cuts):
    lifts = [[theta + k for k in range(math.ceil(job.lower - theta), math.floor(job.upper - theta) + 1)]
             for theta in job.stations.values()]
    for assignment in itertools.product(*lifts):
        values = dict(zip(job.stations, assignment))
        feasible = True
        for name, edge in job.edges.items():
            start, end = values[edge.start], values[edge.end]
            if name not in cuts:
                feasible &= start + edge.turns == end
            else:
                left = start + edge.turns * (edge.handoff.center + edge.handoff.half_width)
                right = end + edge.turns * (edge.handoff.center - edge.handoff.half_width - 1)
                feasible &= job.lower <= left <= job.upper and job.lower <= right <= job.upper
        if feasible:
            return True
    return False


def brute_optimum(job, budget):
    approved = [name for name, edge in job.edges.items() if edge.handoff]
    solutions = [(sum(job.edges[key].handoff.cost for key in cuts), len(cuts), tuple(sorted(cuts)))
                 for n in range(budget + 1)
                 for cuts in itertools.combinations(approved, n)
                 if brute_feasible(job, cuts)]
    return min(solutions, default=None)


def verify_routes(case, job, report):
    plan = report["plan"]
    commands = {key: Q(value["turns"]) for key, value in plan["station_commands"].items()}
    for name, heading in job.stations.items():
        actual = commands[name]
        case.assertEqual(actual % 1, heading)
        case.assertTrue(job.lower <= actual <= job.upper)
    for entry in plan["transitions"]:
        edge = job.edges[entry["id"]]
        covered = Q(0)
        for branch in entry["branches"]:
            a, b = Q(branch["start_t"]), Q(branch["end_t"])
            case.assertTrue(a <= covered <= b)
            for t in [a, (a + b) / 2, b]:
                actual = Q(branch["reference_turns"]) + Q(branch["turns_per_t"]) * (t - Q(branch["reference_t"]))
                case.assertTrue(job.lower <= actual <= job.upper)
                case.assertEqual(actual % 1, (job.stations[edge.start] + edge.turns * t) % 1)
                if t == 0:
                    case.assertEqual(actual, commands[edge.start])
                if t == 1:
                    case.assertEqual(actual, commands[edge.end])
            covered = b
        case.assertEqual(covered, 1)


class RotaryAuditTest(unittest.TestCase):
    def test_fixture_chooses_least_cost_feasible_handoff(self):
        job = load_job(json.loads((HERE / "fixture-sweep.json").read_text(encoding="utf-8")))
        result = audit(job)
        self.assertEqual(result["result"], "approved handoff plan")
        self.assertEqual(result["selected_cost"], 2)
        self.assertEqual(result["states_tested"], 3)
        self.assertEqual(result["plan"]["handoffs"][0]["transition"], "South to West")
        self.assertEqual(abs(Q(result["one_rule_witness"]["observed_turns"])), 1)
        self.assertEqual(result["certified_modeled_margin_turns"], "1/10")
        verify_routes(self, job, result)

    def test_balance_uses_integer_offset_and_no_handoff(self):
        input_job = job_with({"Late": "9/10", "North": "0", "Early": "1/10"},
                             [transition("approach", "Late", "North", "1/10"),
                              transition("depart", "North", "Early", "1/10")],
                             lower="-1/4", upper="1/4")
        job = load_job(input_job)
        result = audit(job)
        self.assertEqual(result["result"], "one continuous rule")
        self.assertEqual(result["plan"]["station_commands"]["Late"]["turns"], "-1/10")
        verify_routes(self, job, result)

    def test_no_candidate_and_incomplete_are_distinct(self):
        tr = transition("sweep", "A", "A", "1", 1)
        job = load_job(job_with({"A": "0"}, [tr]))
        self.assertEqual(audit(job, max_handoffs=0)["result"], "no approved plan within handoff budget")
        self.assertEqual(audit(job, max_states=1)["result"], "search incomplete")
        result = audit(job)
        self.assertEqual(result["result"], "approved handoff plan")
        verify_routes(self, job, result)

    def test_travel_obstruction_even_when_span_fits(self):
        job = load_job(job_with({"A": "1/2"}, [], lower="-2/5", upper="2/5"))
        report = audit(job)
        self.assertEqual(report["result"], "no approved plan within handoff budget")
        self.assertEqual(report["one_rule_witness"]["kind"], "travel limit")
        self.assertEqual(report["one_rule_witness"]["required_span_turns"], "0")

    def test_travel_witness_can_be_repaired_by_handoff(self):
        job = load_job(job_with({"A": "0", "B": "4/5"}, [transition("sweep", "A", "B", "4/5", 7)],
                                lower="-7/10", upper="7/10"))
        result = audit(job)
        self.assertEqual(result["one_rule_witness"]["kind"], "travel limit")
        self.assertEqual(result["result"], "approved handoff plan")
        verify_routes(self, job, result)

    def test_two_conflicts_in_disconnected_components(self):
        job = load_job(job_with({"A": "0", "B": "0"},
                                [transition("alpha", "A", "A", "1", 0),
                                 transition("beta", "B", "B", "-1", 0)]))
        self.assertNotIn("plan", audit(job))
        result = audit(job, max_handoffs=2)
        self.assertEqual([entry["transition"] for entry in result["plan"]["handoffs"]], ["alpha", "beta"])
        self.assertEqual(result["selected_cost"], 0)
        self.assertEqual(result["states_tested"], 3)
        verify_routes(self, job, result)

    def test_rejects_bad_models(self):
        with self.assertRaisesRegex(ValueError, "land"):
            load_job(job_with({"A": "0"}, [transition("wrong", "A", "A", "1/2")]))
        with self.assertRaisesRegex(ValueError, "inside"):
            load_job(job_with({"A": "0"}, [], lower="1/10", upper="3/4"))
        bad = transition("bad overlap", "A", "A", "1", 1)
        bad["handoff"]["half_width"] = "1/2"
        with self.assertRaisesRegex(ValueError, "window"):
            load_job(job_with({"A": "0"}, [bad]))

    def test_300_random_jobs_against_exhaustive_assignments(self):
        rng = random.Random(305)
        for case_number in range(300):
            n = rng.randint(1, 4)
            stations = {str(i): Q(rng.randint(0, 3), 4) for i in range(n)}
            edges = []
            for e in range(rng.randint(1, 5)):
                start, end = rng.choice(list(stations)), rng.choice(list(stations))
                turns = stations[end] - stations[start] + rng.randint(-1, 1)
                edges.append(transition(str(e), start, end, turns, rng.choice([None, 0, 1, 5])))
            low, high = -Q(rng.randint(1, 7), 4), Q(rng.randint(1, 7), 4)
            job = load_job(job_with(stations, edges, low, high))
            expected = brute_optimum(job, 2)
            result = audit(job, max_handoffs=2)
            with self.subTest(number=case_number):
                self.assertTrue(result["search_complete"])
                if expected is None:
                    self.assertNotIn("plan", result)
                else:
                    names = tuple(sorted(entry["transition"] for entry in result["plan"]["handoffs"]))
                    self.assertEqual((result["selected_cost"], len(names), names), expected)
                    verify_routes(self, job, result)


if __name__ == "__main__":
    unittest.main()
