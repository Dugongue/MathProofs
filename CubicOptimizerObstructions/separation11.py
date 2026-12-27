"""Exact rational enclosures for the endpoint separation."""
from fractions import Fraction as F

lo, hi = F("0.40824"), F("0.40825")
cl, ch = F("2.651"), F("2.652")
b = F("0.258")
assert 6*lo**2 < 1 < 6*hi**2
assert cl < 1/b - 3*hi < 1/b - 3*lo < ch
root = F("2.4495")
assert root**2 > 6
sl, sh = 1+cl*cl, 1+ch*ch
assert cl - 3*hi > 0
coef = 4*cl*lo*(cl-3*hi)/sh - 3*hi
margin = cl - root - (ch-3*lo)/sl + min(0,coef)*3/sl**2
assert margin > F("0.002")
x = 1/ch
lower = x - x**3/3 - 2*hi/sl**2
upper = 1 - 4*lower/F(355,113)
assert lower > 0 and upper < F("0.559")
# The positive Taylor tail of sinh after degree nine is < twice term 11.
from math import factorial
r = F("0.88")
assert sum(r**i/factorial(i) for i in range(1,11,2)) + 2*r**11/factorial(11) < 1
assert 2*r/F(355,113) > F("0.56")
print("Rational checks passed. Lower margin and upper endpoint", float(margin), float(upper))
