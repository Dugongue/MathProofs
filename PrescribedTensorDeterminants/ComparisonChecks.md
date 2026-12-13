# Finite checks for determinant comparisons

Run each block separately using Python 3.9 or later with assertions enabled. These tests cover finite examples and arithmetic inequalities. They do not establish parameter bounds or correctness of the reductions.

## Hidden determinant classes

```python
"""Independent finite checks for the hidden determinant membership lemma."""
from itertools import product, combinations
from math import lcm
from random import Random

def membership(generators, candidate, n, relation):
    exponent = lcm(*range(1, n+1))
    if not relation([(candidate, exponent)]):
        return False
    left = exponent
    ell = 2
    while left > 1:
        power = 1
        while left % ell == 0:
            left //= ell
            power *= ell
        if power > 1:
            assert power <= n
            multiplier = exponent // power

            def test(inputs):
                for powers in product(range(power), repeat=len(inputs)):
                    if relation([(candidate, multiplier)] + [
                            (x, (-a*multiplier) % exponent)
                            for x, a in zip(inputs, powers)]):
                        return True
                return False

            if not any(test(sub) for sub in combinations(
                    generators, min(len(generators), 3))):
                return False
        ell += 1
    return True

def run():
    rng = Random(1981)
    for i in range(200):
        n = rng.randrange(1, 9)
        exponent = lcm(*range(1, n+1))
        m = rng.randrange(2, 12)
        elements = list(product(range(m), repeat=3))

        def combine(a, b, t=1):
            return tuple((x+t*y) % m for x, y in zip(a, b))

        def span(columns):
            output = {(0, 0, 0)}
            for z in columns:
                if z not in output:
                    output = {combine(y, z, t) for y in output for t in range(m)}
            return output

        kernel = [rng.choice(elements) for _ in range(rng.randrange(3))]
        image = span(kernel)
        allowed = [x for x in elements if combine((0, 0, 0), x, exponent) in image]
        generators = [rng.choice(allowed) for _ in range(rng.randrange(6))]
        target = rng.choice(elements)

        def relation(terms):
            total = (0, 0, 0)
            for x, a in terms:
                total = combine(total, x, a)
            return total in image

        assert membership(generators, target, n, relation) == (
            target in span(kernel + generators))
    print("200 hidden-quotient membership comparisons passed.")

if __name__ == "__main__":
    run()
```

## Derivations and pair adjoints

```python
"""Check projected derivation and pair-adjoint dimensions."""
from itertools import combinations
from random import Random

def rank(rows, q):
    pivots = {}
    for v in rows:
        while v:
            j = min(v)
            if j not in pivots:
                scale = pow(v[j], -1, q)
                pivots[j] = {i: a*scale % q for i, a in v.items()}
                break
            coeff = v[j]
            for i, a in pivots[j].items():
                v[i] = (v.get(i, 0) - coeff*a) % q
                if not v[i]:
                    del v[i]
    return len(pivots)

def nullity(n, weights, modes, q):
    rows = {}
    for t, c in weights.items():
        for i in modes:
            for v in range(n):
                k = t[:i]+(v,)+t[i+1:]
                rows.setdefault(k, {})[(i, t[i], v)] = c
    return len(modes)*n*n-rank(rows.values(), q)

rng = Random(170)
for n in [5, 7, 9, 11, 13, 15]:
    for q in [2, 3, 5, 7, 11]:
        coeffs = {tuple((i+j*r) % n for j in range(3)): rng.randrange(1, q)
                  for i in range(n) for r in [0, 1]}
        assert nullity(n, coeffs, range(3), q) == n+1
        for pair in combinations(range(3), 2):
            assert nullity(n, coeffs, pair, q) == 1
print("30 derivation systems and 90 pair-adjoint systems passed.")
```

## Dense costs and Frobenius permutations

```python
"""Test index minimization, chain charges and Frobenius signs."""
from itertools import permutations, combinations_with_replacement
from math import comb

cases=0
for n in range(4,81):
    h=n//2
    C=[comb(n,j) for j in range(h+1)]
    best=min(C[a]*C[b]*C[c] for a,b,c in
             combinations_with_replacement(range(1,h+1),3)
             if a+b+c>=n)
    assert best==n*C[h]*C[n-1-h]
for n in range(10,600):
    h=n//2
    C=[comb(n,j) for j in range(h+1)]
    charge=0
    for t in range(2,h+1):
        charge+=n*C[t-1]*C[t]
        assert C[2]*C[max(t-2,2)]*C[t]>=charge
        cases+=1
print(cases,"chain charge comparisons passed")
for n in range(4,10):
    size=n if n%2 else n-1
    f=tuple(range(1,size))+(0,)+tuple(range(size,n))
    hits=0
    for p in permutations(range(n)):
        if all(f[p[j]]==p[f[j]] for j in range(n)):
            hits+=1
            assert sum(x>y for j,x in enumerate(p) for y in p[j+1:])%2==0
    assert hits==size
print("Frobenius permutation checks passed")
```
