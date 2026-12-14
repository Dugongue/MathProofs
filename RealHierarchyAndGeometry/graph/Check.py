"""Exact checks for the finite seed and scalar bounds."""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt


def require(ok):
    if not ok:
        raise ArithmeticError("check failed")


indices = frozenset(range(1, 7))
vertices = [(letter, frozenset([i])) for letter in "AB" for i in indices]
vertices += [("C", frozenset(t)) for t in combinations(indices, 2)]


def adjacent(v, w):
    letter, left = v
    other, right = w
    if letter == other:
        return letter == "C" and left.isdisjoint(right)
    if "C" in (letter, other):
        return bool(left & right)
    return left != right


neighbors = {v: {w for w in vertices if adjacent(v, w)} for v in vertices}
require(len(neighbors) == 27)
for v, near in neighbors.items():
    require(len(near) == 10 and v not in near)
    for w in vertices:
        if v != w:
            require(len(near & neighbors[w]) == (1 if w in near else 5))

# Coordinate cycle, interchange of the two sixes, and a cubic-surface reflection.
cycle = {v: (v[0], frozenset(i % 6 + 1 for i in v[1])) for v in vertices}
swap = {v: (dict(A="B", B="A", C="C")[v[0]], v[1]) for v in vertices}
reflect = {v: v for v in vertices}
for name, triple in (("A", frozenset([1, 2, 3])), ("B", frozenset([4, 5, 6]))):
    for i in triple:
        left = (name, frozenset([i]))
        right = ("C", triple - {i})
        reflect[left], reflect[right] = right, left
flip = {v: (v[0], frozenset({1: 2, 2: 1}.get(i, i) for i in v[1])) for v in vertices}
generators = (cycle, flip, swap, reflect)
for perm in generators:
    require(set(perm.values()) == set(vertices))
    for v in vertices:
        require(neighbors[perm[v]] == {perm[w] for w in neighbors[v]})
orbit = {vertices[0]}
for _ in range(len(vertices)):
    orbit |= {perm[v] for perm in generators for v in orbit}
require(orbit == set(vertices))

k = 40
a, b, m = 6 ** (2*k), 9 ** (2*k), 54 ** k
require(a*b == m*m and b >= 8*a)
require(isqrt(m)**2 == m and isqrt(b)**2 == b)
x = F(2, a*isqrt(b))
d = 3*x/b
require(x+d < 1 and d < F(1, 2))
require((1-x)*(1-d-x+b*d) >= 1-d)
require(a*a*b*x*x/(1+(a-1)*x) >= 1-d)
for a, b in ((a, b), (m, m)):
    q = F(1, 128*a*b*isqrt(b))
    p = (1-q)/(8*b)
    eps = p/(8*a*a*q)
    require(-(1-p-q)+3*a*p+2*q*eps*a < 0)
    require(-p/2+2*q*eps*a*a == -p/4)
    require(p/(64*a*a*b*b*q*q) == 32*(1-q) > 9)
require(q/d == F(3, 2)**(k//2)/768 > 1)
print("Verified 27 vertices, all common-neighbor counts, transitive automorphisms, and exact gap at k=40.")
