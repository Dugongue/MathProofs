"""Exact consistency checks for Integral zeros of random plane curves.
Run with Python 3.10+ and assertions enabled. No external packages.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd
from random import Random

if not __debug__:
    raise RuntimeError("Enable assertions for these checks.")

def det(matrix):
    """Fraction-free elimination with exact pivoting."""
    m = [list(row) for row in matrix]
    n = len(m)
    sign, prev = 1, 1
    for k in range(n-1):
        if not m[k][k]:
            j = next((j for j in range(k+1,n) if m[j][k]), None)
            if j is None:
                return 0
            m[k], m[j] = m[j], m[k]
            sign = -sign
        p = m[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v = m[i][j]*p - m[i][k]*m[k][j]
                assert v % prev == 0
                m[i][j] = v//prev
        prev = p
    return sign*m[-1][-1]

# Check the complementary minors in the cubic argument on xy = 2520.
# Here t is an actual cubic with irreducible top part x^3 + 2 y^3.
n = 2520
points = [(i,n//i) for i in range(1,n+1) if n%i == 0]
rows = []
for x,y in points[:20]:
    t = x**3+2*y**3+x+y
    rows.append([a*t**j for j in range(4) for a in (y*y,y,1,x,x*x,x*y)])
minors = {}
for omissions in product((2,5),repeat=4):
    omit = {6*j+k for j,k in enumerate(omissions)}
    mat = [[v for i,v in enumerate(row) if i not in omit] for row in rows]
    minors[omissions] = abs(det(mat))
base = minors[5,5,5,5]
assert base > 0
for omissions,v in minors.items():
    assert v == base*n**omissions.count(2)
print("Cubic block rank and all 16 nonzero complementary minor ratios passed.")

# Check the affine determinant invariant with doubled symmetric matrices.
rng = Random(139)
for _ in range(400):
    a,b,c,d,e,f,gamma = [rng.randint(-20,20) for i in range(7)]
    D = a*e-b*d
    if not D:
        continue
    # (aX+bY+c)(dX+eY+f)-gamma
    u,v,w = 2*a*d, a*e+b*d, 2*b*e
    s,t,r = a*f+c*d, b*f+c*e, 2*(c*f-gamma)
    minor = det([[u,v],[v,w]])
    full = det([[u,v,s],[v,w,t],[s,t,r]])
    assert minor == -D*D and full == 2*gamma*D*D
    assert F(-D**2*full**2,4*minor**3)==gamma**2
print("Area invariant and determinant signs passed.")

# Test the shifted residue class and integer divisor by constructing
# zeros, including cases in which q and the line intercept are not coprime.
tested = 0
for q in range(2,91):
    for p in range(-9,10):
        if gcd(p,q) != 1:
            continue
        x,y = rng.randrange(101,2000),rng.randrange(-500,500)
        h = -(x**3+2*y**3+3*x*y+4*y)
        a = q*y-p*x
        for j in range(15):
            k = p*j+a
            M = q**3*(j**3+h)+2*k**3+(3*j+4)*k*q**2
            g = gcd(k,q)
            assert g == gcd(x-j,q)
            z = (x-j)//g
            assert M%(x-j)==0 and M%z==0
            assert gcd(z,q//g)==1 and (p*z+k//g)%(q//g)==0
            tested += 1
assert F(51,200)>F(1,4) and F(51,200)*F(19,5)<F(49,50)
print("Shifted divisor and congruence tests passed:", tested)

powers = (2,1,0,-1,-2,-1)
exponents = [1]+[F(v,2)+F(1,20) for v in powers[1:]]
assert sum(exponents)==-F(1,4) and max(exponents)==1
for d in range(3,101):
    N=(d+1)*(d+2)//2
    m=4 if d==3 else 1
    cols=[2,1,0,-1,-2,-2]*m
    if d==3:
        cols[-1]=-1
    s=sum(sorted(cols,reverse=True)[:5*m])
    assert s==int(d==3) and F(d,m)*(s+F(3*m,100*d))<1
    assert N-(9 if d==3 else 4*d-2)>=1
    assert (N-3*d+1)*F(N-1,N)>1
    if d>=5:
        for k in range(2,d+1):
            assert N-1-k*(k-1)//2-(4*d+4-3*k)>=1
print("Subspace exponents, determinant savings and degree checks passed.")
