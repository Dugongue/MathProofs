#!/usr/bin/env python3
"""Certify sign consistency of neighboring point-cloud normals."""
import argparse
from collections import defaultdict, deque
import csv
from dataclasses import dataclass
from decimal import Decimal, InvalidOperation
from fractions import Fraction
from itertools import product
import json
from pathlib import Path
import sys


COLUMNS = ("id", "x", "y", "z", "nx", "ny", "nz", "error")
OFFSET = tuple(product((-1, 0, 1), repeat=3))
EXIT_CODES = {"CERTIFIED": 0, "CONFLICT": 1, "REVIEW": 2, "NO_NEIGHBORS": 2}


@dataclass(frozen=True)
class Point:
    name: str
    position: tuple
    normal: tuple
    error: Fraction
    source_row: dict


def parse_decimal(value, name):
    try:
        number = Decimal(value.strip())
    except (InvalidOperation, AttributeError) as error:
        raise ValueError(f"{name} must be a finite decimal") from error
    if not number.is_finite():
        raise ValueError(f"{name} must be a finite decimal")
    parts = number.as_tuple()
    if len(parts.digits) > 100 or abs(parts.exponent) > 100:
        raise ValueError(f"{name} exceeds the supported decimal range")
    return Fraction(number)


def csv_rows(path, columns):
    with path.open(encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        if tuple(reader.fieldnames or ()) != columns:
            raise ValueError(f"{path.name} must start with {','.join(columns)}")
        for row in reader:
            if None in row or any(value is None for value in row.values()):
                raise ValueError(f"malformed row at {path.name} line {reader.line_num}")
            yield row


def read_cloud(path):
    points = {}
    for row in csv_rows(path, COLUMNS):
        name = row["id"].strip()
        if not name or name in points:
            raise ValueError("every sample must have a unique nonempty id")
        position = tuple(parse_decimal(row[key], f"{name}.{key}") for key in COLUMNS[1:4])
        normal = tuple(parse_decimal(row[key], f"{name}.{key}") for key in COLUMNS[4:7])
        error = parse_decimal(row["error"], f"{name}.error")
        if error < 0 or max(map(abs, normal)) <= error:
            raise ValueError(f"{name} needs a nonnegative error and a normal box excluding zero")
        points[name] = Point(name, position, normal, error, row)
    if not points:
        raise ValueError("the point cloud has no samples")
    return points


def read_neighbors(path, points):
    edges = set()
    for row in csv_rows(path, ("a", "b")):
        a, b = row["a"].strip(), row["b"].strip()
        if a == b or a not in points or b not in points:
            raise ValueError(f"invalid neighbor pair {a!r}, {b!r}")
        edges.add(tuple(sorted((a, b))))
    return sorted(edges)


def radius_neighbors(points, radius):
    if radius <= 0:
        raise ValueError("radius must be positive")
    bins = defaultdict(list)
    edges = []
    squared_radius = radius * radius
    for point in points.values():
        bucket = tuple(value // radius for value in point.position)
        for offset in OFFSET:
            nearby = tuple(i + j for i, j in zip(bucket, offset))
            for prior in bins.get(nearby, ()):
                squared_distance = sum((a - b) ** 2 for a, b in zip(point.position, prior.position))
                if squared_distance <= squared_radius:
                    edges.append(tuple(sorted((point.name, prior.name))))
        bins[bucket].append(point)
    return sorted(edges)


def dot_interval(a, b):
    """Return the exact attainable dot interval for two independent normal boxes."""
    if a.error == b.error == 0:
        value = sum(x * y for x, y in zip(a.normal, b.normal))
        return value, value
    low = high = Fraction(0)
    for x, y in zip(a.normal, b.normal):
        products = (
            (x - a.error) * (y - b.error),
            (x - a.error) * (y + b.error),
            (x + a.error) * (y - b.error),
            (x + a.error) * (y + b.error),
        )
        low += min(products)
        high += max(products)
    return low, high


def signed_cycle(a, b, parents):
    a_path = []
    while a is not None:
        a_path.append(a)
        a = parents[a]
    a_index = {name: index for index, name in enumerate(a_path)}
    b_path = []
    while b not in a_index:
        b_path.append(b)
        b = parents[b]
    path = a_path[: a_index[b] + 1] + b_path[::-1]
    return path + path[:1]


def audit(points, edges, max_review=8):
    adjacent = {name: [] for name in points}
    signs = {}
    intervals = {}
    uncertain = []
    orthogonal = None
    weakest = None
    endpoints = set()
    for a, b in edges:
        endpoints.update((a, b))
        low, high = dot_interval(points[a], points[b])
        intervals[a, b] = (low, high)
        if low > 0:
            sign, margin = 1, low
        elif high < 0:
            sign, margin = -1, -high
        else:
            uncertain.append((a, b))
            if low == high == 0 and orthogonal is None:
                orthogonal = (a, b)
            continue
        if weakest is None or margin < weakest[0]:
            weakest = (margin, a, b)
        signs[a, b] = sign
        adjacent[a].append((b, sign))
        adjacent[b].append((a, sign))

    summary = {
        "samples": len(points),
        "neighbor_pairs": len(edges),
        "isolated_samples": len(points) - len(endpoints),
        "unresolved_pairs": len(uncertain),
    }

    def describe(a, b):
        low, high = intervals[tuple(sorted((a, b)))]
        return {"a": a, "b": b, "dot_interval": [str(low), str(high)]}

    if not edges:
        return {"status": "NO_NEIGHBORS", **summary}
    if orthogonal is not None:
        return {
            "status": "CONFLICT", **summary,
            "witness": {"type": "orthogonal_pair", **describe(*orthogonal)},
        }

    orientation = {}
    parents = {}
    roots = {}
    for root in points:
        if root in orientation:
            continue
        orientation[root] = 1
        roots[root] = root
        parents[root] = None
        queue = deque([root])
        while queue:
            a = queue.popleft()
            for b, sign in adjacent[a]:
                required = orientation[a] * sign
                if b not in orientation:
                    orientation[b] = required
                    parents[b] = a
                    roots[b] = root
                    queue.append(b)
                elif orientation[b] != required:
                    path = signed_cycle(a, b, parents)
                    certificate = [
                        {**describe(start, end), "required_sign_product": signs[tuple(sorted((start, end)))]}
                        for start, end in zip(path, path[1:])
                    ]
                    return {
                        "status": "CONFLICT", **summary,
                        "witness": {"type": "sign_reversing_loop", "path": path, "edges": certificate},
                    }

    if uncertain:
        def review_priority(edge):
            a, b = edge
            low, high = intervals[edge]
            return roots[a] != roots[b], high - low, edge

        targets = []
        for a, b in sorted(uncertain, key=review_priority)[:max_review]:
            target = describe(a, b)
            if roots[a] == roots[b]:
                target["required_sign_product"] = orientation[a] * orientation[b]
            targets.append(target)
        return {"status": "REVIEW", **summary, "review_pairs": targets}

    margin, a, b = weakest
    return {
        "status": "CERTIFIED", **summary, "component_count": len(set(roots.values())),
        "minimum_aligned_dot": str(margin), "least_margin_pair": [a, b],
        "orientation": orientation, "component_roots": roots,
    }


def emit_oriented(path, points, result):
    columns = (*COLUMNS, "applied_sign", "component_root")
    with path.open("x", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=columns)
        writer.writeheader()
        for name, point in points.items():
            row = dict(point.source_row)
            sign = result["orientation"][name]
            if sign == -1:
                for key in COLUMNS[4:7]:
                    row[key] = str(Decimal(row[key].strip()).copy_negate())
            row.update(applied_sign=sign, component_root=result["component_roots"][name])
            writer.writerow(row)


def display(result):
    status = result["status"]
    print(f"{status} | {result['samples']} samples, {result['neighbor_pairs']} neighbor pairs")
    if status == "CERTIFIED":
        print(f"All selected pairs align within the supplied error bounds. "
              f"Least aligned dot product: {result['minimum_aligned_dot']}.")
        print(f"Choose an outward reference for each of the {result['component_count']} components.")
        if result["isolated_samples"]:
            print(f"Review {result['isolated_samples']} isolated samples for missing neighbors.")
    elif status == "CONFLICT":
        witness = result["witness"]
        if witness["type"] == "orthogonal_pair":
            print(f"Pair {witness['a']} / {witness['b']} stays orthogonal for the allowed inputs.")
        else:
            print("Witness loop: " + " -> ".join(witness["path"]))
            print("Following the local agreement rules around this loop reverses the starting normal.")
        print("Inspect these sample pairs for a bad neighbor link or a seam that needs separate orientations.")
    elif status == "REVIEW":
        print(f"{result['unresolved_pairs']} pairs need review. Inspect adjacency or re-estimate normals.")
        for pair in result["review_pairs"]:
            interval = ", ".join(pair["dot_interval"])
            sign = pair.get("required_sign_product")
            expectation = {1: " (other links require a positive dot)", -1: " (other links require a negative dot)"}
            print(f"{pair['a']} / {pair['b']}: possible dot [{interval}]{expectation.get(sign, '')}")
    else:
        print("Supply a trusted neighbor list or select a radius that links adjacent samples.")


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("cloud", type=Path, help="CSV with id,x,y,z,nx,ny,nz,error")
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument("--edges", type=Path, help="trusted neighbor CSV with a,b")
    source.add_argument("--radius", help="construct neighbors within this spatial radius")
    parser.add_argument("--max-review", type=int, default=8, help="maximum ambiguous pairs to show")
    parser.add_argument("--json", action="store_true", help="include exact certificate and sample signs")
    parser.add_argument("--write-oriented", type=Path, help="create oriented CSV on a certified result")
    args = parser.parse_args(argv)
    try:
        if args.max_review <= 0:
            raise ValueError("max-review must be positive")
        points = read_cloud(args.cloud)
        if args.edges is not None:
            edges = read_neighbors(args.edges, points)
        else:
            edges = radius_neighbors(points, parse_decimal(args.radius, "radius"))
        result = audit(points, edges, args.max_review)
        if args.write_oriented is not None and result["status"] == "CERTIFIED":
            emit_oriented(args.write_oriented, points, result)
        if args.json:
            print(json.dumps(result, indent=2))
        else:
            display(result)
        return EXIT_CODES[result["status"]]
    except (OSError, ValueError, csv.Error) as error:
        print(f"Input or output error: {error}", file=sys.stderr)
        return 3


if __name__ == "__main__":
    sys.exit(main())