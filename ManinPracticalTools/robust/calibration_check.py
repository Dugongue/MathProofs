"""Exact certificates for a rectangular, two-input piecewise-affine response grid."""

import argparse
from collections import deque
from fractions import Fraction
from itertools import combinations
from math import ceil
import json
from pathlib import Path
import sys


def rational(value):
    if isinstance(value, bool) or not isinstance(value, (str, int, Fraction)):
        raise ValueError("each measurement or bound must be a rational number")
    return Fraction(value)


def parse_case(data):
    def channel(entry):
        name = entry["name"]
        if not isinstance(name, str) or not name.strip():
            raise ValueError("every axis and response needs a name")
        return name

    axes = data["axes"]
    outputs = data["outputs"]
    if len(axes) != 2 or len(outputs) != 2:
        raise ValueError("supply two control axes and two responses")
    axis_names = [channel(axis) for axis in axes]
    response_names = [channel(item) for item in outputs]
    ticks = [[rational(number) for number in axis["values"]] for axis in axes]
    for axis in ticks:
        if len(axis) < 2 or any(x >= y for x, y in zip(axis, axis[1:])):
            raise ValueError("each control axis needs at least two strictly increasing values")
    target = tuple(rational(item["target"]) for item in outputs)
    error = tuple(rational(item["error"]) for item in outputs)
    tolerance = tuple(rational(item["tolerance"]) for item in outputs)
    if any(e <= 0 for e in error) or any(t < 0 for t in tolerance):
        raise ValueError("response errors must be positive and tolerances nonnegative")
    values = data["readings"]
    xs, ys = ticks
    if len(values) != len(ys) or any(len(row) != len(xs) for row in values):
        raise ValueError("readings must have one row per second-axis value and one column per first-axis value")
    grid = []
    for j, row in enumerate(values):
        vertices = []
        for i, pair in enumerate(row):
            if len(pair) != 2:
                raise ValueError("each reading must have two responses")
            residual = tuple(rational(a) - b for a, b in zip(pair, target))
            vertices.append((xs[i], ys[j], *residual))
        grid.append(vertices)
    return axis_names, response_names, target, error, tolerance, grid


def triangles(grid):
    """Use the same bottom-left to top-right diagonal in each control cell."""
    for bottom, top in zip(grid, grid[1:]):
        for i in range(len(bottom) - 1):
            yield bottom[i], bottom[i + 1], top[i + 1]
            yield bottom[i], top[i + 1], top[i]


def interpolate(a, b, t):
    return tuple(x + t * (y - x) for x, y in zip(a, b))


def clip(poly, margin):
    """Intersect a polygon, segment or point with one affine closed half-plane."""
    if not poly:
        return []
    clipped = []
    a = poly[-1]
    ma = margin(a)
    for b in poly:
        mb = margin(b)
        if ma * mb < 0:
            clipped.append(interpolate(a, b, ma / (ma - mb)))
        if mb >= 0:
            clipped.append(b)
        a, ma = b, mb
    return list(dict.fromkeys(clipped))


def inside_limits(value, limits):
    return all(abs(a) <= b for a, b in zip(value[2:], limits))


def find_witness(grid, limits):
    """Prefer a measured setting; otherwise find an exact feasible interpolant."""
    if min(limits) < 0:
        return None
    for row in grid:
        for value in row:
            if inside_limits(value, limits):
                return value
    for triangle in triangles(grid):
        polygon = triangle
        for axis, limit in enumerate(limits, start=2):
            for sign in (-1, 1):
                polygon = clip(polygon, lambda point: limit - sign * point[axis])
        if polygon:
            return tuple(sum(column) / len(polygon) for column in zip(*polygon))
    return None


def line_intersection(first, second):
    a, b, c = first
    d, e, f = second
    determinant = a * e - b * d
    if determinant == 0:
        return None
    return (b * f - c * e) / determinant, (c * d - a * f) / determinant


def lifted_point(triangle, chart):
    base, a, b = triangle
    s, t = chart
    return tuple(x + s * (y - x) + t * (z - x) for x, y, z in zip(base, a, b))


def high_edges(triangle, error):
    """Edges in the arrangement skeleton where any residual reaches its error bound."""
    zero, one = Fraction(0), Fraction(1)
    lines = [(one, zero, zero), (zero, one, zero), (one, one, -one)]
    base, a, b = triangle
    for axis, limit in enumerate(error, start=2):
        u, v = a[axis] - base[axis], b[axis] - base[axis]
        if u != 0 or v != 0:
            lines.extend([(u, v, base[axis] - limit), (u, v, base[axis] + limit)])
    vertices = set()
    for first, second in combinations(lines, 2):
        point = line_intersection(first, second)
        if point is not None:
            s, t = point
            if s >= 0 and t >= 0 and s + t <= 1:
                vertices.add(point)
    # A shared triangle edge has the same cut points from either side because
    # the response grid interpolates continuously there.
    lifts = {point: lifted_point(triangle, point) for point in vertices}
    emitted = set()
    for a, b, c in lines:
        collinear = sorted(point for point in vertices if a * point[0] + b * point[1] + c == 0)
        for left, right in zip(collinear, collinear[1:]):
            segment = left, right
            if segment in emitted:
                continue
            emitted.add(segment)
            p, q = lifts[left], lifts[right]
            # All threshold crossing points are cut, so a closed high midpoint
            # means the complete edge lies in the closed high region.
            if any(abs(x + y) >= 2 * e for x, y, e in zip(p[2:], q[2:], error)):
                yield p, q


