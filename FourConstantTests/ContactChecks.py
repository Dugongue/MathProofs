"""Rational checks for the cubic and quintic contact tests."""
from fractions import Fraction as F
from math import factorial, comb


def sine_norm(a, b, m):
    assert a + abs(b) <= 1
    c = {}
    for k in range(1, 14, 2):
        for j in range(k+1):
            degree = k + (m-1)*j
            term = (-1)**(k//2)*comb(k,j)*a**(k-j)*b**j/factorial(k)
            c[degree] = c.get(degree, 0) + term
    return sum(map(abs,c.values())) + F(2,factorial(15))


if __name__ == "__main__":
    bound = F(355,226)*F(1000,1773)
    for a,b,m,target in [(F(89306,100000),F(12,1000),3,-F(59,100)),
                          (F(8833,10000),-F(45,10000),5,-F(3,5))]:
        norm = sine_norm(a,b,m)
        print(m, float(norm), float((bound-a)/b))
        assert norm < 1
        assert a+b*target > bound
    # Normalized Gaussian projection, w3/w1
    for d in range(1,100):
        # R is chi(d), E R^3 = (d+1) E R, E R^6 = d(d+2)(d+4)
        norm2 = d*(d+2)*(d+4)-2*d*(d+2)**2+d*(d+2)**2
        assert F(d*((d+1)-(d+2))**2,norm2)==F(1,2*(d+2))
