"""Exact arithmetic checks for the two-prime cube example. Run with Python 3."""
from fractions import Fraction
from itertools import product
from math import isqrt


def require(condition):
    if not condition:
        raise ValueError("The arithmetic certificate failed")


def is_prime(n):
    return n >= 2 and all(n % i for i in range(2, isqrt(n) + 1))


d = 1513
require(17 * 89 == d and d % 4 == 1)
require(all(map(is_prime, (11, 19, 17, 89))))
require((293 + 70) % 121 == (293 + 68) % 361 == 0)


def basis(p, r):
    require((r * r + d) % (p * p) == 0)
    return ((p, 0), (Fraction(-r, p), Fraction(1, p)))


def cube(x, y, z):
    return tuple(
        (a*c - d*b*e)*g + (a*e + b*c)*f
        for (a, b), (c, e), (f, g) in product(x, y, z)
    )


def discriminant(t):
    a, b, c, e, f, g, h, i = t
    return (a*i + e*f - b*h - c*g)**2 - 4*(a*e - b*c)*(f*i - g*h)


source = cube(*([basis(1, 0)] * 3))
target = cube(basis(11, 70), basis(19, 68), basis(209, 293))
require(source == (0, 1, 1, 0, 1, 0, 0, -1513))
require(target == (0, 1, 121, -1, 361, -3, -138, 1))
require(discriminant(source) == discriminant(target) == -6052)
for p, x, y in ((11, 32, 3), (19, 183, 8)):
    require(x*x + d*y*y == p**4 and y % p != 0)
for n in (11, 19, 209):
    for y in range(1, isqrt(n*n // d) + 1):
        a = n*n - d*y*y
        require(isqrt(a)**2 != a)
print("Verified both cubes, the common discriminant, and the ideal norm certificates.")
