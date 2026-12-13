# Exact checks for the transverse pencil

Run with Python and SymPy.

```python
"""Arithmetic checks for the transverse rank and an explicit realization.

Requires Python 3 and SymPy. General specialization, geometry and nonthinness
are addressed by the written arguments.
"""
from itertools import combinations, product
from math import isqrt
import sympy as s

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled.")

k, u, v, X = s.symbols("k u v X")
a = (-k**2+5*k-2)/(k*(k-1))
f = X**3-a*X**2+(a**2-1)*X/4+1/k**2
h = k**3-4*k**2+8*k-4
e = 1/(k-1)
p, q = (a+1)/2, (a-1)/2
b = (k**2+k-1)/(k**2*(k-1))
d = s.diff(f, X)


def zero(expr):
    assert s.cancel(expr) == 0, expr


def square(value):
    num, den = s.fraction(s.cancel(value))
    z = int(num)*int(den)
    return z >= 0 and isqrt(z)**2 == z


def independent(*classes):
    for bits in product((0,1), repeat=len(classes)):
        if any(bits):
            assert not square(s.prod(c for bit, c in zip(bits, classes) if bit))


xmap = (v+u**2+a)/2
ymap = xmap*u+1/k
zero(ymap**2-f.subs(X, xmap)+xmap*(v**2-u**4-2*a*u**2-8*u/k-1)/4)
zero(f.subs(X,e))
for root in (p, q, 0):
    zero(f.subs(X,root)-1/k**2)
zero(p-e-1/k)
zero(q-e-(1-k)/k)
zero(d.subs(X,e)+1/(k**2*(k-1)))
zero(e-d.subs(X,e)/e-b)
zero(s.discriminant(s.cancel(f/(X-e)),X)-h/(k*(k-1)**2))
zero(s.discriminant(f,X)-h/(k**5*(k-1)**4))
zero(16*(a*a-3*(a*a-1)/4)-4*(a*a+3))
assert s.discriminant(h,k) != 0
f1 = k**2*(k-1)**2*X**2+(-6*k**2+10*k-4)*X-k**2+5*k-3
f2 = k**2*(k-1)**2*X**2+(-4*k**3+6*k**2-2*k)*X+3*k**2-3*k+1
zero(k**4*(k-1)**4*(d**2+4*f*(a-2*X-b))-f1*f2)
zero(s.discriminant(f1,X)-4*(k-1)**3*h)
zero(s.discriminant(f2,X)-4*k**3*(k-1)**3)
print("Transverse Weierstrass form, discriminants and halving factors verified.")

rat = s.Rational
t, K, w = rat(11,12), rat(23,29), rat(713,20184)
x, c = -K*t, rat(171,406)
A, B = t*(t+2*x+1), -(t+x)*(t*x+2*t+2*x+2)
assert 2*A*c+B == t*w
P = {1:s.Matrix([1,0,0]), 2:s.Matrix([0,1,0]), 4:s.Matrix([0,0,1]),
     7:s.Matrix([1,1,1]), 5:s.Matrix([t,0,1]), 0:s.Matrix([x+1,1,c])}
for i,j,l,m,n in ((6,1,7,2,4),(3,4,0,1,2),(9,6,5,7,0),(8,5,7,3,9)):
    P[i] = P[j].cross(P[l]).cross(P[m].cross(P[n]))
assert all(any(P[i].cross(P[j])) for i,j in combinations(range(10),2))
triples = {frozenset((i,j,l)) for i,j,l in combinations(range(10),3)
           if P[i].dot(P[j].cross(P[l])) == 0}
assert triples == {frozenset(map(int, word)) for word in
                   "123 145 167 389 280 790 578 659 430 246".split()}
print("Verified all 45 distinctness checks and all 120 triples.")

independent(1+t, 1-t**2, (1-1/K)*(1-t**2))
assert not square(t**3*(t**3-8*t**2+24*t-16))
point = {k:K,u:t-1,v:w/(K*(K-1))}
X0, Y0 = xmap.subs(point), ymap.subs(point)
assert X0 == -rat(1537,368)
assert Y0**2 == f.subs({X:X0,k:K})
independent(1-K, K, X0-e.subs(k,K))
for value in (h/(k*(k-1)**2),s.discriminant(f1,X),s.discriminant(f2,X)):
    assert not square(value.subs(k,K))
print("Descent yields rank at least two at t = 11/12 and at least three at k = 23/29.")

```
