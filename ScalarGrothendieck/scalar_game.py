"""Exact arithmetic for the scalar game inequalities. Python 3.10+."""
from fractions import Fraction as F
from math import factorial

def multiply(p, q):
    out = [F(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i+j] += x*y
    return out

def check_sine(a, b, j):
    p = [F(0), a] + [F(0)]*(j-2) + [b]
    assert sum(map(abs, p)) < 1
    power = [F(1)]
    sine = [F(0)]*(13*j+1)
    for k in range(1,14):
        power = multiply(power, p)
        if k%2 == 1:
            for i, v in enumerate(power):
                sine[i] += (-1)**(k//2)*v/factorial(k)
    bound = sum(map(abs, sine)) + F(2, factorial(15))
    assert bound < 1
    print("Sine coefficient sum upper estimate", float(bound))

if __name__ == "__main__":
    a, b = F("0.89306"), F("0.012")
    c, d = F("0.8833"), F("-0.0045")
    check_sine(a,b,3)
    check_sine(c,d,5)
    half_pi_upper = F(355,226)
    assert min(a/(half_pi_upper+b), (c-d)/half_pi_upper) > F("0.56422")
    assert F("0.56422") > F(1000,1773) + F(1,5000)
    print("Both folded lower estimates and the numerical gap passed")
