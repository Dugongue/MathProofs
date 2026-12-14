"""Exact finite tests for tensor and Slater calculations."""
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial
from random import Random

# Fourier averaging. Exponents in independent angles are integers in [-2,2].
cases = 0
for d in range(2, 8):
    subsets = list(product((0, 1), repeat=d))
    for x, y in product(subsets, repeat=2):
        diff = [a-b for a, b in zip(x, y)]
        constant = all((s-diff[-1]) % 3 == 0 for s in diff[:-1])
        coeff = F(int(constant)*(1-(-1)**abs(diff[-1])), 2**d)
        assert coeff == F(int(abs(sum(diff)) == d), 2**(d-1))
        cases += 1
print("Fourier matrix entries", cases)

for indices in product(range(3), repeat=3):
    coeff = sum(s[0]*s[1]*s[2]*s[indices[0]]*s[indices[1]]*s[indices[2]]
                for s in product((-1, 1), repeat=3))
    assert coeff == (8 if len(set(indices)) == 3 else 0)
assert F(3**4, factorial(3)**2)*F(2, 3)**2 == 1
print("Cubic polarization and squared rational scale passed")

def dot(x, y):
    return sum(a*b for a, b in zip(x, y))

def det(a):
    if not a:
        return 1
    return sum((-1)**j*x*det([row[:j]+row[j+1:] for row in a[1:]])
               for j, x in enumerate(a[0]) if x)

rng = Random(162)
for _ in range(64):
    # Four orbitals occupied among eight with two core slots, m=3.
    cols = [[F(i == j) for i in range(8)] for j in range(4)]
    for _ in range(16):
        i, j = rng.sample(range(8), 2)
        for col in cols:
            col[i], col[j] = (3*col[i]-4*col[j])/5, (4*col[i]+3*col[j])/5
    assert all(dot(col, other) == int(i == j)
               for i, col in enumerate(cols) for j, other in enumerate(cols))

    def minor(indices):
        return det([[col[i] for i in indices] for col in cols])

    assert sum(minor(r)**2 for r in combinations(range(8),4)) == 1
    z = [[minor((0,1,i,j)) for j in range(5,8)] for i in range(2,5)]
    assert det(z) == 0
    p = sum(dot(row,row) for row in z)
    # Rank <= 2 gives (s1+s2)^2 = p + 2*sqrt(sum of squared 2-minors).
    w = sum((z[i][j]*z[k][l]-z[k][j]*z[i][l])**2
            for i,k in combinations(range(3),2) for j,l in combinations(range(3),2))
    assert p <= 1 and 4*w <= (1-p)**2
print("Half-filled Slater projections", 64)

vertices = range(4)
edges = list(combinations(vertices,2))
for bits in product((0,1),repeat=len(edges)):
    graph = {e for e,b in zip(edges,bits) if b}
    omega = max(k for k in range(1,5) for sub in combinations(vertices,k)
                if set(combinations(sub,2)) <= graph)
    # Denominator 12 permits uniform distributions on all cliques.
    best = max(sum(2*t[i]*t[j] for i,j in graph)
               for a,b,c in product(range(13),repeat=3)
               if a+b+c <= 12 for t in [(a,b,c,12-a-b-c)])
    assert F(best,144) == 1-F(1,omega)
print("Four-vertex graph maxima", 64)
