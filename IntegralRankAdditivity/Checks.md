# Finite checks

Run each block separately with Python 3.10 or later and assertions enabled. The [hybrid sieve](Hybrid.md) has its own integer enclosure program. These checks test finite identities and examples.

## Separation of terms

This SymPy program checks 65 lists. For each list it tests recovery of the original partial sums on a basis of the coefficient relations.

~~~python
"""Exact finite checks of the diagonal component partition. Requires SymPy."""

from collections import Counter
from itertools import combinations
from sympy import Matrix, ilcm, zeros


def components(matrix):
    echelon, pivots = matrix.rref()
    labels = list(range(matrix.cols))
    for j in range(matrix.cols):
        if j not in pivots:
            for row, pivot in enumerate(pivots):
                if echelon[row, j]:
                    old, new = labels[j], labels[pivot]
                    labels = [new if label == old else label for label in labels]
    return labels


def verify(products, blocks=4, width=2):
    n = blocks * width
    m = len(products)
    off = Matrix([list(z) for z in products]).T
    off = off[[i for i in range(n*n) if i // n // width != i % n // width], :]
    rank = off.rank()
    vectors = [v * ilcm(*(x.q for x in v)) for v in off.nullspace()]
    base = 2 + max(abs(x) for z in products for x in z) * (
        1 + max((sum(abs(x) for x in v) for v in vectors), default=0)
    )
    left = Matrix(blocks, n, lambda b, l: base**(width*(l % width))
                  if l // width == b else 0)
    right = Matrix(n, blocks, lambda h, b: base**(h % width)
                   if h // width == b else 0)
    small = [list(left*z*right) for z in products]
    small.extend([int(j == (blocks+1)*i) for j in range(blocks**2)]
                 for i in range(blocks))
    labels = components(Matrix(small).T)
    groups = set(labels[m:])
    assert len(groups) > 1 or rank >= blocks-1
    for c in vectors:
        full = sum((c[j]*z for j, z in enumerate(products)), zeros(n))
        for group in set(labels):
            partial = sum((c[j]*z for j, z in enumerate(products)
                           if labels[j] == group), zeros(n))
            keep = Matrix.diag(*[int(labels[m+i//width] == group) for i in range(n)])
            assert partial == keep*full*keep
    return rank, len(groups)


def check():
    x = [Matrix([int(i == j//2)*(1+j % 2) for j in range(8)]) for i in range(4)]
    y = [Matrix([int(i == j//2)*(2-3*(j % 2)) for j in range(8)]) for i in range(4)]
    edges = list(combinations(range(4), 2))
    counts = Counter()
    for size in range(1, len(edges)+1):
        for subset in combinations(edges, size):
            products = [(x[i]+s*x[j])*(y[i]+s*y[j]).T
                        for i, j in subset for s in (-1, 1)]
            k, groups = verify(products)
            assert k == size
            counts[groups] += 1
    assert counts == {1: 38, 2: 19, 3: 6}
    # Each factor pair reaches another block, but its sum is confined to one.
    products = [x[i]*(y[i]+s*y[(i+1) % 4]).T for i in range(4) for s in (-1, 1)]
    assert verify(products) == (4, 4)
    # Nonproportional row and column directions in the same block.
    products += [y[i]*(x[i]+s*x[(i+1) % 4]).T for i in range(4) for s in (-1, 1)]
    assert verify(products) == (8, 4)
    print("65 exact checks passed")


if __name__ == "__main__":
    check()
~~~

## Character calculations

This standard-library program checks the local ratios on primitive real nontrivial characters of conductor at most 250. It also checks the classes selected in the conditional real-zero result.

~~~python
"""Exact checks of the real character factor in SparseSign.md, Python 3.9+."""
from fractions import Fraction
from math import gcd, prod


def odd_squarefree(r):
    return [p for p in range(3, r+1, 2)
            if r % p == 0 and all(p % d for d in range(2, p))]


def characters(limit):
    # At 8 there are two choices of primitive local sign.
    choices = [(1,[1]), (4,[0,1,0,-1]),
               (8,[0,1,0,-1,0,-1,0,1]), (8,[0,1,0,1,0,-1,0,-1])]
    for t, even in choices:
        for odd in range(1,limit//t+1,2):
            ps = odd_squarefree(odd)
            if odd != prod(ps) or odd*t == 1:
                continue
            values = []
            for x in range(t*odd):
                c = even[x % t]
                for p in ps:
                    a = pow(x, (p-1)//2, p)
                    c *= -1 if a == p-1 else a
                values.append(c)
            yield values, t, ps


def check(limit=250):
    count = conductors = 0
    for chi, t, primes in characters(limit):
        conductors += 1
        r = len(chi)
        for n in range(0,2*r,2):
            terms = [chi[u]*chi[(n-u) % r] for u in range(r)]
            actual = Fraction(sum(terms), sum(map(abs, terms)))
            formula = Fraction(chi[-1])
            for p in primes:
                if n % p:
                    formula *= Fraction(-1,p-2)
            if n % t:
                formula *= -1 if n % (t//2) == 0 else 0
            assert actual == formula
            if actual == -1:
                assert n % (r//gcd(r,6)) == 0
            else:
                assert actual >= Fraction(-1,3)
            count += 1
    print("primitive real characters", conductors, "local ratio checks", count)


if __name__ == "__main__":
    check()


def selected_classes(limit=250):
    tested = 0
    for chi, t, primes in characters(limit):
        r = len(chi)
        if chi[-1] == -1:
            a = 0
        elif r % 3 == 0:
            a = r//3
        elif r % 4 == 0:
            a = r//2
        else:
            continue
        assert r % 2 or a % 2 == 0
        terms = {chi[u]*chi[(a-u) % r] for u in range(r) if chi[u]*chi[(a-u) % r]}
        assert terms == {-1}
        tested += 1
    print("selected character classes", tested)


if __name__ == "__main__":
    selected_classes()
~~~
