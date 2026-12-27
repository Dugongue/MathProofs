"""Exact checks for the equal-dimension wire families. Use assertions."""
from fractions import Fraction
from itertools import product
from math import prod

for L in range(2, 101):
    alpha = Fraction(1,L)
    beta = Fraction(1,L*(L-1))
    eta = Fraction(1,L**2)
    assert beta <= alpha and (L-1)*beta == alpha
    assert L*eta == alpha and L*beta > alpha+eta
    assert 1/(1/alpha+1/eta+1) == Fraction(1,L**2+L+1)
    assert 1/(1/alpha+1/beta+1) == Fraction(1,L**2+1)
    assert eta > 1/(1/alpha+1/beta+1)
assert 8**4*3**5 < 17**5  # 8^(4/5) < 17/3

def word_sum(groups,k):
    total = 0
    for word in product(groups,repeat=k):
        dims = [1,1,1]
        count = 1
        for i,d,m in word:
            dims[i] *= d
            count *= m
        lo,mid,hi = sorted(dims)
        assert lo*mid <= hi
        total += count*lo*mid
    return total

for L in range(2,7):
    for base in [2,3]:
        M = base**(L**2*(L-1))
        A = base**(L*(L-1))
        B = base**(L-1)
        C = base**L
        a,b,c = [(M-1)//(size-1) for size in (A,B,C)]
        s = a+b+1
        r = s+2*(M-1)
        common = [(0,A,a),(2,M,1)]
        U = common+[(1,B,b)]
        V = common+[(1,C,c),(1,1,b-c)]
        for groups in (U,V):
            assert sum(d*m for _,d,m in groups) == s+3*(M-1)
            for j in range(3):
                assert sum(m*(1 if i==j else d) for i,d,m in groups) == r
        X,Y = M-1+a,M-1+b
        for k in range(1,L+1):
            target = (1+X+Y)**k-(X+Y)**k+(a+Y)**k-Y**k+b**k
            assert word_sum(U,k) == target == word_sum(V,k)
        k = L+1
        assert word_sum(U,k)-word_sum(V,k) == k*a*c**L*(C**L-A) > 0
print("Verified equal dimensions, all early powers, exact first gap and exponent identities.")
