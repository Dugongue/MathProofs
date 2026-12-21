# Exact finite certificate

```python
"""Exact finite-state certificate for C0 of EQ_7 on two n-bit words."""
from functools import lru_cache
from itertools import combinations_with_replacement

MOD = 7
CAP = MOD - 2
UNITS = tuple(range(1, MOD))


def increment(counts, residue):
    j = residue - 1
    return counts[:j] + (min(CAP, counts[j] + 1),) + counts[j + 1:]


CANDIDATES = []
for size in range(CAP, 0, -1):
    for flips in combinations_with_replacement(UNITS, size):
        counts = [0] * (MOD - 1)
        subset_sums = {0}
        for g in flips:
            counts[g - 1] += 1
            subset_sums |= {(v + g) % MOD for v in tuple(subset_sums)}
        mask = sum(1 << v for v in subset_sums)
        CANDIDATES.append((size, tuple(counts), mask))


@lru_cache(None)
def safe_free_count(u, available):
    target = (-u) % MOD
    for size, counts, mask in CANDIDATES:
        if mask & (1 << target):
            continue
        if all(counts[j] <= available[j] for j in range(MOD - 1)):
            return size
    return 0


def expected(n):
    if n == 1:
        return 0
    if n in (2, 4, 5):
        return 2
    return 4 if n % 21 == 18 else 3


states = {(0, (0,) * (MOD - 1))}
history = [states]
offsets = [None]
for n in range(1, 46):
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

assert len(history[24]) == len(history[45]) == 3317
assert history[24] == history[45]
assert all(offsets[n] == expected(n) for n in range(1, 46))
print("PASS: S_24=S_45, 3317 states; all offsets n=1..45 match formula.")
```
