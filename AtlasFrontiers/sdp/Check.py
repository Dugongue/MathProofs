"""Rational checks for graph thresholds and exposed SDP values. Run with Python 3."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd


def dot(x, y):
    assert len(x) == len(y)
    return sum(a*b for a, b in zip(x, y))


def kneser():
    for p in range(3, 31):
        for q in range(1, (p+1)//2):
            if gcd(p, q) > 1:
                continue
            n, k = 2*p*p, 2*p*q
            for j, value in [(0, -F(q, p-q)), (2*q*q, 0), (p*q+q*q, F(1, 2))]:
                assert 0 <= j < k and 2*k-j <= n
                assert F(n*j-k*k, k*(n-k)) == value
    # Vectors multiplied by three to make them integral.
    sets = [set(s) for s in combinations(range(9), 3)]
    vec = [[3*int(i in s)-1 for i in range(9)] for s in sets]
    assert all(sum(col) == 0 for col in zip(*vec))
    assert all(dot(x, x) == 18 for x in vec)
    counts = [0]*3
    for i, j in combinations(range(len(sets)), 2):
        size = len(sets[i] & sets[j])
        counts[size] += 1
        assert F(dot(vec[i], vec[j]), 18) == F(size-1, 2)
    assert counts == [840, 1890, 756]
    print('KG(9,3) distinct terminal pairs by intersection size:', counts)


def averages():
    units = [(F(1), F(0)), (F(-1), F(0)), (F(0), F(1))]
    units += [(F(a, 5), F(b, 5)) for a, b in [(3, 4), (-3, 4), (4, 3), (-4, 3)]]
    a = [F(1, 2), 0]*4
    ok = 0
    for slots in product(units, repeat=4):
        b = [u/2 for pair in slots for u in pair]
        assert dot(a, a) == dot(b, b) == 1
        for i, pair in enumerate(slots):
            assert dot(b[2*i:2*i+2], pair) == F(1, 2)
        total = sum(x for x, _ in slots)
        assert dot(a, b) == total/4
        ok += int(dot(a, b) == 0)
    print('Four-slot averages:', len(units)**4, 'zero sums:', ok)


def thresholds():
    for m in range(1, 13):
        eta = F(1, 2)
        for _ in range(m):
            eta *= eta
        assert eta == F(1, 1 << (1 << m))
        # Squared displacement 2-2*sqrt(1-eta^2) <= 4*eta^2.
        assert 0 <= 1-2*eta**2 and (1-2*eta**2)**2 <= 1-eta**2
        for r in [F(7, 3), F(3), F(11, 2)]:
            v = 1000*m
            new_edge = -1/(r-1)/(1+2*v*eta)
            assert 1-1/new_edge == r+2*(r-1)*v*eta
    print('Threshold perturbation identities: 36')


def carrier():
    # Local pencil [[1,z,0],[z,a^2,0],[0,0,v]] and [z-a] as a
    # separate equality. Check the two-sided support with nonunique v.
    grid = [F(i, 3) for i in range(-5, 6)]
    for a, v in product(grid, grid):
        M = [[1, a, 0], [a, a*a, 0], [0, 0, abs(v)]]
        N = [[a, a*a, 0], [a*a, a**3, 0], [0, 0, a*abs(v)]]
        for row, row2 in zip(M, N):
            assert [a*x for x in row] == row2
            assert dot(row2, [-a, 1, 0]) == 0
        for u in grid + [a*v]:
            assert (dot([-a, 1], [v, u]) == 0) == (u == a*v)
    print('Forced-coordinate range identities:', len(grid)**2)


if __name__ == '__main__':
    kneser()
    averages()
    thresholds()
    carrier()
