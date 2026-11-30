"""Measure the orientation preflight on the Stanford drill scan reconstructions."""

import argparse
from collections import defaultdict
from decimal import Decimal, localcontext
from fractions import Fraction
import json
from pathlib import Path
import tarfile

from scan_orientation import Point, audit, dot_interval


ARCHIVE_DIR = "drill/reconstruction/"
MESHES = ("drill_shaft_zip.ply", "drill_shaft_vrip.ply")


def read_mesh(archive, name):
    member = archive.getmember(ARCHIVE_DIR + name)
    if not member.isfile() or member.size > 1_000_000:
        raise ValueError("Unexpected PLY member.")
    stream = archive.extractfile(member)
    with stream:
        lines = stream.read().decode("ascii").splitlines()
    if lines[:2] != ["ply", "format ascii 1.0"]:
        raise ValueError("Expected the original ASCII reconstruction.")
    end = lines.index("end_header")
    vertex_count = face_count = None
    for line in lines[2:end]:
        fields = line.split()
        if fields[:2] == ["element", "vertex"]:
            vertex_count = int(fields[2])
        elif fields[:2] == ["element", "face"]:
            face_count = int(fields[2])
    if not vertex_count or not face_count or len(lines) != end + 1 + vertex_count + face_count:
        raise ValueError("Unexpected reconstruction record count.")
    start = end + 1
    xyz = [tuple(map(Fraction, row.split()[:3])) for row in lines[start : start + vertex_count]]
    faces = []
    for row in lines[start + vertex_count :]:
        count, *indices = map(int, row.split())
        if count != 3 or len(indices) != count or min(indices) < 0 or max(indices) >= vertex_count:
            raise ValueError("Expected triangular faces.")
        faces.append(indices)
    return xyz, faces


def cross(u, v):
    return (
        u[1] * v[2] - u[2] * v[1],
        u[2] * v[0] - u[0] * v[2],
        u[0] * v[1] - u[1] * v[0],
    )


def normalized(vector):
    with localcontext() as context:
        context.prec = 45
        values = [Decimal(x.numerator) / Decimal(x.denominator) for x in vector]
        length = sum(x * x for x in values).sqrt()
        if not length:
            return (Fraction(0),) * 3
        return tuple(Fraction((x / length).quantize(Decimal("0.000000001"))) for x in values)


def references(xyz, faces):
    sums = [[Fraction(0)] * 3 for _ in xyz]
    edges = set()
    for a, b, c in faces:
        first = [q - p for p, q in zip(xyz[a], xyz[b])]
        second = [q - p for p, q in zip(xyz[a], xyz[c])]
        face_normal = cross(first, second)
        for index in (a, b, c):
            sums[index] = [old + new for old, new in zip(sums[index], face_normal)]
        for u, v in ((a, b), (b, c), (c, a)):
            if u != v:
                edges.add(tuple(sorted((str(u), str(v)))))
    return [normalized(vector) for vector in sums], sorted(edges)


def summarize(name, points, edges, faces, initial, error, deferred=0):
    result = audit(points, edges)
    report = {
        "mesh": name,
        "declared_component_error_scenario": str(error),
        "faces": len(faces),
        "deferred_pairs": deferred,
        **{
            key: result[key]
            for key in ("status", "samples", "neighbor_pairs", "isolated_samples", "unresolved_pairs")
        },
    }
    if result["status"] == "CONFLICT":
        witness = result["witness"]
        report["witness"] = witness.get("path", [witness.get("a"), witness.get("b")])
        if "edges" in witness:
            least = min(
                min(abs(Fraction(bound)) for bound in item["dot_interval"]) for item in witness["edges"]
            )
            report["witness_min_absolute_dot"] = str(least)
    elif result["status"] == "CERTIFIED":
        flips = result["orientation"]
        roots = result["component_roots"]
        report["component_count"] = result["component_count"]
        choices = defaultdict(lambda: [0, 0])
        for vertex, root in roots.items():
            choices[root][flips[vertex] * initial[vertex] == 1] += 1
        report["minimum_disagreements_with_face_winding"] = sum(min(counts) for counts in choices.values())
    return report


def check(name, xyz, faces):
    normals, edges = references(xyz, faces)
    initial = {str(index): (-1 if index % 3 == 1 else 1) for index in range(len(xyz))}
    for error in (Fraction(0), Fraction("0.002")):
        points = {
            str(index): Point(str(index), position, tuple(initial[str(index)] * x for x in normal), error, {})
            for index, (position, normal) in enumerate(zip(xyz, normals))
        }
        yield summarize(name, points, edges, faces, initial, error)
        if error:
            retained = []
            threshold = Fraction("0.5")
            for a, b in edges:
                low, high = dot_interval(points[a], points[b])
                if low >= threshold or high <= -threshold:
                    retained.append((a, b))
            report = summarize(name, points, retained, faces, initial, error, len(edges) - len(retained))
            report["alignment_abs_dot_floor_for_retention"] = str(threshold)
            yield report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path, help="Official drill.tar.gz without extraction")
    args = parser.parse_args()
    with tarfile.open(args.archive, "r:gz") as archive:
        for name in MESHES:
            coordinates, faces = read_mesh(archive, name)
            for row in check(name, coordinates, faces):
                print(json.dumps(row))


if __name__ == "__main__":
    main()
