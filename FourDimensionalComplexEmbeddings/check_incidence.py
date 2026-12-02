"""Check the combinatorics of the trivalent edge replacement."""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random


def replace(vertex_count, edges, triangles):
    appearances = defaultdict(list)
    for face, triangle in enumerate(triangles):
        for edge in combinations(triangle, 2):
            appearances[edge].append(face)

    next_vertex = vertex_count
    face_side = {}
    half_edges = set()
    bigons = []
    for u, v in sorted(edges):
        copies = []
        for face in appearances[(u, v)] or [None]:
            midpoint = next_vertex
            next_vertex += 1
            copies.append(midpoint)
            half_edges.add((u, midpoint))
            half_edges.add((v, midpoint))
            face_side[(face, u, v)] = midpoint
        bigons.extend((u, left, v, right) for left, right in zip(copies, copies[1:]))

    polygons = []
    for i, (a, b, c) in enumerate(triangles):
        polygons.append((a, face_side[i, a, b], b, face_side[i, b, c], c, face_side[i, a, c]))
    polygons.extend(bigons)
    output_faces = []
    for polygon in polygons:
        center = next_vertex
        next_vertex += 1
        for a, b in zip(polygon, polygon[1:] + polygon[:1]):
            output_faces.append(tuple(sorted((a, b, center))))

    assert len(output_faces) == len(set(output_faces))
    face_counts = Counter(edge for triangle in output_faces for edge in combinations(triangle, 2))
    assert max(face_counts.values(), default=0) <= 3
    output_edges = set(face_counts) | half_edges
    n, e, f, b = vertex_count, len(edges), len(triangles), len(bigons)
    assert b == sum(max(0, len(appearances[edge])-1) for edge in edges)
    assert (next_vertex, len(output_edges), len(output_faces)) == (
        n + e + f + 2*b, 2*e + 6*f + 6*b, 6*f + 4*b
    )
    assert next_vertex + len(output_edges) + len(output_faces) <= n + 3*e + 49*f


if __name__ == "__main__":
    rng = Random(4813)
    triangles = list(combinations(range(5), 3))
    for mask in range(1 << len(triangles)):
        faces = [triangle for i, triangle in enumerate(triangles) if (mask >> i) & 1]
        # Include all possible edges, so unoccupied edges are tested too.
        replace(5, set(combinations(range(5), 2)), faces)
    for _ in range(512):
        n = rng.randrange(16)
        cutoff = rng.random()
        faces = [triangle for triangle in combinations(range(n), 3) if rng.random() < cutoff]
        edges = {edge for face in faces for edge in combinations(face, 2)}
        edges.update(edge for edge in combinations(range(n), 2) if rng.randrange(5) == 0)
        replace(n, edges, faces)
    print("PASS 1,024 exhaustive masks and 512 generated masks")
