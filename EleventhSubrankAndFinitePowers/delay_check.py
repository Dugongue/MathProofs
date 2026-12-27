"""Exact checks for three-party convergence and the sharp examples. Python 3."""
from fractions import Fraction
from itertools import product
from collections import defaultdict


def tilted_pairs(rows, k):
    # Each pair has powers of two as dimensions with even exponents.
    # Certify t=1/2 by a zero derivative of the convex objective.
    weighted = [(a-b, 1 << ((a+b)//2)) for a,b in rows]
    assert all((a+b)%2 == 0 for a,b in rows)
    assert sum(d*z for d,z in weighted) == 0
    A = sum(z for _,z in weighted)
    alpha = -min(d for d,_ in weighted)
    beta = max(d for d,_ in weighted)
    sums = {0:1}
    for n in range(k):
        good = sum(weight for s,weight in sums.items() if -beta <= s <= alpha)
        assert 8*(n+1)**2*good >= A**n
        updated = defaultdict(int)
        for s,weight in sums.items():
            for d,z in weighted:
                updated[s+d] += weight*z
        sums = updated
        assert sum(sums.values()) == A**(n+1)
        Q = sum(Fraction(weight, 1 << (abs(s)//2)) for s,weight in sums.items())
        assert Q.denominator == 1 and Q >= good
        if n < 3:
            assert Q == sum(1 << min(sum(coord) for coord in zip(*word))
                            for word in product(rows, repeat=n+1))


for a in range(1,7):
    for b in range(1,7):
        g = max(a,b)
        rows = [(g+a,g-a)]*b+[(g-b,g+b)]*a+[(0,0),(2,2)]
        tilted_pairs(rows, 40)

for h in range(2,6):
    for k in range(h-1,8):
        b = k+2
        for word in product(range(h),repeat=k):
            exponent = min((1 if j==h-1 else b)*word.count(j) for j in range(h))
            assert exponent <= k-h+1
            if exponent:
                assert exponent == word.count(h-1)
print('Checked 36 tilted examples through 40 powers and the extremal word bounds.')
