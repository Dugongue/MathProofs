"""Exact arithmetic controls for the cyclic root and Gaussian multipliers."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb
from random import Random


def zero(rows, cols):
    return [[0 for _ in range(cols)] for _ in range(rows)]


def ident(n):
    a = zero(n, n)
    for i in range(n):
        a[i][i] = 1
    return a


def matmul(a, b):
    c = zero(len(a), len(b[0]))
    for i, row in enumerate(a):
        for k, x in enumerate(row):
            if x:
                for j, y in enumerate(b[k]):
                    if y:
                        c[i][j] += x * y
    return c


def matpow(a, n):
    ans = ident(len(a))
    for bit in bin(n)[2:]:
        ans = matmul(ans, ans)
        if bit == "1":
            ans = matmul(ans, a)
    return ans


def completion_controls():
    rng = Random(61202)
    checks = 0
    for m, n, d in product(range(2, 5), range(2, 5), range(2, 5)):
        for _ in range(3):
            # Choose the anchor first within each side. The shift order is
            # columns 0,1; all other columns; extra rows; rows 0,1.
            slots = list(range(m, m+n)) + list(range(2, m)) + [0, 1]
            size = m+n
            u = [[rng.randrange(-3, 4) for j in range(2)] for i in range(m-2)]
            v = [[rng.randrange(-3, 4) for j in range(n-2)] for i in range(2)]
            p, pi = ident(size), ident(size)
            for i in range(m-2):
                for j in range(2):
                    p[i+2][j] = u[i][j]
                    pi[i+2][j] = -u[i][j]
            for i in range(2):
                for j in range(n-2):
                    p[m+i][m+j+2] = -v[i][j]
                    pi[m+i][m+j+2] = v[i][j]
            assert matmul(p, pi) == ident(size) == matmul(pi, p)
            shift = zero(size, size)
            for src, dest in zip(slots, slots[1:]):
                shift[dest][src] = 1
            bridge = matmul(matmul(p, shift), pi)
            matrix = zero(size*d, size*d)
            epsilon = Fraction(1, 5)
            for i in range(size):
                for t in range(d-1):
                    matrix[i*d+t+1][i*d+t] = 1
                for j in range(size):
                    matrix[i*d][j*d+d-1] = epsilon * bridge[i][j]

            high = matpow(matrix, d*(size-2))
            assert matpow(matrix, d*size) == zero(size*d, size*d)
            assert any(map(any, matpow(matrix, d*size-1)))

            target = zero(size, size)
            for i in range(m):
                left = [int(i == 0), int(i == 1)] if i < 2 else u[i-2]
                for j in range(n):
                    right = [int(j == 0), int(j == 1)] if j < 2 else [
                        v[0][j-2], v[1][j-2]
                    ]
                    target[i][m+j] = sum(a*b for a, b in zip(left, right))
            for i, j, a, b in product(range(size), range(size), range(d), range(d)):
                assert high[i*d+a][j*d+b] == (
                    epsilon**(size-2) * target[i][j] * int(a == b)
                )
            checks += 1
    return checks


def mul_gaussian(a, b):
    x, y = a
    u, v = b
    return x*u-y*v, x*v+y*u


def power_gaussian(a, k):
    ans = (1, 0)
    for _ in range(k):
        ans = mul_gaussian(ans, a)
    return ans


def gaussian_zero_design(m):
    design = Counter({(1, 0): 1})
    for k in range(1, m+1):
        v = next(
            (x, y)
            for x, y in product(range(-m-2, m+3), repeat=2)
            if power_gaussian((x, y), k)[0] < 0
        )
        w = (v[0], -v[1])
        layer = Counter({(1, 0): -2*power_gaussian(v, k)[0]})
        layer.update([v, w])
        next_design = Counter()
        for a, b in product(design, layer):
            next_design[mul_gaussian(a, b)] += design[a] * layer[b]
        design = next_design
    return design


def multiplier_controls():
    checks = 0
    for d in range(3, 9):
        m = 2*((d-1)//2)
        design = gaussian_zero_design(m)
        design[(1, 0)] -= 1
        for prime, scale in product([2, 5, 7], [1, 8, 31]):
            denominator = prime
            bound = max(abs(x)+abs(y) for x, y in design)
            while denominator < scale*m*bound or denominator <= m:
                denominator *= prime
            # Work with Gaussian-integer numerators and a common denominator.
            points = Counter({(denominator, 0): 1, (-denominator, 0): 1})
            for j in range(1, m+1):
                c = (-1)**(m-j)*comb(denominator, j)*comb(denominator-j-1, m-j)
                if c >= 0:
                    for (x, y), count in design.items():
                        points[(j*x, j*y)] += c*count
                        points[(-j*x, -j*y)] += c*count
                else:
                    points[(j, 0)] -= c
                    points[(-j, 0)] -= c
            for (x, y), count in points.items():
                assert count == points[(x, -y)] == points[(-x, -y)]
                if (x, y) not in [(denominator, 0), (-denominator, 0)]:
                    assert scale**2 * (x*x+y*y) <= denominator**2
            for k in range(1, d):
                powers = [power_gaussian(z, k) for z in points]
                assert sum(c*w[0] for c, w in zip(points.values(), powers)) == 0
                assert sum(c*w[1] for c, w in zip(points.values(), powers)) == 0
            checks += 1
    return checks


if __name__ == "__main__":
    print(f"{completion_controls()} exact rational cyclic-root checks passed.")
    print(f"{multiplier_controls()} exact Gaussian multiplier checks passed.")
