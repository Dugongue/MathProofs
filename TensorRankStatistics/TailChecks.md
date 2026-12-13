# Fourier identities for contraction ranks

This Python 3 check tests the restriction identity and the covariance expansion for 40 binary examples with repeated or dependent directions allowed. For each example it computes all 10 nontrivial thresholds. These dimensions are too small for the large-quotient hypothesis. The final inequalities check the numerical slack separately.

```python
"""Exact Walsh tests on restricted rank functions in characteristic two."""
from random import Random

def rank(cols):
    B = {}
    for v in cols:
        while v:
            bit = v.bit_length()
            if bit not in B:
                B[bit] = v
                break
            v ^= B[bit]
    return len(B)

def walsh(values):
    A = values[:]
    d = 1
    while d < len(A):
        for k in range(0, len(A), 2*d):
            for j in range(k, k+d):
                x, y = A[j], A[j+d]
                A[j], A[j+d] = x+y, x-y
        d *= 2
    return A

rng = Random(93)
n = 10
N = 1 << n
def dot(x, y):
    return bin(x & y).count("1") % 2

def trial():
    directions = [rng.randrange(N) for _ in range(n)]
    directions[:6] = [1 << i for i in range(6)]
    heavy = [rng.randrange(N) for _ in range(n)]
    row = [rng.randrange(N) for _ in range(n)]
    col = [rng.randrange(N) for _ in range(n)]
    def contraction(x):
        cols = [(dot(x,v) << i) ^ dot(x,row[i])
                for i,v in enumerate(directions)]
        if x >= N//2:
            cols = [v ^ w for v,w in zip(cols, heavy)]
        for i, v in enumerate(col):
            cols[0] ^= dot(v,x) << i
        return rank(cols)
    r = [contraction(x) for x in range(N)]
    w = [sum(dot(x,v) for v in directions) for x in range(N//2)]
    assert all(abs(x-y) <= 2 for x,y in zip(w,r))

    suffix = N//2
    measured = 0
    total = sum(w)
    for j in range(1, n+1):
        F = [max(0,j-x) for x in r]
        A, B = walsh(F), walsh(F[:suffix])
        assert all(2*B[i] == A[i]+A[i+suffix] for i in range(suffix))
        corr = sum((total-suffix*x)*y for x,y in zip(w,F))
        coordinates = [v % suffix for v in directions if v % suffix]
        assert 2*corr == suffix*sum(B[v] for v in coordinates)
        if corr > 0:
            assert max(A[i] for v in coordinates for i in (v,v+suffix)) > 0
            measured += 1
    return measured

print("positive tails",sum(trial() for _ in range(40)))

# The exact numerical slack in the large-quotient argument.
for q in range(2, 51):
    for a in range(50):
        b = a+1
        assert 16*b*(q-1) >= 8*b*q
        assert 8*b-2*a-3*b-1 >= b
        assert 3*b-2*a >= b
        assert 18*b-2*a >= 16*b
```
