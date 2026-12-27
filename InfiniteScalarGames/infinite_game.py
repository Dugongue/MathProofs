"""Rational verification of the sine test and triple parity."""
from fractions import Fraction as F
from math import comb, factorial

a, b = F(937, 1000), F(13, 100)
coeff = [F(0)] * 52
for n in range(1, 18, 2):
    for k in range(n + 1):
        coeff[n + 2*k] += ((-1)**(n//2) * comb(n, k)
                           * a**(n-k) * b**k / factorial(n))
bound = sum(map(abs, coeff)) + 2*(a+b)**19/factorial(19)
assert bound < F(99982, 100000)
assert 2*a / F(355, 113) > F(596, 1000) > F(1000, 1773)
for n in range(1, 1024, 2):
    assert (comb(n, 3) - (n-1)//2) % 2 == 0
print("Sine sum bound", float(bound))
print("Uniform lower test and 512 triple parities passed")
