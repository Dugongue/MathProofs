# Exact finite certificate

```python
"""Exact finite-state certificate for C0 of EQ_9 on two n-bit words."""
from functools import lru_cache
from itertools import combinations_with_replacement

MOD = 9
CAP = MOD - 2
UNITS = (1, 2, 4, 5, 7, 8)
INDEX = {g: j for j, g in enumerate(UNITS)}


def increment(counts, residue):
    j = INDEX[residue]
    return counts[:j] + (min(CAP, counts[j] + 1),) + counts[j + 1:]


CANDIDATES = []
for size in range(CAP, 0, -1):
    for flips in combinations_with_replacement(UNITS, size):
        counts = [0] * len(UNITS)
        subset_sums = {0}
        for g in flips:
            counts[INDEX[g]] += 1
            subset_sums |= {(v + g) % MOD for v in tuple(subset_sums)}
        CANDIDATES.append((size, tuple(counts), sum(1 << v for v in subset_sums)))


@lru_cache(None)
def safe_free_count(u, available):
    target = 1 << ((-u) % MOD)
    for size, counts, mask in CANDIDATES:
        if mask & target:
            continue
        if all(counts[j] <= available[j] for j in range(len(UNITS))):
            return size
    return 0


def expected(n):
    if n <= 5:
        return (None, 0, 2, 4, 3, 2)[n]
    residue = n % 27
    if residue == 24:
        return 5
    if residue in {1, 5, 10, 14, 17, 21, 25}:
        return 3
    return 4


states = {(0, (0,) * len(UNITS))}
history = [states]
offsets = [None]
for n in range(1, 88):
    a = pow(2, n - 1, MOD)
    next_states = set()
    for u, counts in states:
        for xb in (0, 1):
            for yb in (0, 1):
                gx = (1 - 2 * xb) * a % MOD
                gy = -(1 - 2 * yb) * a % MOD
                updated = increment(increment(counts, gx), gy)
                next_states.add(((u + (xb - yb) * a) % MOD, updated))
    states = next_states
    history.append(states)
    offsets.append(min(safe_free_count(u, c) for u, c in states if u))

assert len(history[33]) == len(history[87]) == 8423
assert history[33] == history[87]
assert all(offsets[n] == expected(n) for n in range(1, 88))
print("PASS: S_33=S_87, 8423 states; all offsets n=1..87 match formula.")
```
