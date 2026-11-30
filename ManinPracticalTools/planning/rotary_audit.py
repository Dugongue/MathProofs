#!/usr/bin/env python3
"""Audit fixed-home command rules for a rotary axis using exact arithmetic."""
import argparse
from collections import deque
from dataclasses import dataclass
from fractions import Fraction
import heapq
from itertools import islice
import json
import math
from pathlib import Path
import sys


@dataclass(frozen=True)
class Handoff:
    center: Fraction
    half_width: Fraction
    cost: int


@dataclass(frozen=True)
class Edge:
    start: str
    end: str
    turns: Fraction
    handoff: Handoff | None


@dataclass(frozen=True)
class Job:
    title: str
    home: Fraction
    lower: Fraction
    upper: Fraction
    reserve: Fraction
    stations: dict
    edges: dict


@dataclass(frozen=True)
class Arc:
    edge_id: str
    delta: Fraction
    cut: bool = False


def rational(value):
    if type(value) not in (int, Fraction, str):
        raise ValueError("Use an integer, decimal or fraction for a turn value.")
    return Fraction(value)


def nonnegative_int(value, label):
    if type(value) is not int or value < 0:
        raise ValueError(f"{label} must be a nonnegative integer.")
    return value


def load_job(raw):
    home = rational(raw["home_turns"])
    limits = raw["travel_turns"]
    if len(limits) != 2 or not isinstance(limits, (list, tuple)):
        raise ValueError("Supply two travel limits in increasing order.")
    reserve = rational(raw.get("reserve_turns", 0))
    if reserve < 0:
        raise ValueError("Travel reserve must be nonnegative.")
    lower = rational(limits[0]) + reserve
    upper = rational(limits[1]) - reserve
    if not lower <= home <= upper:
        raise ValueError("Home must be inside the reserve-adjusted travel limits.")
    stations = {name: rational(value) % 1 for name, value in raw["stations"].items()}
    if not stations or any(not isinstance(name, str) or not name for name in stations):
        raise ValueError("Supply at least one nonempty station name.")
    edges = {}
    for record in raw["transitions"]:
        key, start, end = record["id"], record["from"], record["to"]
        if not isinstance(key, str) or not key or key in edges:
            raise ValueError("Transition IDs must be distinct nonempty strings.")
        if start not in stations or end not in stations:
            raise ValueError(f"Unknown station in {key!r}.")
        turns = rational(record["turns"])
        if (stations[start] + turns - stations[end]) % 1:
            raise ValueError(f"Transition {key!r} does not land at its recorded heading.")
        handoff = None
        if "handoff" in record:
            spec = record["handoff"]
            center = rational(spec["center"])
            half_width = rational(spec["half_width"])
            cost = nonnegative_int(spec.get("cost", 1), "Handoff cost")
            if not 0 < center - half_width < center < center + half_width < 1:
                raise ValueError(f"The handoff window on {key!r} must lie inside the transition.")
            handoff = Handoff(center, half_width, cost)
        edges[key] = Edge(start, end, turns, handoff)
    return Job(str(raw.get("title", "Rotary coverage audit")), home, lower, upper, reserve, stations, edges)


def station(name):
    return "station", name


def graph_for(job, cuts):
    graph = {station(name): [] for name in job.stations}

    def connect(u, v, arc):
        graph.setdefault(u, []).append((v, arc))
        reverse = Arc(arc.edge_id, -arc.delta, arc.cut)
        graph.setdefault(v, []).append((u, reverse))

    for name, edge in job.edges.items():
        start, end = station(edge.start), station(edge.end)
        if name not in cuts:
            connect(start, end, Arc(name, edge.turns))
        else:
            handoff = edge.handoff
            left = handoff.center + handoff.half_width
            right = handoff.center - handoff.half_width
            connect(start, ("from overlap end", name), Arc(name, edge.turns * left, True))
            connect(end, ("to overlap end", name), Arc(name, edge.turns * (right - 1), True))
    return graph


def tree_path(parents, start, end):
    parent_trail = {}
    node = start
    steps = []
    while True:
        parent_trail[node] = len(steps)
        if node not in parents:
            break
        node, arc = parents[node]
        steps.append(Arc(arc.edge_id, -arc.delta, arc.cut))
    back = []
    node = end
    while node not in parent_trail:
        node, arc = parents[node]
        back.append(arc)
    return steps[:parent_trail[node]] + list(reversed(back))


