"""Verify a sufficient two-orientation rank-loss certificate with rational arithmetic.

Run without arguments for the sharp disk example, or pass a JSON file with
radius, vertices [Re(a), Im(a), Re(b), Im(b)] and oriented triangles.
Use integers or quoted rational strings for numbers. The triangles specify an
integral 2-chain in the measured complex and the indexed vertex coefficients
are those of its measured PL field. The caller must match them to the data.
"""

import json
import sys
from collections import Counter
from fractions import Fraction as F


def rational(x):
    if type(x) not in (str, int):
        raise ValueError("use integers or rational strings")
    return F(x)


def min_squared(p, q):
    u, v = q[0] - p[0], q[1] - p[1]
    den = u*u + v*v
    t = min(F(1), max(F(0), -(u*p[0] + v*p[1])/den)) if den else F(0)
    return (p[0] + t*u)**2 + (p[1] + t*v)**2


def crossing(p, q):
    area = p[0]*q[1] - p[1]*q[0]
    if p[1] <= 0 < q[1] and area > 0:
        return 1
    if q[1] <= 0 < p[1] and area < 0:
        return -1
    return 0


def certificate(data):
    radius = rational(data["radius"])
    vertices = [tuple(map(rational, row)) for row in data["vertices"]]
    if radius <= 0 or any(len(row) != 4 for row in vertices):
        raise ValueError("invalid radius or coefficient format")
    edges = Counter()
    neighbors = {}
    for tri in data["triangles"]:
        if len(tri) != 3 or any(type(i) != int or not 0 <= i < len(vertices) for i in tri) or len(set(tri)) != 3:
            raise ValueError("invalid triangle")
        for i, j in zip(tri, tri[1:] + tri[:1]):
            neighbors.setdefault(i, set()).add(j)
            neighbors.setdefault(j, set()).add(i)
            edges[min(i, j), max(i, j)] += 1 if i < j else -1
    if not neighbors:
        raise ValueError("empty chain")
    reached = set()
    stack = [next(iter(neighbors))]
    while stack:
        i = stack.pop()
        if i not in reached:
            reached.add(i)
            stack.extend(neighbors[i] - reached)
    if len(reached) != len(neighbors):
        raise ValueError("certificate chain must have connected support")
    deg_a = deg_b = 0
    for (i, j), weight in edges.items():
        if not weight:
            continue
        a, b = vertices[i][:2], vertices[i][2:]
        c, d = vertices[j][:2], vertices[j][2:]
        x, y = min_squared(a, c), min_squared(b, d)
        # Sufficient edge-wide bound sqrt(x) + sqrt(y) >= radius.
        rem = radius**2 - x - y
        if min(x, y) == 0 or (rem > 0 and rem**2 > 4*x*y):
            return {"certified": False, "reason": "protected nonzero phases unverified on boundary edge"}
        deg_a += weight*crossing(a, c)
        deg_b += weight*crossing(b, d)
    return {"certified": bool(deg_a and deg_b), "boundary_winding_a": deg_a, "boundary_winding_b": deg_b}


def sharp_disk():
    square = [(1, 0), (1, 1), (-1, 1), (-1, -1), (1, -1)]
    boundary = [[x, y, x, sign*y] for sign in (1, 1, -1) for x, y in square]
    size = len(boundary)
    return {"radius": 2, "vertices": [[0, 0, 0, 0], *boundary],
            "triangles": [[0, 1+i, 1+(i+1) % size] for i in range(size)]}


if __name__ == "__main__":
    if len(sys.argv) == 1:
        data = sharp_disk()
    elif len(sys.argv) == 2:
        with open(sys.argv[1], encoding="utf-8") as stream:
            data = json.load(stream)
    else:
        raise SystemExit("usage: python check_winding.py [certificate.json]")
    print(json.dumps(certificate(data)))