def ray_crossing(p, q):
    """Oriented crossing of the positive horizontal ray by a nonzero segment."""
    x, y = p
    u, v = q
    determinant = x * v - y * u
    if y <= 0 < v and determinant > 0:
        return 1
    if v <= 0 < y and determinant < 0:
        return -1
    return 0


def cycle_from_chord(start, finish, parents):
    def ancestors(vertex):
        path = []
        while vertex is not None:
            path.append(vertex)
            vertex = parents[vertex]
        return path

    left = ancestors(start)
    right = ancestors(finish)
    right_index = {vertex: i for i, vertex in enumerate(right)}
    for i, vertex in enumerate(left):
        if vertex in right_index:
            return left[: i + 1][::-1] + right[: right_index[vertex] + 1]
    raise RuntimeError("inconsistent component during winding check")


def robust_cycle(grid, error):
    graph = {}
    for triangle in triangles(grid):
        for p, q in high_edges(triangle, error):
            weight = ray_crossing(p[2:], q[2:])
            graph.setdefault(p[:2], {})[q[:2]] = weight
            graph.setdefault(q[:2], {})[p[:2]] = -weight
    potential = {}
    parents = {}
    for root in sorted(graph):
        if root in potential:
            continue
        potential[root] = 0
        parents[root] = None
        queue = deque([root])
        while queue:
            start = queue.popleft()
            for finish, weight in sorted(graph[start].items()):
                candidate = potential[start] + weight
                if finish not in potential:
                    potential[finish] = candidate
                    parents[finish] = start
                    queue.append(finish)
                elif potential[finish] != candidate:
                    return candidate - potential[finish], cycle_from_chord(start, finish, parents)
    return None


def localize_cycle(grid, error, cycle):
    """Trim whole grid strips while preserving robust exact reachability."""
    bounds = [0, len(grid[0]) - 1, 0, len(grid) - 1]

    def crop(box):
        left, right, bottom, top = box
        return [row[left : right + 1] for row in grid[bottom : top + 1]]

    for axis, direction in enumerate((1, -1, 1, -1)):
        original = bounds[axis]
        low, high = 1, abs(original - bounds[axis ^ 1]) - 1
        while low <= high:
            count = (low + high) // 2
            proposal = bounds.copy()
            proposal[axis] = original + direction * count
            smaller = robust_cycle(crop(proposal), error)
            if smaller:
                bounds, cycle = proposal, smaller
                low = count + 1
            else:
                high = count - 1
    return cycle


def exact_vector(values):
    return [str(value) for value in values]


def read_scan_limits(outputs):
    keys = ("meter_error", "actual_lipschitz")
    if not any(key in item for item in outputs for key in keys):
        return None
    if not all(key in item for item in outputs for key in keys):
        raise ValueError("a scan plan needs meter_error and actual_lipschitz for both responses")
    limits = [tuple(rational(item[key]) for key in keys) for item in outputs]
    if any(value < 0 for pair in limits for value in pair):
        raise ValueError("scan errors and Lipschitz bounds must be nonnegative")
    return limits


def make_scan_plan(hit, tolerance, limits):
    """Give a finite verified search mesh under separately supplied measurement bounds."""
    max_gaps = []
    for accepted, (meter_error, lipschitz) in zip(tolerance, limits):
        reserve = accepted - 2 * meter_error
        if reserve < 0 or (reserve == 0 and lipschitz > 0):
            return {"available": False, "reason": "The measurement error leaves no positive search margin."}
        if lipschitz > 0:
            max_gaps.append(2 * reserve / lipschitz)
    gap = min(max_gaps) if max_gaps else None
    mesh = []
    readings = 1
    for left, right in hit["dial_intervals"]:
        width = Fraction(right) - Fraction(left)
        steps = ceil(width / gap) if width and gap is not None else int(width > 0)
        readings *= steps + 1
        mesh.append({
            "first": left,
            "last": right,
            "steps": steps,
            "step": str(width / steps) if steps else "0",
        })
    return {
        "available": True,
        "axes": mesh,
        "total_settings": readings,
        "reading_acceptance_half_widths": exact_vector(t - e for t, (e, _) in zip(tolerance, limits)),
    }