def rendered_walk(arcs):
    return [{"transition": arc.edge_id, "signed_turns": str(arc.delta), "overlap_only": arc.cut}
            for arc in arcs]


def possible_new_cuts(job, arcs):
    return {arc.edge_id for arc in arcs if not arc.cut and job.edges[arc.edge_id].handoff}


def solve(job, cuts):
    graph = graph_for(job, cuts)
    values = {}
    parents = {}
    regions = {}
    region = 0
    for name, heading in job.stations.items():
        root = station(name)
        if root in values:
            continue
        region += 1
        values[root] = heading
        queue = deque([root])
        minimum = maximum = root
        used = []
        while queue:
            u = queue.popleft()
            used.append(u)
            for v, arc in graph[u]:
                expected = values[u] + arc.delta
                if v in values:
                    if values[v] != expected:
                        witness = [arc] + tree_path(parents, v, u)
                        return None, {
                            "kind": "whole-turn loop", "observed_turns": str(expected - values[v]),
                            "walk": rendered_walk(witness),
                        }, possible_new_cuts(job, witness)
                    continue
                values[v] = expected
                parents[v] = (u, arc)
                if expected < values[minimum]:
                    minimum = v
                if expected > values[maximum]:
                    maximum = v
                queue.append(v)
        low_value, high_value = values[minimum], values[maximum]
        low_shift = math.ceil(job.lower - low_value)
        high_shift = math.floor(job.upper - high_value)
        if low_shift > high_shift:
            witness = tree_path(parents, minimum, maximum)
            return None, {
                "kind": "travel limit", "extreme_sites": [minimum, maximum],
                "required_span_turns": str(high_value - low_value),
                "candidate_extremes_turns": [str(low_value), str(high_value)],
                "required_integer_shift_at_least": low_shift,
                "required_integer_shift_at_most": high_shift,
                "walk": rendered_walk(witness),
            }, possible_new_cuts(job, witness)
        center = job.home - (low_value + high_value) / 2
        candidates = {max(low_shift, min(high_shift, math.floor(center))),
                      max(low_shift, min(high_shift, math.ceil(center)))}
        shift = min(candidates, key=lambda k: (max(abs(low_value + k - job.home),
                                                    abs(high_value + k - job.home)), abs(k), k))
        for node in used:
            values[node] += shift
            regions[node] = region
    return (values, regions), None, set()


def plan_output(job, solution, cuts):
    values, regions = solution
    station_commands = {
        name: {"turns": str(values[station(name)]), "region": regions[station(name)]}
        for name in job.stations
    }
    overlaps = []
    transitions = []
    for name, edge in job.edges.items():
        start = values[station(edge.start)]
        end = values[station(edge.end)]
        base_at_from = {"start_t": "0", "end_t": "1", "reference_t": "0",
                        "reference_turns": str(start), "turns_per_t": str(edge.turns)}
        data = {"id": name, "from": edge.start, "to": edge.end, "branches": [base_at_from]}
        if name in cuts:
            seam = edge.handoff
            low = seam.center - seam.half_width
            high = seam.center + seam.half_width
            base_at_from["end_t"] = str(high)
            data["branches"].append({"start_t": str(low), "end_t": "1", "reference_t": "1",
                                     "reference_turns": str(end), "turns_per_t": str(edge.turns)})
            left_at_seam = start + edge.turns * seam.center
            right_at_seam = end + edge.turns * (seam.center - 1)
            overlaps.append({"transition": name, "at_t": str(seam.center), "overlap_t": [str(low), str(high)],
                             "from_branch_turns": str(left_at_seam), "to_branch_turns": str(right_at_seam),
                             "whole_turn_difference": str(right_at_seam - left_at_seam), "cost": seam.cost})
        transitions.append(data)
    return {"station_commands": station_commands, "transitions": transitions, "handoffs": overlaps}


