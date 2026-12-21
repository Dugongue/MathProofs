# Exact finite certificate

```python
"""Exact group-algebra certificate for EQ_(2^k+1) F2 degree, 1<=k<=9."""


def multiply_factor(poly, g, m, mask):
    g %= m
    rotated = ((poly << g) | (poly >> (m - g))) & mask
    return poly ^ rotated


def check(k):
    m = (1 << k) + 1
    mask = (1 << m) - 1
    B = 1
    for i in range(k):
        B = multiply_factor(B, 1 << i, m, mask)
        B = multiply_factor(B, -(1 << i), m, mask)
    assert B == (mask ^ 1), (k, "block identity")

    # sets[j] contains all group-algebra products after omitting j bits.
    sets = [set() for _ in range(k + 1)]
    sets[0] = {1}
    end = k * k + k - 1
    for n in range(1, end + 1):
        a = pow(2, n - 1, m)
        for g in (a, -a):
            following = [set() for _ in sets]
            for j, products in enumerate(sets):
                following[j].update(
                    multiply_factor(P, g, m, mask) for P in products
                )
                if j < k:
                    following[j + 1].update(products)
            sets = following
        deficit = next(
            (j for j, products in enumerate(sets)
             if any(P & 1 for P in products)), None)
        assert deficit == 1 + ((n - 1) % k), (k, n, deficit)
    print(f"k={k}, m={m}: n=1..{end} PASS; "
          f"compressed products={sum(map(len, sets))}")


for k in range(1, 10):
    check(k)
```
