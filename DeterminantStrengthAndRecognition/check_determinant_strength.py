"""Exact checks of the Euler class calculation and determinant degree profiles."""

from itertools import combinations_with_replacement
from math import comb


def euler_coefficients(n, j):
    """Expand (1+(1-z)t)^n/(1+t)^(n-j) directly and truncate."""
    k = n - j
    euler = [0]*(j+1)
    for t_degree in range(j+1):
        for numerator_degree in range(t_degree+1):
            denominator_degree = t_degree - numerator_degree
            scalar = (-1)**(t_degree + denominator_degree)
            scalar *= comb(n, numerator_degree) * comb(k+denominator_degree-1,
                                                      denominator_degree)
            for z_degree in range(numerator_degree+1):
                euler[z_degree] += scalar * (-1)**z_degree * comb(numerator_degree, z_degree)
    return euler


def truncated_multiply(a, b, modulus, length):
    c = [0]*length
    for i, x in enumerate(a):
        for j, y in enumerate(b[:length-i]):
            c[i+j] = (c[i+j] + x*y) % modulus
    return c


def p_part(n, p):
    result = 1
    while n % p == 0:
        n //= p
        result *= p
    return result


if __name__ == "__main__":
    profiles = 0
    counts = []
    for r in range(1, 10):
        surviving = 0
        for choices in combinations_with_replacement(range(1, 5), r):
            factor = [1] + [0]*8
            for degree in choices:
                coefficients = [0] + [(-1)**(i+1)*comb(degree, i)
                                      for i in range(1, degree+1)]
                factor = truncated_multiply(factor, coefficients, 3, 9)
            expect_zero = r + 2*choices.count(3) >= 9
            assert (not any(factor)) == expect_zero
            surviving += expect_zero
            profiles += 1
        counts.append(surviving)

    cases = 0
    for n in range(2, 37):
        for j in range(1, n):
            assert euler_coefficients(n, j) == [0]*j + [comb(n, j)]
            cases += 1
    for n in range(2, 121):
        for p in (2, 3, 5, 7, 11, 13, 17, 19):
            if n % p == 0:
                assert next(j for j in range(1, n+1) if comb(n, j) % p) == p_part(n, p)
    print(f"{cases} Euler coefficients and {profiles} size-nine factor profiles checked.")
    print("Profiles with zero reduced Euler class, for lengths 1 to 9:", counts)