def solve(data, localize=False):
    axes, outputs, target, error, tolerance, grid = parse_case(data)
    scan_limits = read_scan_limits(data["outputs"])
    safe = find_witness(grid, tuple(t - e for t, e in zip(tolerance, error)))
    possible = find_witness(grid, tuple(t + e for t, e in zip(tolerance, error)))
    cycle = robust_cycle(grid, error)
    if cycle and localize:
        cycle = localize_cycle(grid, error, cycle)

    def describe_setting(vertex, safe_setting):
        reading = [z + y for z, y in zip(vertex[2:], target)]
        setting = {"controls": exact_vector(vertex[:2]), "nominal_response": exact_vector(reading)}
        if safe_setting:
            setting["response_intervals"] = [
                exact_vector([y - e, y + e]) for y, e in zip(reading, error)
            ]
        else:
            accepted = [min(max(y, z - t), z + t) for y, z, t in zip(reading, target, tolerance)]
            setting["one_admissible_response"] = exact_vector(accepted)
        return setting

    hit = None
    if cycle:
        winding, path = cycle
        hit = {
            "winding": winding,
            "dial_intervals": [exact_vector([min(values), max(values)]) for values in zip(*path)],
            "closed_control_loop": [exact_vector(point) for point in path],
        }

    if safe:
        verdict = "fixed_setting"
    elif hit:
        verdict = "adaptive_exact_hit"
    elif possible is None:
        verdict = "impossible_under_envelope"
    else:
        verdict = "unresolved"
    return {
        "controls": axes,
        "responses": outputs,
        "targets": exact_vector(target),
        "errors": exact_vector(error),
        "tolerances": exact_vector(tolerance),
        "verdict": verdict,
        "fixed_setting": describe_setting(safe, True) if safe else None,
        "one_possible_setting": describe_setting(possible, False) if possible else None,
        "robust_exact_hit": hit,
        "scan_plan": make_scan_plan(hit, tolerance, scan_limits) if hit and scan_limits else None,
    }


def print_report(report):
    axis1, axis2 = report["controls"]
    out1, out2 = report["responses"]
    verdict = report["verdict"]
    print({
        "fixed_setting": "A fixed setting meets both declared tolerances under the error envelope.",
        "adaptive_exact_hit": "Every admissible continuous response surface reaches both exact targets.",
        "impossible_under_envelope": "Every admissible response surface misses the acceptable window at every setting.",
        "unresolved": "An acceptable setting is possible. The checks found no guaranteed fixed or exact-target setting.",
    }[verdict])
    if report["fixed_setting"]:
        result = report["fixed_setting"]
        for label, value in zip((axis1, axis2), result["controls"]):
            print(f"  Set {label} to {value}.")
        for label, (lower, upper) in zip((out1, out2), result["response_intervals"]):
            print(f"  {label} stays in [{lower}, {upper}].")
    if report["robust_exact_hit"]:
        result = report["robust_exact_hit"]
        print("  A control region proven to contain an exact hit for every admissible surface:")
        for label, (lower, upper) in zip((axis1, axis2), result["dial_intervals"]):
            print(f"    {label}: [{lower}, {upper}]")
        print(f"  The measured model's response around the certificate loop winds {result['winding']} time(s).")
    plan = report["scan_plan"]
    if plan and plan["available"] and verdict == "adaptive_exact_hit":
        print(f"  A verified grid search needs at most {plan['total_settings']} settings under the extra scan bounds.")
        for label, mesh in zip((axis1, axis2), plan["axes"]):
            print(f"    {label}: start {mesh['first']}, take {mesh['steps']} steps of {mesh['step']}.")
        for label, half_width, target in zip((out1, out2), plan["reading_acceptance_half_widths"], report["targets"]):
            print(f"    Accept a measured {label} within {half_width} of {target}.")
    elif plan and not plan["available"] and verdict == "adaptive_exact_hit":
        print(f"  No finite scan plan provided. {plan['reason']}")
    if verdict == "unresolved":
        result = report["one_possible_setting"]
        print("  A setting consistent with the target window in at least one admissible response model:")
        for label, value in zip((axis1, axis2), result["controls"]):
            print(f"    {label}: {value}")
    if verdict == "impossible_under_envelope":
        print("  Reconsider the target window or measure a wider control range before searching again.")
    print("Scope: a continuous response surface within the supplied uniform per-response error bounds.")


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path, help="JSON response grid")
    parser.add_argument("--json", action="store_true", help="write a machine-readable certificate")
    parser.add_argument("--localize", action="store_true", help="tighten the hit region by trimming grid strips")
    options = parser.parse_args(argv)
    try:
        with options.input.open(encoding="utf-8-sig") as source:
            data = json.load(source, parse_float=Fraction)
        result = solve(data, localize=options.localize)
    except (OSError, ValueError, KeyError, TypeError) as error:
        print(f"Invalid calibration case: {error}", file=sys.stderr)
        return 2
    if options.json:
        print(json.dumps(result, indent=2))
    else:
        print_report(result)
    return 0


if __name__ == "__main__":
    sys.exit(main())
