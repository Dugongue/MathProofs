# Exact checks for configuration VIII

Run with Python and SymPy.

```python
"""Exact algebra checks for the symmetric double elliptic surface.

Requires SymPy. This checks the formulas and one explicit simultaneous
rank certificate. Topological and arithmetic theorems are used in the note.
"""
import sympy as sy
from itertools import product

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled.")

s, u, v, r, X = sy.symbols("s u v r X")
D = s*(s-1)
cubic = X*(X-D)*(X+s*D)


def identity(expr):
    assert sy.cancel(expr) == 0, expr


identity(cubic.subs(X, D*u) - D**2*(D*u*(u-1)*(s+u)))
identity(cubic.subs(X, D*(1-s)) - D**4)
identity(sy.diff(cubic, X).subs(X, 0) + s*D**2)
identity(sy.diff(cubic, X).subs(X, D) - (s+1)*D**2)
identity((X-D).subs(X, D*(1-s)) + (s-1)*s**2)
sink = X**3+4*s*(s-1)**2*X**2-16*s**3*(s-1)**2*X
identity(sink.subs(X, 4*D*u)-64*D**2*(D*u*(u-1)*(s+u)))

A, B, F = r*r-r+1, r*r-r-1, r*r+r-1
L = r**4-2*r**3-5*r**2-2*r+1
M = r**4-2*r**3+3*r**2+6*r+1
J = r**5-r**3-4*r**2-3*r+2
t = (r+1)*A**2/L
k = -4*r*(r+1)**2*A**2/(B**2*L)
w = 2*r*(r+1)**2*A**3*F*M/(B**3*L**2)
identity(t-1-r*M/L)
identity(k-1+F**2*M/(B**2*L))
identity(t+1-J/L)
identity(t+k-(r+1)*A**2/B**2)
identity(w**2-t*(t-1)*k*(k-1)*(t+k))
p = r*(r+1)*L*M*J
assert sy.gcd(p, sy.diff(p, r)) == 1


def square_class(value, variable=None):
    num, den = sy.fraction(sy.cancel(value))
    assert num != 0
    if variable is None:
        factors = sy.factorint(abs(int(num*den))).items()
    else:
        factors = sy.factor_list(num*den, variable)[1]
    return frozenset(p for p, e in factors if e % 2)


def independent(classes):
    span = {frozenset()}
    for x in classes:
        assert x not in span
        span |= {v ^ x for v in span}


independent([square_class(x, r) for x in (t, t-1, t+1, k, k-1)])
print("Verified the rational curve and the five generic square classes.")

tt, kk, ww = [x.subs(r, 5) for x in (t, k, w)]
assert ww**2 == tt*(tt-1)*kk*(kk-1)*(tt+kk)
independent([square_class(x) for x in (tt, tt-1, tt+1, kk, kk-1, kk+1)])
print("Simultaneous example (t,k,w) =", (tt, kk, ww))

for parameter, variable in ((tt, kk), (kk, tt)):
    d = parameter*(parameter-1)
    assert sy.discriminant(cubic.subs(s, parameter), X) != 0
    descents = [(-parameter, -d), (d, parameter+1),
                (d*(1-parameter), -d*parameter), (d*variable, d*(variable-1))]
    for bits in product((0,1), repeat=4):
        if any(bits):
            values = [sy.prod(pair[j] for on, pair in zip(bits,descents) if on)
                      for j in (0, 1)]
            assert any(square_class(val) for val in values)
print("All 15 nonzero combinations of the four descent pairs pass in each direction.")

```
