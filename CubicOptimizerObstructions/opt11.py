"""Numerical illustration of the diagonal root, independent of the proof."""
from math import erf, exp, pi, sqrt


def moments(b, count):
    width = 10/count
    factor = sqrt(2/pi)
    m = d = y = 0.0
    for i in range(count):
        x = (i+0.5)*width
        weight = factor*width*exp(-x*x/2)
        h = (3*x-x**3)/sqrt(6)
        t = x/b-h
        u = erf(t/sqrt(2))
        m += weight*x*u
        d += weight*h*u
        y += weight*factor*exp(-t*t/2)
    return m, d, y


def diagonal(count):
    lo, hi = 0.0, 1/sqrt(6)
    for _ in range(46):
        b = (lo+hi)/2
        m, d, y = moments(b, count)
        if d > y:
            lo = b
        else:
            hi = b
    return b, m*m, b*m/y


coarse = diagonal(4096)
fine = diagonal(8192)
print("Numerical b, m squared, a", fine)
print("Largest mesh difference", max(abs(x-y) for x,y in zip(coarse,fine)))
