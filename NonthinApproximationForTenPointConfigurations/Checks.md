# Exact checks for configurations V and IX

Run with Python and SymPy.

```python
"""Exact algebra checks for the K3 model of configurations V and IX.

Requires Python 3 and SymPy. The nonthinness proof also uses geometric and
arithmetic arguments that are not verified by this algebra script.
"""
from itertools import product
import sympy as sy

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled.")

s, u, X = sy.symbols("s u X")
a = (8*s**3-15*s**2+8*s)/(s-1)**2
b = 16*s**2
radicand = s*u*(s*u-4*(s-1)**2*(u-1)**2)
cubic = X**3+a*X**2+b*X


def zero(expr):
    assert sy.cancel(expr) == 0, expr


zero(cubic.subs(X, -4*s*u)-16*s**2*radicand/(s-1)**2)
zero(radicand.subs(u, 1)-s**2)
zero(radicand.subs(u, 1-s)-(s*(1-s)*(2*s-1))**2)
zero(sy.discriminant(X**2+a*X+b, X)-s**3*(16*s**2-31*s+16)/(s-1)**4)
mx = -4*s
my = 4*s**2/(s-1)
slope = sy.diff(cubic, X).subs(X, mx)/(2*my)
zero(slope**2-a-2*mx)
zero(slope*mx-my)
print("Symmetric change of variables, residual discriminant and both sections verified.")


def squarefree_support(value):
    assert value
    return {p for p, e in sy.factorint(abs(value)).items() if e % 2}


t, k, w = -55, 11, 27555
assert radicand.subs({s: t, u: k}) == w*w
classes = (t, t-1, k, k-1)
for bits in product((0, 1), repeat=4):
    if any(bits):
        assert squarefree_support(sy.prod(n for n, use in zip(classes, bits) if use))
for parameter, coordinate in ((t,k), (k,t)):
    disc = parameter*(16*parameter**2-31*parameter+16)
    assert disc < 0 or squarefree_support(disc)
    assert sy.discriminant(cubic, X).subs(s, parameter) != 0
    descents = (-4*parameter, -4*parameter*(1-parameter), -4*parameter*coordinate)
    for bits in product((0, 1), repeat=3):
        if any(bits):
            assert squarefree_support(sy.prod(n for n, use in zip(descents, bits) if use))
print("At (-55, 11, 27555) both pencils have rank at least two by descent.")

```
