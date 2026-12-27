"""Exact integration bounds for the negative cubic multiplier."""
from math import factorial, isqrt
from fractions import Fraction as F

theta, c, C, b = F(7,20), F(11,20), F(217,100), F(7,10)
R = theta+2/(c*theta)
U = 10**10


def up(x):
    return F(-(-x*U // 1), U)


def poly(t, integrated=False):
    return sum((-t)**j / (factorial(j)*(2*j+1 if integrated else 1))
               for j in range(21))


def exp_up(t):
    return up(poly(t/4)**4)


def exp_down(t):
    return (poly(t/4) - (t/4)**21 / factorial(21))**4


def root(x):
    return F(1 + isqrt((x.numerator*U*U)//x.denominator), U)


assert 2*c*theta*root(16*exp_up(R/2)/R) < F(34,1000)
N = 64
angles = [(p,q) for p in range(-10,11) for q in range(5)
          if abs(p)==10 or q==4]
est = {pair: F(0) for pair in angles}
even = 0
for i in range(12*N):
    t, s = F(i,N), F(i+1,N)
    h = 1+c*theta*max(0,theta-2*t)
    den = C-2*h*poly(min(t,F(4)),True)
    assert den>0
    weight = up((exp_up(t)-exp_down(s))/den)
    even += up(c*weight*max(0,2*s-theta)**2/(2*s))
    cutoff = b/root(2*s)
    for p,q in angles:
        maximum = max(abs(p+q*(2*z-3)) for z in (t,s))
        peak = maximum*root(F(1,p*p+6*q*q))
        est[p,q] += up(weight*max(0,peak-cutoff)**2)
tail = exp_up(F(12))/(C-2*poly(F(4),True))
assert even + 26*c*tail < 1
assert b*b + max(est.values()) + 171*tail < F(98,100)
z = F(453,1000)
assert F(5,3)*(2*z-z*z)-F(1,6) > 1
assert F(5,3)*(2-z)-F(1,6)/z > F(2204,1000)
print("All",len(angles),"directions and",12*N,"intervals passed")
