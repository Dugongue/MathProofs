# Exact finite certificate

```python
"""Exact F2-degree certificates for EQ_m, m=3,5,7,9."""

CASES = ((3, 2, 1), (5, 4, 2), (7, 3, 2), (9, 6, 3))


def multiply_factor(poly, g, m):
    shifted = 0
    for u in range(m):
        if poly >> u & 1:
            shifted ^= 1 << ((u + g) % m)
    return poly ^ shifted


def deficits(m, bound, n_max):
    # polys[k] lists all group-algebra products after omitting k bits.
    polys = [set() for _ in range(bound + 1)]
    polys[0] = {1}
    out = []
    for i in range(n_max):
        a = pow(2, i, m)
        for g in (a, -a):
            following = [set() for _ in polys]
            for k, values in enumerate(polys):
                following[k].update(multiply_factor(P, g, m) for P in values)
                if k < bound:
                    following[k + 1].update(values)
            polys = following
        out.append(next((k for k, values in enumerate(polys)
                         if any(P & 1 for P in values)), None))
    return out


def expected(m, n):
    if m == 3:
        return 1
    if m == 5:
        return 1 if n % 2 else 2
    if m == 7:
        return 2 if n % 3 == 2 else 1
    return 1 + ((n - 1) % 3)


for m, period, bound in CASES:
    assert pow(2, period, m) == 1
    assert all(pow(2, t, m) != 1 for t in range(1, period))
    threshold = period * (bound + 1)
    end = threshold + period - 1
    values = deficits(m, bound, end)
    assert max(values[:period]) == bound
    assert all(values[n - 1] == expected(m, n) for n in range(1, end + 1))
    print(f"m={m}: base 1..{period}, threshold {threshold}, range 1..{end} PASS")

for m, _, bound in CASES:
    for n in range(1, 6):
        N = 2 * n
        xmask = (1 << n) - 1
        anf = bytearray(1 << N)
        for bits in range(1 << N):
            anf[bits] = ((bits & xmask) - ((bits >> n) & xmask)) % m == 0
        for i in range(N):
            step = 1 << i
            for bits in range(1 << N):
                if bits & step:
                    anf[bits] ^= anf[bits ^ step]
        actual = N - max(bits.bit_count() for bits, value in enumerate(anf) if value)
        assert actual == deficits(m, bound, n)[-1]
print("Independent truth-table Mobius checks n<=5 PASS")
```
