# Finite checks for the binary deletion channel

[Main proof](README.md)

Run the following script with Python 3.10 or later and assertions enabled. It uses exact rational arithmetic on words of lengths one through six. It checks uniform thinning, score comparisons across a split, and the effect of changing the retention probability on the likelihood ratios. The test input laws are explicit examples chosen for the split bound. The asymptotic conclusions and the properties of optimizing laws require the mathematical arguments in the paper.

~~~text
Thinning conditional inequalities 13644
Split score comparisons 25968
Tilt and score comparisons 8232
Exact rational checks passed.
~~~

~~~python
"""Exact finite checks for deletion scores. Run with Python 3.10+.
The artificial reference laws satisfy the split domination bound.
These checks do not require an optimizer or test asymptotic conclusions.
"""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import combinations, product
from math import comb


@cache
def words(n):
    return tuple("".join(x) for x in product("01", repeat=n))


@cache
def prior(n):
    if n == 1:
        return {"0": F(1, 3), "1": F(2, 3)}
    out = {x: F(1, 2 ** (n+1)) for x in words(n)}
    out["0" * n] += F(3, 8)
    for a in range(1, n):
        for x in out:
            out[x] += prior(a)[x[:a]] * prior(n-a)[x[a:]] / (8 * (n-1))
    assert sum(out.values()) == 1
    return out


@cache
def retain(parts, k):
    # Keep empty block labels after conditional subsampling.
    marked = [(i, c) for i, part in enumerate(parts) for c in part]
    counts = Counter()
    for pattern in combinations(marked, k):
        trace = [""] * len(parts)
        for i, c in pattern:
            trace[i] += c
        counts[tuple(trace)] += 1
    total = comb(len(marked), k)
    assert sum(counts.values()) == total
    return {y: F(b, total) for y, b in counts.items()}


def ref(law, k):
    dist = Counter()
    for x, w in law.items():
        for y, prob in retain(x, k).items():
            dist[y] += w * prob
    assert sum(dist.values()) == 1
    return dist


def thinning(n):
    tested = 0
    for cut in ([None, n // 2] if n > 1 else [None]):
        if cut is None:
            law = {(x,): w for x, w in prior(n).items()}
        else:
            law = {(x, y): u*v for x, u in prior(cut).items()
                   for y, v in prior(n-cut).items()}
        Q = [ref(law, k) for k in range(n+1)]
        for j, k in combinations(range(n+1), 2):
            assert ref(Q[k], j) == Q[j]
            for x in law:
                row_k, row_j = retain(x, k), retain(x, j)
                assert ref(row_k, j) == row_j
                cond = Counter()
                for z, u in row_k.items():
                    for y, v in retain(z, j).items():
                        ratio = (row_j[y] / Q[j][y]) / (u / Q[k][z])
                        cond[y] += u * v * ratio / row_j[y]
                assert set(cond) == set(row_j)
                for value in cond.values():
                    assert 0 < value <= 1
                    tested += 1
    return tested


@cache
def row(x, p):
    n = len(x)
    return {y: v * comb(n, k) * p**k * (1-p)**(n-k)
            for k in range(n+1)
            for (y,), v in retain((x,), k).items()}


@cache
def output(n, p):
    dist = Counter()
    for x, w in prior(n).items():
        for y, v in row(x, p).items():
            dist[y] += v * w
    assert sum(dist.values()) == 1
    return dist


def split(n, p):
    tested = 0
    for a in range(1, n):
        b = n - a
        qa, qb, qn = output(a, p), output(b, p), output(n, p)
        for x in words(n):
            total = F(0)
            wn = row(x, p)
            for u, pu in row(x[:a], p).items():
                for v, pv in row(x[a:], p).items():
                    y = u + v
                    assert 8 * (n-1) * qn[y] >= qa[u] * qb[v]
                    # Exponentiate the base-two score difference.
                    ratio = (wn[y] / qn[y]) / ((pu / qa[u]) * (pv / qb[v]))
                    assert ratio <= 8 * (n-1) * wn[y] / (pu * pv)
                    total += pu * pv * ratio
                    tested += 1
            assert total <= 8 * (n-1) * (min(a, b) + 1)
    return tested


def tilt(n, p, h):
    q = 1-p
    error2 = F(0)
    tested = 0
    for k in range(n+1):
        ratio = (1+h/p)**k * (1-h/q)**(n-k)
        error2 += comb(n, k) * p**k * q**(n-k) * (ratio-1-h*(k-n*p)/(p*q))**2
    assert error2 == (1+h*h/(p*q))**n - 1 - n*h*h/(p*q)
    old, new = output(n, p), output(n, p+h)
    for x in words(n):
        for y, v in row(x, p).items():
            k = len(y)
            assert row(x, p+h)[y] / v == (1+h/p)**k * (1-h/q)**(n-k)
            assert row(x, p+h)[y] / new[y] == v / old[y]
            tested += 1
    return tested


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions to run the checks.")
    sizes = range(1, 7)
    probs = (F(1, 3), F(2, 3))
    print("Thinning conditional inequalities", sum(thinning(n) for n in sizes))
    print("Split score comparisons", sum(split(n, p) for n in sizes for p in probs))
    print("Tilt and score comparisons",
          sum(tilt(n, p, h) for n in sizes for p in probs for h in (F(-1,12), F(1,12))))
    print("Exact rational checks passed.")
~~~
