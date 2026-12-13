# Finite checks for slice images and derivations

Run each block separately with Python 3.9 or newer and assertions enabled. These tests cover small examples of the two scans and specific scalar-derivation witnesses. They do not verify the asymptotic estimates or the oracle reduction.

## Erased coordinate scans

```python
"""Compare two erased-coordinate scans with full image enumeration."""
from itertools import product
from random import Random

def check(q, n, h, a, seed):
    rng = Random(seed)
    def vector(d):
        return tuple(rng.randrange(q) for _ in range(d))
    def space(d):
        return list(product(range(q), repeat=d))
    def dot(x, y):
        return sum(i*j for i, j in zip(x, y)) % q
    def matrix(m, d):
        return [vector(d) for _ in range(m)]
    def extend(S, x):
        return {tuple((i+c*j) % q for i, j in zip(v, x))
                for v in S for c in range(q)}
    def scan(rows, xi):
        S = {(0,)*len(rows[0])}
        read = {}
        for i, row in enumerate(rows):
            if row not in S:
                read[i] = xi[i]
                if not xi[i]:
                    S = extend(S, row)
        return S, read

    B, W, X = matrix(n, a), matrix(n, a), matrix(a, n)
    blocks = [matrix(a, a) for _ in range(a)]
    V, U = space(n), space(a)
    hits = [0]*h
    for x in V:
        C = [tuple(sum(dot(r, x)*M[i][j] for r, M in zip(X, blocks)) % q
                   for j in range(a)) for i in range(a)]
        error = {s: tuple(dot(row, s) for row in C) for s in U}
        image = set()
        for t in V:
            s = tuple(dot(col, t) for col in zip(*W))
            image.add(tuple(((x[i]*t[i] if i < h else 0) +
                             dot(B[i], error[s])) % q for i in range(n)))

        erased, read = scan(W[:h], x)
        free = erased
        for w in W[h:]:
            free = extend(free, w)
        for v in V:
            rows, _ = scan([(v[i],)+B[i] for i in range(h)], x)
            def feasible(s):
                u = error[s]
                if any(r[0] != dot(r[1:], u) for r in rows):
                    return False
                if any(v[i] != dot(B[i], u) for i in range(h, n)):
                    return False
                residual = list(s)
                for i in range(h):
                    if W[i] not in erased:
                        t = (v[i]-dot(B[i], u))*pow(read[i], -1, q)
                        residual = [(b-t*w) % q for b, w in zip(residual, W[i])]
                return tuple(residual) in free
            assert any(feasible(s) for s in U) == (v in image)
        for i in range(h):
            hits[i] += tuple(int(j == i) for j in range(n)) in image
    assert sum(4*c < len(V) for c in hits) <= 4*q*a
    return len(V)**2

total = sum(check(q, n, h, a, seed)
            for q, n in [(2, 5), (3, 4), (5, 3)]
            for h in (n-1, n) for a in (1, 2) for seed in range(2))
print("membership checks", total)
```

## Scalar derivations

```python
"""Exact checks of the scalar-derivation witness and its integer identity."""
from collections import defaultdict

def combine(*terms):
    return [sum((a[i] if i < len(a) else 0) for a in terms)
            for i in range(max(map(len, terms)))]

def mul(a, b):
    out = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out

def check_polynomials():
    f0 = combine([1]*4, mul([-1]*3, [1]*7))
    g0 = combine(mul([1]*3, [1]*5), mul([-1]*7, [1]*4))
    assert f0[0] == 0 and g0[:3] == [0, 0, 0]
    h = combine(mul([0, 1, 1, 1], f0[1:]), mul([-1, 0, -1, -1, -1], g0[3:]))
    assert h[0] == 1 and not any(h[1:])

def check_rank(n, p):
    equations = defaultdict(dict)
    for a,b in [(0, 0), (1, 7), (3, 4), (7, 5)]:
        for i in range(n):
            triple = (i, (i+a)%n, (i+b)%n)
            for j in range(3):
                for v in range(n):
                    row = triple[:j]+(v,)+triple[j+1:]
                    equations[row][(j, triple[j], v)] = 1
    pivots = {}
    for v in equations.values():
        while v:
            j = min(v)
            if j not in pivots:
                u = pow(v[j], -1, p)
                pivots[j] = {l:x*u%p for l,x in v.items()}
                break
            c = v[j]
            for l,x in pivots[j].items():
                v[l] = (v.get(l, 0) - c*x)%p
                if not v[l]:
                    del v[l]
    assert len(pivots) == 3*n*n-2

check_polynomials()
for size in [17, 18, 19, 20, 23]:
    for prime in [2, 3, 5, 7, 11, 17, 19]:
        check_rank(size, prime)
print("The integral identity and 35 derivation ranks passed.")
```
