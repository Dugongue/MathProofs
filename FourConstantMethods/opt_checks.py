"""Rational checks for the cubic moment envelope. Python 3.9+."""
from fractions import Fraction as Q
from math import factorial


def low(t):
    return sum(t**k/factorial(k) for k in range(17))


def high(t):
    assert 0 < t < 18
    return low(t) + t**17/factorial(17)/(1-t/18)


a, b = Q(262, 1000), Q(263, 1000)
t = Q(113, 100)
slope = 3-2*t
intercept = 2*(t-1)+4/low(t)
assert 1-a*slope**2 > 0 and 1-a-a*intercept**2/(1-a*slope**2) > 0
assert high(Q(1123, 1000)) < Q(40, 13)
x = Q(35, 100)
assert 1+x*x < b*(1+(x+2*(1-x)*Q(1123, 1000))**2)
assert high(Q(9, 10)) < Q(5, 2) and low(Q(3, 2)) > 4
assert high(Q(881, 1000)) < 1+Q(1414, 1000)
assert (Q(881, 1000)-1+a)/(3*Q(22, 7)*a) > Q(57, 1000)


def endpoints(i, k):
    t = Q(k, 10)
    for x in (Q(i, 10), Q(i+1, 10)):
        yield x, max(0, x+2*(t-1)*(1-x)+4/low(t))


ks = [2,3,3,4,5,6,6,7,9,10,11,13,15,17,21,26,37]
boxes = {i: list(endpoints(i, k)) for i, k in enumerate(ks, -7)}
gaps = [
    1+x*y-b*(1+u*v)
    for i in boxes for j in boxes
    if i not in (2,3,4) or j not in (2,3,4)
    for x, u in boxes[i] for y, v in boxes[j]
]
assert len(gaps) == 1120 and min(gaps) > Q(5, 1000)
print(len(gaps), "corner checks and scalar inequalities passed")
