"""Finite checks for Entire tensor restriction spaces over arbitrary rings.

Run with Python 3.10 or newer and assertions enabled. No external libraries.
"""
from itertools import product
from math import gcd, isqrt


def chart_tests():
    # Ordinary slots u,z,u',z'. Equations include z squared.
    k = 4
    basis = [tuple(int(j == i) for j in range(k)) for i in range(k)]
    forms = [[(j, 0, 1), (0, j, -1)] for j in range(1, k)]
    forms += [[(i, 0, 1), (i ^ 2, 0, -1)] for i in range(k // 2)]
    forms += [[(1, 1, 1)]]
    forms += [[(i, j, 1), (i ^ 2, j ^ 2, -1)]
              for i, j in product(range(k), repeat=2)]

    def values(x, y, n):
        return tuple(sum(x[i] * y[j] * c for i, j, c in form) % n
                     for form in forms)

    for n in (2, 3, 4, 6, 8):
        zero = (0,) * len(forms)
        for y in product(range(n), repeat=k):
            for v in basis:
                # Ordinary coordinate labels suppress the ordinary square.
                assert (values(v, y, n) == zero) == (not any(y))
                assert (values(y, v, n) == zero) == (not any(y))
                # With all left slack entries one, the required right
                # slack entries are the coordinates from P_ij.
                slack = tuple((-value) % n for value in values(v, y, n))
                for h, form in enumerate(forms):
                    assert slack[h] == -sum(
                        c * y[j] for i, j, c in form if v[i]) % n
        count = 0
        for x, y in product(product(range(n), repeat=3), repeat=2):
            ok = values((1, *x), (1, *y), n) == zero
            assert ok == (x == y == (x[0], 1, x[0]) and x[0]**2 % n == 0)
            count += int(ok)
        assert count == sum(z*z % n == 0 for z in range(n))
        if n in (2, 4, 8):
            assert count == 2 ** ((n.bit_length() - 1) // 2)


def denominator_tests():
    for a, b in product(range(1, 13), repeat=2):
        s, t = 2**a, 3**b
        c2 = pow(s*s, -1, t*t)
        c1 = (s*s*c2 - 1) // (t*t)
        columns = []
        for d, c, base in ((s, c1, 2), (t, c2, 3)):
            # Cleared homogeneous coordinates for 1, v, free i, free j.
            u, v, i, j = d, d // base, 1, c
            assert 6*v*v - 5*u*v + u*u == 0
            columns.append((u*u, i*j))
        (x, y), (z, w) = columns
        assert x*w - y*z == 1


def residue_tests():
    for modulus in range(2, 501):
        assert any((2*v - 1)*(3*v - 1) % modulus == 0 for v in range(modulus))
        assert any((v*v - 13)*(v*v - 17)*(v*v - 221) % modulus == 0
                   for v in range(modulus))
    assert all(isqrt(k)**2 != k for k in (13, 17, 221))
    for n, order in ((4, 2**4*6), (6, 6*48)):
        assert sum(gcd(a*d-b*c, n) == 1 for a, b, c, d in
                   product(range(n), repeat=4)) == order


if __name__ == "__main__":
    chart_tests()
    denominator_tests()
    residue_tests()
    print("Chart, private factor constraints, denominator and residue tests passed.")
