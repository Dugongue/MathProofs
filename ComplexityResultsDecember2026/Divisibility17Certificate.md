# Exact finite certificate

```python
"""Exact finite certificate for the DIV_17 F2-degree theorem."""
from itertools import combinations

MOD = 17
FULL_MASK = (1 << MOD) - 1


def rotate(mask: int, shift: int) -> int:
    shift %= MOD
    if shift == 0:
        return mask
    return ((mask << shift) | (mask >> (MOD - shift))) & FULL_MASK


def coefficient(n: int, omitted: tuple[int, ...]) -> int:
    omitted_set = set(omitted)
    residue_parities = 1
    for i in range(n):
        if i not in omitted_set:
            residue_parities ^= rotate(residue_parities, pow(2, i, MOD))
    return residue_parities & 1


def trailing_ones(n: int) -> int:
    count = 0
    while n - count > 0 and (((1 << (n - count)) // MOD) & 1):
        count += 1
    return count


checked = 0
for n in range(1, 33):
    run = trailing_ones(n)
    for missing_count in range(run):
        for omitted in combinations(range(n), missing_count):
            assert coefficient(n, omitted) == 0, (n, omitted)
            checked += 1
print(f"PASS: {checked} exact upper-coefficient identities for n = 1,...,32")
```
