# Exact finite certificate

```python
"""Exact finite-state certificate for C0 of EQ_5 on two n-bit words."""
from itertools import product

M = 5
CAP = M - 2
ZERO = (0,) * 4
EXPECTED = lambda n: 0 if n == 1 else (1 if n % 10 in {1, 5, 8} else 2)


def increment(counts, residue):
    out = list(counts)
    index = residue - 1
    out[index] = min(CAP, out[index] + 1)
    return tuple(out)


def safe_free_count(residue, counts):
    # Counts are capped at 3. Four unit flips would span Z/5Z.
    for size in (3, 2, 1):
        for chosen in product(*(range(c + 1) for c in counts)):
            if sum(chosen) != size:
                continue
            subset_sums = {0}
            for j, copies in enumerate(chosen):
                for _ in range(copies):
                    subset_sums |= {(s + j + 1) % M for s in tuple(subset_sums)}
            if (-residue) % M not in subset_sums:
                return size
    return 0


states = {(0, ZERO)}
history = [states]
offsets = [None]
for n in range(1, 31):
    a = pow(2, n - 1, M)
    next_states = set()
    for u, counts in states:
        for xb in (0, 1):
            for yb in (0, 1):
                gx = (1 - 2 * xb) * a % M
                gy = -(1 - 2 * yb) * a % M
                updated = increment(increment(counts, gx), gy)
                next_states.add(((u + (xb - yb) * a) % M, updated))
    states = next_states
    history.append(states)
    offsets.append(min(safe_free_count(u, c) for u, c in states if u))

assert len(history[10]) == len(history[30]) == 101
assert history[10] == history[30]
assert all(offsets[n] == EXPECTED(n) for n in range(1, 31))
print("PASS: S_10=S_30, 101 states; all offsets n=1..30 match formula.")
```
