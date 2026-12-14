"""Exact supplementary checks for Complementary obstructions to integral packing.

Run with Python 3.10+ and assertions enabled. No packages required.
"""
from itertools import combinations, product
from math import comb

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def q6():
    edges = list(combinations(range(4), 2))
    stars = [tuple(int(j in e) for e in edges) for j in range(4)]
    covers = [b for b in product(range(2), repeat=6)
              if all(any(x*y for x, y in zip(b, row)) for row in stars)]
    # Enumerate all possible loads respecting the largest tested capacity.
    loads = [(tuple(p[i]+p[j] for i, j in edges), sum(p))
             for p in product(range(3), repeat=4)]
    failures = []
    for w in product(range(3), repeat=6):
        t = min(sum(x*y for x, y in zip(w, b)) for b in covers)
        nu = max(v for a, v in loads if all(x <= y for x, y in zip(a, w)))
        if t > nu:
            failures.append((t, w, nu))
    assert min(failures) == (2, (1,)*6, 1)
    assert all(min(w) >= 1 for _, w, _ in failures)
    assert tuple(map(sum, zip(*stars))) == (2,)*6
    words = set()
    for r in range(5):
        for sub in combinations(stars, r):
            word = tuple(sum(row[i] for row in sub) % 2 for i in range(6))
            assert sum(word) == r*(4-r)
            words.add(word)
    assert len(words) == 8 and min(map(sum, words-{(0,)*6})) == 3
    print("Q6: 729 weights, first failure at 2, complement equal to original, binary distance 3.")


def rounding():
    # Loss is measured in numerator units. Test each possible intersection
    # of a cover with the at most two exceptional positions.
    count = 0
    for q in range(2, 33):
        for r, a, b in product(range(q), repeat=3):
            residues = (a, b)
            if r == 0:
                change = (q-a if a else 0, -b)
                targets = (0, 0)
            elif a+b < q+r:
                change = (-a, -b)
                targets = (0, 1)
            else:
                change = ((-a) % q, (-b) % q)
                targets = (1, 0)
            assert all((x+c) % q == 0 for x, c in zip(residues, change))
            for i, j in product(range(2), repeat=2):
                delta = i*change[0] + j*change[1]
                assert r+delta > q*(targets[0]-1)
                assert (-r) % q-delta > q*(targets[1]-1)
            count += 1
    print("Rounding:", count, "remainder and residue triples, all four cover intersections.")


def budgets():
    count = 0
    for t in range(3, 201):
        for r in range(3):
            assert 2*t-1+r > r*t
        assert 3*t-1 > 2*t+1
        for m in range(2, t//2+1):
            g, h = t-m+1, m-1
            assert 1+1+2*h+2*g == 2*t+2
            assert 2*(m-1) > m-1
            # A heavy row with at most one small extra match. Any
            # additional nonsmall match would exceed the residual budget.
            possible = [(x, y) for x in range(1, m)
                        for y in range(m, m+1) if x+y-2 <= m-1]
            assert possible == [(1, m)]
            assert 1+(m+1)-2 > m-1
            assert m-1 > m-2
            count += 1
    for n in range(1, 201):
        assert max(t*(n+1-2*t) for t in range(n+1)) == (n+1)**2//8
    print("Cuboid budgets:", count, "choices with m >= 2, and replication maxima through n=200.")


def determinant(a):
    # Fraction-free elimination.
    a = [list(x) for x in a]
    prev, sign = 1, 1
    for k in range(len(a)-1):
        if a[k][k] == 0:
            j = next((j for j in range(k+1, len(a)) if a[j][k]), None)
            if j is None:
                return 0
            a[j], a[k] = a[k], a[j]
            sign *= -1
        for i in range(k+1, len(a)):
            for j in range(k+1, len(a)):
                v = a[k][k]*a[i][j] - a[i][k]*a[k][j]
                assert v % prev == 0
                a[i][j] = v//prev
        prev = a[k][k]
    return sign*a[-1][-1]


def simplices():
    for k in range(2, 26):
        d = 2*k-1
        rows = [(0,)*d+(1,)]
        rows += [tuple(int(i == j) for j in range(d))+(1,) for i in range(d-1)]
        rows += [(1,)*(d-1)+(2, 1)]
        assert abs(determinant(rows)) == 2
        assert tuple(map(sum, zip(*rows))) == (2,)*d+(2*k,)
    print("Sharp simplices: determinant and half-sum through dimension 49.")


def binary_simplices():
    # Every full-dimensional binary simplex in dimension four. The only
    # lattice points in such a simplex at height one are its vertices.
    vertices = [v+(1,) for v in product(range(2), repeat=4)]
    counts = {}
    for rows in combinations(vertices, 5):
        q = abs(determinant(rows))
        if not q:
            continue
        counts[q] = counts.get(q, 0)+1
        if q == 1:
            continue
        residues = [a for a in product(range(q), repeat=5)
                    if all(sum(x*y for x, y in zip(a, col)) % q == 0
                           for col in zip(*rows))]
        assert len(residues) == q
        first = min(sum(a)//q for a in residues if any(a))
        assert first == 2
        for a in residues:
            if sum(a) != first*q:
                continue
            complement = tuple((-x) % q for x in a)
            assert complement in residues and sum(complement)//q >= first
    print("Binary 4-simplices:", comb(16, 5), "subsets, nonsingular counts by index", dict(sorted(counts.items())))


if __name__ == "__main__":
    q6()
    rounding()
    budgets()
    simplices()
    binary_simplices()
