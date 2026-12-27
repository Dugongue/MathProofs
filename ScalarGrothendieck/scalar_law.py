"""Exact arithmetic for the integral and the two scalar deficit bounds."""
from fractions import Fraction as F
from math import factorial

a, C, r = F(13, 25), F(261, 100), F(9, 20)


def upper(t, integrated=False):
    return sum((-t)**j / (factorial(j)*(2*j+1 if integrated else 1))
               for j in range(21))


def lower(t):
    return upper(t) - t**21 / factorial(21)


bound = 0
for i in range(32):
    t, s = F(i, 8), F(i+1, 8)
    den = C - 2*upper(t, True)
    assert den > 0
    bound += 2*((1+t)*upper(t) - (1+s)*lower(s))/den
bound += 10*upper(F(4))/(C-2*upper(F(4), True))
assert bound < F(164, 100) < (2+a)/(1+a)


def L(z):
    return (2*z-z*z)/a - F(1, 6)


def B(z):
    return L(z)**2 - F(11, 7)*(2*z-z*z/3)


assert (2-r)/a-1/(6*r) > C
assert 2/a-1+(F(3, 2)-1/a)/3 > C
assert B(r) > 0 and B(F(1)) > 0
assert 2*L(r)*(2-2*r)/a - F(22, 7)*(1-r/3) > 0
print("32 integration intervals, tail, and scalar deficit checks passed")
from math import isqrt


def root_upper(q):
    return F(1+isqrt((q.numerator*10**12)//q.denominator), 10**6)


def exp_up(t):
    return upper(t/4)**4


def exp_down(t):
    return lower(t/4)**4


cost = F(0)
for i in range(384):
    t, s = F(i, 32), F(i+1, 32)
    den = C-2*upper(min(t,F(4)), True)
    height = root_upper(1 + max((2*t-3)**2,(2*s-3)**2)/6)
    excess = max(0, height-F(3, 5)/root_upper(2*s))
    cost += (exp_up(t)-exp_down(s))*excess**2/den
cost += 171*exp_up(F(12))/(C-2*upper(F(4), True))
assert cost < F(16,25)
print("384 odd-part integration intervals and tail passed")
