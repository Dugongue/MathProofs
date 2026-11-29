"""Check a numeric-label cubic benchmark instance without loading all of X."""

import argparse
import hashlib
from itertools import combinations
import json
import mmap
from pathlib import Path
import re


ROW = re.compile(rb"\[([0-9]+(?:,[0-9]+)*)\]")


def audit(target, path):
    target_faces = {face for facet in target for size in range(1, len(facet) + 1)
                    for face in combinations(sorted(facet), size)}
    with path.open("rb") as file, mmap.mmap(file.fileno(), 0, access=mmap.ACCESS_READ) as output:
        boundary_start = output.find(b'],"A":[')
        map_start = output.find(b'],"f":[', boundary_start)
        newline_size = 2 if output[-2:] == b"\r\n" else 1
        end = len(output) - newline_size
        if (output[:6] != b'{"X":[' or not 6 < boundary_start < map_start
                or output[end - 2:end] != b']}' or output[-1:] != b'\n'):
            raise ValueError("Expected the compiled X, A, and f streams")
        boundary = json.loads(output[boundary_start + 6:map_start + 1])
        pins = json.loads(output[map_start + 6:end - 1])
        mapping = dict(pins)
        if len(mapping) != len(pins) or set(mapping) != {v for face in boundary for v in face}:
            raise ValueError("The map must assign each boundary vertex exactly once")
        if any(tuple(sorted({mapping[v] for v in face})) not in target_faces for face in boundary):
            raise ValueError("The boundary map is not simplicial")
        pending = {tuple(face) for face in boundary}
        if len(pending) != len(boundary) or any(not face or tuple(sorted(set(face))) != face for face in pending):
            raise ValueError("Malformed boundary facets")
        incidence = {}
        for face in pending:
            incidence.setdefault(face[0], set()).add(face)
        counts = [0] * 5
        expected_offset = 6
        for match in ROW.finditer(output, 6, boundary_start):
            vertices = tuple(map(int, match[1].split(b",")))
            ordered = all(x < y for x, y in zip(vertices, vertices[1:]))
            if match.start() != expected_offset or not 1 <= len(vertices) <= 5 or not ordered:
                raise ValueError("Malformed source facet")
            counts[len(vertices) - 1] += 1
            if pending:
                for vertex in vertices:
                    for face in tuple(incidence.get(vertex, ())):
                        if all(v in vertices for v in face):
                            pending.remove(face)
                            incidence[vertex].remove(face)
            expected_offset = match.end() + 1
        if expected_offset != boundary_start + 1 or pending:
            raise ValueError("Invalid facet stream or boundary outside the source")
        return {"facets_by_dimension": counts, "boundary_facets": len(boundary),
                "boundary_vertices": len(mapping), "bytes": len(output),
                "sha256": hashlib.sha256(output).hexdigest()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("instances", type=Path, nargs="+")
    args = parser.parse_args()
    target = json.loads(args.target.read_bytes())
    for instance in args.instances:
        print(json.dumps({"instance": instance.name, **audit(target, instance)}), flush=True)


if __name__ == "__main__":
    main()