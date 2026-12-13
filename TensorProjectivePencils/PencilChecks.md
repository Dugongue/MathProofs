# Finite checks for list recovery

This Python 3 code checks polynomial recovery and the intersection of two lists of lifts in small examples. It accompanies the proof of deterministic transporter recovery from ranks.

```python
"""Exact arithmetic regression checks for the deterministic list argument."""
from random import Random

rng = Random(102101)
# Binary polynomial basis over the field of order 256.
def times(a, b):
    v = 0
    while b:
        if b & 1:
            v ^= a
        a = ((a << 1) ^ (0x11B if a & 128 else 0))
        b >>= 1
    return v

def power(a, n):
    v = 1
    while n:
        if n & 1:
            v = times(v, a)
        a = times(a, a)
        n >>= 1
    return v

assert all(power(a, 255) == 1 for a in range(1, 256))
def add(p, key, val):
    v = p.get(key, 0) ^ val
    if v:
        p[key] = v
    elif key in p:
        del p[key]

def multiply(P, Q):
    ans = {}
    for (i,j), a in P.items():
        for (k,l), b in Q.items():
            add(ans, (i+k,j+l), times(a,b))
    return ans

def shift(P, c):
    ans = {}
    for (i,j), a in P.items():
        for l in range(j+1):
            if l & ~j == 0:
                add(ans, (i+l,l), times(a,power(c,j-l)))
    m = min(i for i,j in ans)
    return {(i-m,j):a for (i,j),a in ans.items()}

def recover(P, n):
    frontier = [(P,0)]
    bound = max(j for _,j in P)
    for bit in range(n):
        nxt = []
        for poly, prefix in frontier:
            for c in range(2):
                value = 0
                for (i,j), a in poly.items():
                    if i == 0:
                        value ^= times(a,power(c,j))
                if value == 0:
                    nxt.append((shift(poly,c),prefix | (c<<bit)))
        assert len(nxt) <= bound
        frontier = nxt
    return {v for _,v in frontier}

for _ in range(80):
    n = rng.randrange(3,10)
    roots = [rng.randrange(1<<n) for _ in range(5)]
    P = {(0,0): rng.randrange(1,256)}
    for x in roots:
        factor = {(0,1):1}
        factor.update({(i,0):1 for i in range(n) if x>>i & 1})
        P = multiply(P, factor)
    assert set(roots) <= recover(P,n)

# Distinct line lifts differing by arbitrary elements in a small error space.
for a in range(7):
    for _ in range(40):
        n = 2*a+6
        masks = [rng.randrange(1<<a) for _ in range(n)]
        def rand_lifts():
            lifts = []
            for j in range(a+1):
                prev = rng.randrange(1<<j)
                lifts.append(((prev | (1<<j))<<a) | rng.randrange(1<<a))
            return lifts
        def span(lifts):
            S = {0}
            for g in lifts:
                S |= {v^g for v in S}
            return S
        left, right = span(rand_lifts()), span(rand_lifts())
        assert len(left & right) >= 2

        indices = list(range((1<<a)+1))
        first = [(1<<(i+a)) | rng.choice(masks) for i in indices]
        second = [(1<<(i+a)) | rng.choice(masks) for i in indices]
        diffs = lambda L: {v^w for v in L for w in L if v != w}
        assert diffs(first) & diffs(second)
print("80 polynomial branch tests and 280 pairs of lift tests passed")
```
