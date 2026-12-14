"""Exact examples for the trace reduction and the wire construction."""
from fractions import Fraction
from itertools import product


def mul(x, y):
    # In the integral basis 1, w with w*w = w+1.
    a, b = x
    c, d = y
    return a*c+b*d, a*d+b*c+b*d


def times(xs):
    a = 1, 0
    for x in xs:
        a = mul(a, x)
    return a


def trace(x):
    return 2*x[0]+x[1]


def splitting():
    one, w = (1, 0), (0, 1)
    V = [[one, w], [one, (1, -1)]]
    P = [[(1, -1), (-1, 0)], [(0, -1), one]]  # adj(V) transpose
    basis = [one, w]
    rows = []
    for i, j, k in product(range(2), repeat=3):
        row = []
        total = 0, 0
        for a, b, c in product(range(2), repeat=3):
            coef = times([V[i][a], P[j][b], P[k][c]])  # 5 times B
            row.append(coef)
            m = mul(basis[b], basis[c])[a]
            total = total[0]+coef[0]*m, total[1]+coef[1]*m
        assert total == (5*int(i == j == k), 0)
        rows.append(row)
    return rows


def check_trace():
    rows = splitting()
    checked = 0
    for n in range(1, 4):
        H = 2 * 5**n
        h = (n*H-1).bit_length()
        k = 2**h // H
        scale = Fraction(k*H, 2**h)
        assert 0 <= 1-scale < Fraction(1, n)
        b, q = 3, h+2
        for entries in product(*([sum(rows, [])]*n)):
            coefficient = Fraction(trace(times(entries)), H)
            assert (scale*coefficient*2**(b+h)/2**b).denominator == 1
            assert (scale*coefficient*2**q/2**(q-h)).denominator == 1
            checked += 1
    return checked


def check_triangle():
    A = {1, 2, 4, 5, 10, 11, 13, 14}
    m = max(A)
    kept = [(i, j, k) for i, j, k in product(range(1, 3*m+1), repeat=3)
            if j-i in A and k-j in A and Fraction(k-i, 2) in A]
    assert all(j-i == k-j for i, j, k in kept)
    assert len(kept) >= m*len(A)
    for a, b in [(0, 1), (1, 2), (2, 0)]:
        assert len({(p[a], p[b]) for p in kept}) == len(kept)
    return len(kept)


if __name__ == "__main__":
    print("Trace coefficients checked", check_trace())
    print("Disjoint diagonal terms recovered", check_triangle())
