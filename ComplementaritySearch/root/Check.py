"""Exact tests of scalar elimination and rank changes. Python 3.10+, no packages."""
from fractions import Fraction as F
from itertools import product
from math import factorial
from random import Random


def det(A):
    if not A:
        return F(1)
    return sum((-1)**i*v*det([row[:i]+row[i+1:] for row in A[1:]])
               for i, v in enumerate(A[0]))


def principal(A, J):
    return [[A[i][j] for j in J] for i in J]


def masks(n):
    for b in product((0, 1), repeat=n):
        yield [i for i, a in enumerate(b) if a]


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def basic(A, q, J):
    B = principal(A, J)
    d = det(B)
    assert d
    z = [F(0)]*len(q)
    for k, j in enumerate(J):
        z[j] = det([row[:k]+[-q[i]]+row[k+1:] for row, i in zip(B, J)])/d
    return z


def slacks(A, q, z):
    return [a+dot(row, z) for a, row in zip(q, A)]


def valid(A, q, z):
    w = slacks(A, q, z)
    return min(z+w+[0]) >= 0 and dot(z, w) == 0


def oracle(A, q):
    for J in masks(len(A)):
        if det(principal(A, J)) > 0:
            z = basic(A, q, J)
            if valid(A, q, z):
                return z
    return None


def witness(M, y):
    J = [i for i, a in enumerate(y) if a]
    assert J and all(u*dot(row, y) <= 0 for u, row in zip(y, M))
    d = {j: -dot(M[j], y)/y[j] for j in J}
    for i in list(J):
        d[i] = 0
        A = principal(M, J)
        for k, j in enumerate(J):
            A[k][k] += d[j]
        if det(A) > 0:
            J.remove(i)
    assert det(principal(M, J)) <= 0


def scalar(M, q):
    # One level of the total bit algorithm with a small exhaustive child solver.
    n = len(q)
    D = [row[1:] for row in M[1:]]
    c = [row[0] for row in M[1:]]
    B = factorial(n)*max(2, *(abs(v) for row in M for v in row))**n
    grid = F(1, 1 << (B*B).bit_length())
    limit = (n+1)*B*max(1, *map(abs, q))
    right = 1 << limit.bit_length()

    def point(t, support=None):
        b = [a+t*v for a, v in zip(q[1:], c)]
        y = oracle(D, b) if support is None else basic(D, b, support)
        if y is None:
            return None
        return [t]+y

    def f(z):
        return dot(M[0], z)+q[0]

    def end(z):
        assert valid(M, q, z)
        return 'solution'

    def failed(z, z2):
        witness(M, [a-b for a, b in zip(z, z2)])
        return 'sign'

    def support(z):
        return [i for i, v in enumerate(z[1:]) if v]

    lo, hi = point(F(0)), point(F(right))
    if lo is None or hi is None:
        return 'child'
    if f(lo) >= 0:
        return end(lo)
    if f(hi) < 0:
        return failed(hi, point(hi[0]+1, support(hi)))
    if not f(hi):
        return end(hi)
    while hi[0]-lo[0] > grid:
        z = point(lo[0]+((hi[0]-lo[0])//(2*grid))*grid)
        if z is None:
            return 'child'
        if not f(z):
            return end(z)
        if f(z) > 0:
            hi = z
        else:
            lo = z

    low, high = lo[0], hi[0]
    for J in (support(lo), support(hi)):
        def forms(t):
            z = point(F(t), J)
            return z[1:]+slacks(M, q, z)[1:]
        for a, b in zip(forms(0), forms(1)):
            if b > a:
                low = max(low, -a/(b-a))
            elif b < a:
                high = min(high, -a/(b-a))
            else:
                assert a >= 0
    assert low <= high
    u, v = (point(low, support(z)) for z in (lo, hi))
    if u != v:
        return failed(u, v)
    a, b = (lo, u) if f(u) >= 0 else (u, hi)
    return end([(f(b)*x-f(a)*y)/(f(b)-f(a)) for x, y in zip(a, b)])


def trial():
    rng = Random(309)
    counts = {}
    for A in product(range(-1, 2), repeat=4):
        M = [list(A[:2]), list(A[2:])]
        for q in product(range(-1, 2), repeat=2):
            result = scalar(M, q)
            counts[result] = counts.get(result, 0)+1
            if result != 'solution':
                assert any(det(principal(M, J)) <= 0 for J in masks(2))
    print("729 scalar tests:", counts)
    count = 0
    while count < 100:
        row = lambda: [rng.randint(-4, 4) for _ in range(3)]
        A = [[3 if i == j else (rng.randint(-2, 2) if j < i else 0)
              for j in range(3)] for i in range(3)]
        u, v, q = row(), row(), row()
        M = [[x+a*b for x, b in zip(r, v)] for r, a in zip(A, u)]
        if any(det(principal(M, J)) <= 0 for J in masks(3)):
            continue
        z = oracle(M, q)
        t = dot(v, z)
        assert z == oracle(A, [a+t*b for a, b in zip(q, u)])
        assert scalar(M, q) == 'solution'
        for J in masks(3):
            ratio = det(principal(M, J))/det(principal(A, J))
            assert ratio == 1-dot(v, basic(A, u, J)) > 0
        count += 1
    print("100 rank changes, 800 determinant ratios and 100 scalar solves passed.")


if __name__ == '__main__':
    trial()
