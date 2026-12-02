"""Exact finite controls for the displayed trinomial Frobenius proof.

Homogeneous polynomials in U,Y,W are keyed by the U,Y exponents. The
omitted W exponent is the common total degree minus those exponents.
"""

from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb


def add(p, *parts):
    result = Counter()
    for scale, poly in parts:
        for exponent, c in poly.items():
            result[exponent] += scale * c
    return {key: c % p for key, c in result.items() if c % p}


def mul(p, left, right):
    product = Counter()
    for (a, b), c in left.items():
        for (i, j), k in right.items():
            product[a + i, b + j] += c * k
    return add(p, (1, product))


@lru_cache(None)
def operator_power(p, v_exp, d_exp):
    # V^(v_exp) D^(d_exp), by the multinomial expansion of D=U-V.
    result = {}
    for u in range(d_exp + 1):
        sign = (-1) ** (d_exp - u)
        v = v_exp + d_exp - u
        for y in range(v + 1):
            c = sign * comb(d_exp, u) * comb(v, y) % p
            if c:
                result[u, y] = c
    return result


def truncated(p, h, m):
    return add(p, *((comb(m, i), operator_power(p, m-i, i))
                    for i in range(min(h - 1, m) + 1)))


def chain(p, h, target):
    u_poly = {(1, 0): 1}
    d_power = operator_power(p, 0, h)
    m = 1
    steps = 0
    for bit in bin(target)[3:]:
        t = truncated(p, h, m)
        two = truncated(p, h, 2*m)
        residual = add(p, (1, mul(p, t, t)), (-1, two))
        source = []
        for k in range(h, min(2*m, 2*h-2) + 1):
            c = sum(comb(m, i) * comb(m, k-i)
                    for i in range(max(0, k-m, k-h+1), min(m, h-1, k) + 1))
            source.append((c, mul(p, operator_power(p, 2*m-k, k-h), d_power)))
        assert add(p, *source) == residual
        # Inspect the support even before the crucial high-degree cancellation.
        union = set(t) | {(m, 0)}
        us = {a+i for a, b in union for i, j in union}
        assert len(us) <= 3 * (2*h+1)
        m *= 2
        steps += 1
        if bit == '1':
            increment = add(p, (1, mul(p, u_poly, two)), (-1, truncated(p, h, m+1)))
            expected = {}
            if m >= h-1:
                expected = add(p, (comb(m, h-1),
                                   mul(p, operator_power(p, m-h+1, 0), d_power)))
            assert increment == expected
            m += 1
            steps += 1
    assert m == target
    assert truncated(p, h, m) == add(p, (1, {(0, m): 1}), (1, {(0, 0): 1}))
    return steps


def rref(p, nonsquare, rows):
    def sub(x, y):
        return tuple((a-b) % p for a, b in zip(x, y))

    def prod(x, y):
        a, b = x
        c, d = y
        return ((a*c+nonsquare*b*d) % p, (a*d+b*c) % p)

    rows = [list(row) for row in rows]
    rank = 0
    for j in range(4):
        pivot = next((i for i in range(rank, len(rows)) if rows[i][j] != (0, 0)), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        a, b = rows[rank][j]
        inv_norm = pow((a*a - nonsquare*b*b) % p, -1, p)
        inverse = (a*inv_norm % p, -b*inv_norm % p)
        rows[rank] = [prod(entry, inverse) for entry in rows[rank]]
        for i, row in enumerate(rows):
            if i != rank:
                factor = row[j]
                rows[i] = [sub(t, prod(factor, s)) for t, s in zip(row, rows[rank])]
        rank += 1
    return rows[:rank]


def branch_tests(p):
    nonsquare = next(k for k in range(2, p) if pow(k, (p-1)//2, p) != 1)
    checked = 0
    for r, s in combinations(range(1, p), 2):
        for a in range(p):
            for b in range(1, p):
                for inverse in (False, True):
                    rows = []
                    for t, v in ((r, b), (s, -b)):
                        if inverse:
                            row = [(-t, 0), (-a*t, -v*t), (1, 0), (a, v)]
                        else:
                            row = [(-a, -v), (-a*t, -v*t), (1, 0), (t, 0)]
                        rows.append([(i % p, j % p) for i, j in row])
                    reduced = rref(p, nonsquare, rows)
                    assert len(reduced) == 2
                    assert all(sum(x != (0, 0) for x in row) <= 3 for row in reduced)
                    conjugates = [[(i, -j % p) for i, j in row] for row in reduced]
                    assert len(rref(p, nonsquare, reduced+conjugates)) == 4
                    checked += 1
    return checked


if __name__ == '__main__':
    chains = steps = 0
    for p in (2, 3, 5, 7, 11, 17, 31, 67):
        for h in (1, 2, 3, 4, 5, 8, 12, 17):
            first = 1
            while first < h:
                first *= p
            steps += chain(p, h, first)
            chains += 1
            if first == 1:
                steps += chain(p, 1, p)
                chains += 1
    branches = sum(branch_tests(p) for p in (3, 5, 7, 11))
    print(f'{chains} exact truncated chains, {steps} transitions, '
          f'{branches} split/nonsplit rank checks')
