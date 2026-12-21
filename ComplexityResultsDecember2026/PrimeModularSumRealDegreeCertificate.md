# Exact finite certificate

```python
"""Exact finite base certificates for real degree of two-word SUM_p."""

CASES = {
    5: {3: (1, 5)},
    11: {6: (1, -11), 7: (2, -22)},
    13: {7: (1, 13), 8: (2, -26)},
    19: {10: (1, -19), 11: (2, -38), 12: (3, -152)},
    29: {15: (1, 29), 16: (2, -58), 17: (3, -116)},
}


def multiply(poly, weight, p):
    out = list(poly)
    for residue, coefficient in enumerate(poly):
        out[(residue + weight) % p] -= coefficient
    return out


def signed_coefficient(p, n, omitted_x_bit=None):
    poly = [1] + [0] * (p - 1)
    for word in range(2):
        for i in range(n):
            if word == 0 and i == omitted_x_bit:
                continue
            poly = multiply(poly, pow(2, i, p), p)
    return poly[0]


for p, witnesses in CASES.items():
    weights = [pow(2, i, p) for i in range(p - 1)]
    assert set(weights) == set(range(1, p))
    block = [1] + [0] * (p - 1)
    for a in weights:
        block = multiply(block, a, p)
    assert block == [p - 1] + [-1] * (p - 1)  # p-J

    top = [signed_coefficient(p, n) for n in range(1, p)]
    assert {n for n, value in enumerate(top, 1) if value == 0} == set(witnesses)
    for n, (bit, expected) in witnesses.items():
        assert signed_coefficient(p, n, bit) == expected
    print(f"p={p}: exact base n=1..{p-1}, zeros {sorted(witnesses)} PASS")
```
