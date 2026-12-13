# Finite checks for quotient searches

These Python 3 checks test the minimal-rank flat bound for a binary code with a single parity check on four coordinates. They also test the linear action on the sum of a marked row and column over the fields of orders two and three, including composition with zero scalar. The tests cover those identities and leave the general claims to the proofs.

```python
"""Exhaustive tests of the two marked positions and minimal-rank flats."""
from itertools import product

def mm(A, B, q):
    return tuple(tuple(sum(x*y for x, y in zip(r, c)) % q
                       for c in zip(*B)) for r in A)

def transpose(A):
    return tuple(zip(*A))

def rho(g, h, T, q):
    a, b = T[0]
    c, zero = T[1]
    assert zero == 0 and g[0][0] == h[0][0]
    return (((g[0][0]*a+g[0][1]*c+h[0][1]*b) % q, h[1][1]*b % q),
            (g[1][1]*c % q, 0))

def marked(q):
    pairs = [(((s, a), (0, b)), ((s, c), (0, d)))
             for s, a, b, c, d in product(range(q), repeat=5)]
    count = 0
    for a, b, c in product(range(q), repeat=3):
        T = ((a, b), (c, 0))
        for g, h in pairs:
            image = rho(g, h, T, q)
            if g[0][0] == 1:
                assert image == mm(mm(g, T, q), transpose(h), q)
            for u, v in pairs:
                assert rho(u, v, image, q) == rho(mm(u, g, q), mm(v, h, q), T, q)
                count += 1
    return count

def rank(cols):
    basis = {}
    for x in cols:
        while x:
            j = x.bit_length()
            if j not in basis:
                basis[j] = x
                break
            x ^= basis[j]
    return len(basis)

def check_flats():
    count = 0
    for u in product(range(1, 8), repeat=4):
        supports = [[x for i, x in enumerate(u) if w & (1 << i)]
                    for w in range(16)]
        ranks = list(map(rank, supports))
        for row in range(1, 16):
            tau = min(ranks[w] for w in range(1, 16)
                      if bin(w & row).count("1") % 2 == 0)
            if tau < 2:
                continue
            for S in supports:
                if rank(S) != tau:
                    continue
                assert sum(rank(S+[x]) == tau for x in u) <= 3
                count += 1
    return count

print("flat checks", check_flats())
print("composition checks", marked(2)+marked(3))
```
