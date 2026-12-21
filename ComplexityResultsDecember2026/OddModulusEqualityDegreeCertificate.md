# Exact finite certificate

```python
"""Independent small checks for the modular-equality F2 degree theorem."""
MODULI = (3, 5, 7, 9)


def order_two(m):
    r, a = 0, 1
    while True:
        r += 1
        a = 2 * a % m
        if a == 1:
            return r


def multiply_factor(poly, g, m):
    shifted = 0
    for u in range(m):
        if poly >> u & 1:
            shifted ^= 1 << ((u + g) % m)
    return poly ^ shifted


def degree_by_mobius(m, n):
    width = 2 * n
    xmask = (1 << n) - 1
    coeff = bytearray(1 << width)
    for bits in range(1 << width):
        coeff[bits] = ((bits & xmask) - ((bits >> n) & xmask)) % m == 0
    for i in range(width):
        step = 1 << i
        for bits in range(1 << width):
            if bits & step:
                coeff[bits] ^= coeff[bits ^ step]
    return coeff


for m in MODULI:
    r = order_two(m)
    B = 1
    for i in range(r):
        B = multiply_factor(B, pow(2, i, m), m)
    assert B == (((1 << m) - 1) ^ 1)
    for g in range(1, m):
        P = multiply_factor(1, g, m)
        # B times any nonempty factor equals that factor.
        BP = B
        BP = multiply_factor(BP, g, m)
        assert BP == P
    for n in range(1, 9):
        coeff = degree_by_mobius(m, n)
        degree = max(bits.bit_count() for bits, value in enumerate(coeff) if value)
        if n + r <= 8:
            next_coeff = degree_by_mobius(m, n + r)
            next_degree = max(bits.bit_count() for bits, value in enumerate(next_coeff) if value)
            assert 2 * (n + r) - next_degree <= 2 * n - degree
        if n <= 5:
            for bits, value in enumerate(coeff):
                poly = 1
                for i in range(n):
                    if bits >> i & 1:
                        poly = multiply_factor(poly, pow(2, i, m), m)
                    if bits >> (n + i) & 1:
                        poly = multiply_factor(poly, -pow(2, i, m), m)
                assert (poly & 1) == value
    print(f"m={m}, r={r}: block and coefficient checks pass")
```