def audit(job, max_handoffs=1, max_states=10000):
    nonnegative_int(max_handoffs, "Maximum handoffs")
    if type(max_states) is not int or max_states < 1:
        raise ValueError("Set max states to at least 1.")
    first_solution, first_witness, branches = solve(job, frozenset())
    best_key = (0, 0, ()) if first_solution else None
    best_solution = first_solution
    tested = 1
    queued = {()}
    pending = []

    def enqueue(cuts, cost, choices):
        for name in choices:
            following = tuple(sorted(cuts + (name,)))
            if following not in queued:
                queued.add(following)
                rank = (cost + job.edges[name].handoff.cost, len(following), following)
                heapq.heappush(pending, rank)

    if max_handoffs:
        enqueue((), 0, branches)
    while pending and tested < max_states:
        cost, count, cuts = heapq.heappop(pending)
        tested += 1
        solution, _, next_branches = solve(job, frozenset(cuts))
        if solution:
            best_key, best_solution = (cost, count, cuts), solution
            break
        if count < max_handoffs:
            enqueue(cuts, cost, next_branches)
    truncated = bool(pending) and best_key is None
    report = {"title": job.title, "home_turns": str(job.home),
              "travel_turns": [str(job.lower - job.reserve), str(job.upper + job.reserve)],
              "reserve_turns": str(job.reserve),
              "reserve_adjusted_travel_turns": [str(job.lower), str(job.upper)],
              "station_count": len(job.stations), "transition_count": len(job.edges),
              "max_handoffs": max_handoffs, "states_tested": tested, "search_complete": not truncated,
              "one_rule_witness": first_witness}
    if best_key is None:
        report["result"] = "search incomplete" if truncated else "no approved plan within handoff budget"
        return report
    report["result"] = "one continuous rule" if best_key[1] == 0 else "approved handoff plan"
    report["selected_cost"] = best_key[0]
    commands = best_solution[0].values()
    report["certified_modeled_margin_turns"] = str(min(min(commands) - job.lower + job.reserve,
                                                        job.upper + job.reserve - max(commands),
                                                        job.home - job.lower + job.reserve,
                                                        job.upper + job.reserve - job.home))
    report["plan"] = plan_output(job, best_solution, best_key[2])
    return report


def summary(report):
    output = [report["title"], f"Result: {report['result']}",
              "Modeled travel after reserve: " + " to ".join(report["reserve_adjusted_travel_turns"]) + " turns."]
    witness = report["one_rule_witness"]
    if witness:
        route = " -> ".join(item["transition"] for item in witness["walk"])
        if witness["kind"] == "whole-turn loop":
            output.append(f"One rule fails: the loop {route} accumulates {witness['observed_turns']} turns.")
        else:
            interval = (witness["required_integer_shift_at_least"], witness["required_integer_shift_at_most"])
            output.append(f"One rule fails: its settings span {witness['required_span_turns']} turns. "
                          f"The whole-turn offset would have to be at least {interval[0]} and at most {interval[1]}.")
    if "plan" in report:
        plan = report["plan"]
        if plan["handoffs"]:
            output.append(f"Selected handoff cost: {report['selected_cost']}. "
                          "Each overlap supports a route from home on either branch.")
            for entry in plan["handoffs"]:
                output.append(f"  {entry['transition']}, {entry['overlap_t'][0]} to {entry['overlap_t'][1]} "
                              f"of the transition, branch separation {entry['whole_turn_difference']} turns.")
        output.append(f"Smallest modeled distance to either raw travel limit: {report['certified_modeled_margin_turns']} turns.")
        output.append("Home-based station commands (turns):")
        for name in islice(plan["station_commands"], 8):
            output.append(f"  {name}: {plan['station_commands'][name]['turns']}")
        if report["station_count"] > 8:
            output.append("  Use --json for all commands and transition ranges.")
    status = "complete for this budget" if report["search_complete"] else "incomplete at the state cap"
    output.append(f"Search {status}: {report['states_tested']} cut sets checked.")
    return "\n".join(output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("job", type=Path, help="JSON job file")
    parser.add_argument("--max-handoffs", type=int, default=1)
    parser.add_argument("--max-states", type=int, default=10000)
    parser.add_argument("--json", action="store_true", help="include exact routes and witnesses")
    args = parser.parse_args()
    try:
        job = load_job(json.loads(args.job.read_text(encoding="utf-8"), parse_float=Fraction))
        report = audit(job, args.max_handoffs, args.max_states)
        print(json.dumps(report, indent=2) if args.json else summary(report))
    except (OSError, KeyError, ValueError, TypeError, IndexError, AttributeError, ZeroDivisionError) as error:
        parser.exit(2, f"Input error: {error}\n")
    return 0 if "plan" in report else 1


if __name__ == "__main__":
    sys.exit(main())
