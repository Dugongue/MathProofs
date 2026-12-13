# Checks for determinant correction and hyperdeterminant degrees

Run the two code blocks separately with Python 3.9 or later and assertions enabled. These checks cover finite instances.

## Determinant correction

The first test examines determinant fibers and the scalar plus W construction over seven prime fields and the side formula for rank triples through 24.

```python
from itertools import product
from math import prod
from collections import Counter

def check(q):
    # Count fibers of determinant splitting on GL(2).
    fibers = Counter()
    for a, b, c, d in product(range(q), repeat=4):
        delta = (a*d-b*c) % q
        if delta:
            r = pow(delta, -1, q)
            h = (a*r % q, b*r % q, c, d)
            assert (h[0]*d-h[1]*c) % q == 1
            assert (h[0]*delta % q, h[1]*delta % q, c, d) == (a, b, c, d)
            fibers[h] += 1
    assert len(fibers) == q*(q*q-1)
    assert set(fibers.values()) == {q-1}

    # All prescribed determinant triples for scalar plus W.
    for delta in product(range(1, q), repeat=3):
        r = prod(delta) % q
        t = pow(r, -1, q)
        diag = ((t, 1), (1, r), (1, r))
        for i, j, k in [(0, 0, 1), (0, 1, 0), (1, 0, 0)]:
            assert diag[0][i]*diag[1][j]*diag[2][k] % q == 1
        scalars = [d*pow(prod(row), -1, q) % q for d, row in zip(delta, diag)]
        assert prod(scalars) % q == 1
    points = [(1, a) for a in range(q)] + [(0, 1)]
    assert sum(x*y % q == 0 for x, y in points) == 2
    assert sum(x*x % q == 0 for x, y in points) == 1

for prime in [2, 3, 5, 7, 11, 13, 17]:
    check(prime)
for ranks in product(range(25), repeat=3):
    a = min(ranks)
    b = [r-a for r in ranks]
    assert all(r + 2*sum(b) - b[i] + 3 == a + 2*sum(b) + 3
               for i, r in enumerate(ranks))
print("Determinant splitting, correction blocks, singular points and dimensions pass.")
```

## Degree formula

The second test compares the binomial identity and divisibility with the coefficients obtained by multiplying formal series. It covers 110,592 ordered triples of positive side lengths through 48.

```python
"""Check the degree identity by independently expanding the rational series."""
from itertools import product
from math import comb, gcd, lcm

def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def formula(a, b, c):
    return (a + 1) * sum(
        choose(b + 1, a + 1 - i) * comb(a, i) * choose(2*a-2*i, a+b-c)
        for i in range(a + 1)
    )

def test(limit):
    once = {}
    twice = {}
    for a, b, c in product(range(limit), repeat=3):
        def mul(f):
            return (f.get((a-1, b-1, c), 0) + f.get((a-1, b, c-1), 0)
                    + f.get((a, b-1, c-1), 0) + 2*f.get((a-1, b-1, c-1), 0))
        once[a, b, c] = int(a+b+c == 0) + mul(once)
        d = twice[a, b, c] = once[a, b, c] + mul(twice)
        dims = a+1, b+1, c+1
        assert formula(a, b, c) == d, dims
        assert d % (gcd(*dims) * lcm(*dims)) == 0, dims
    print("Passed", len(twice), "ordered formats")

if __name__ == "__main__":
    test(48)
```
