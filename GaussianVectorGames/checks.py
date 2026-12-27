"""Exact arithmetic tests for the Gaussian game papers."""
from fractions import Fraction as F
from math import factorial, comb
from functools import lru_cache


def rising(a, n):
    value = F(1)
    for i in range(n):
        value *= a+i
    return value


def laguerre(a, n):
    return [(-1)**j*rising(a,n)/(rising(a,j)*factorial(j)*factorial(n-j))
            for j in range(n+1)]


def moment(a, p, q):
    return sum(x*y*rising(a,i+j) for i,x in enumerate(p)
               for j,y in enumerate(q))


def norm(a,n):
    return rising(a,n)/factorial(n)


for d in range(3,16):
    for ell in range(4):
        a = F(d,2)+ell
        for n in range(6):
            p = laguerre(a,n)
            for k in range(6):
                q = laguerre(a,k)
                assert moment(a,p,q) == (n==k)*norm(a,n)
                assert moment(a-1,p,q) == norm(a,min(n,k))
            assert moment(a-F(1,2),p,[1]) == norm(F(1,2),n)
            if d >= 9:
                for b in range(6):
                    base = b+ell
                    if base%2 == 0 or base+2*n < 3:
                        continue
                    row = (d+1)*(n+1-int(base==1)+(n+1)/(a-2))/(2*(a-1))
                    assert row <= base+2*n
r = F(68,100)
assert r**6+4*r**4 < 1


def transform(poly, side):
    # Expand 8(1+h)^4 times the polynomial after the specified substitution.
    out = [F(0)]*5
    for j,c in enumerate(poly):
        for i in range(j+1):
            for k in range(5-j):
                out[i+k] += F(8*c,2**j)*comb(j,i)*side**(j-i)*(1+side)**i*comb(4-j,k)
    return out


for poly, left, right in [
    ([10,-36,30,20,-18],[80,176,108,28,7],[7,28,108,144,48]),
    ([20,-36,0,40,-18],[160,496,528,248,47],[47,128,168,144,48])
]:
    assert transform(poly,0) == left and transform(poly,1) == right
print("Radial identities, row inequalities, rank-three endpoint and cubic tables passed.")
