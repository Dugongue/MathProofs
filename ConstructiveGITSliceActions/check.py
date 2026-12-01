"""Finite replays of the certificate identities used in the written proofs."""

from itertools import product
from math import prod


def multiply(left, right, prime):
    coefficients = [0] * (len(left) + len(right) - 1)
    for i, left_value in enumerate(left):
        for j, right_value in enumerate(right):
            coefficients[i + j] = (coefficients[i + j] + left_value * right_value) % prime
    return coefficients


def polynomial_of_product(row_factors, prime):
    determinant = [1]
    for factor in row_factors:
        determinant = multiply(determinant, factor, prime)
    square = multiply(determinant, determinant, prime)
    for index, coefficient in enumerate(determinant):
        square[index] = (square[index] + coefficient) % prime
    return square


def check_clearing(determinants, prime):
    group_product = prod(determinants) % prime
    factors = [[h, 0] for h in determinants]
    orbit_value = polynomial_of_product(factors, prime)[0]
    normalized_value = 2 % prime
    degree_bound = 2 * len(factors)
    det_sum = 0
    residual = 0
    prefix = 1

    for index, h in enumerate(determinants):
        other_product = prod(determinants[:index] + determinants[index + 1 :]) % prime
        row_correction = (other_product - group_product) % prime
        previous = polynomial_of_product(factors, prime)
        linear_row = list(factors)
        linear_row[index] = [h, h]
        formal_row = polynomial_of_product(linear_row, prime)
        # Compare one row at a time using F(A + uB) = A + uB + (A + uB)^2.
        # The formal multiplier calculation below avoids division even when a correction is zero.
        factors[index] = [h, h * row_correction % prime]
        current = polynomial_of_product(factors, prime)
        coefficient_base = [1]
        for row, factor in enumerate(factors):
            if row != index:
                coefficient_base = multiply(coefficient_base, factor, prime)
        coefficient_base = [(h * value) % prime for value in coefficient_base]
        coefficient_base_squared = multiply(coefficient_base, coefficient_base, prime)
        divided = [0] * degree_bound
        for power, value in enumerate(coefficient_base):
            divided[power] += value
        for power, value in enumerate(coefficient_base_squared):
            divided[power] += 2 * value
            if power + 1 < degree_bound:
                divided[power + 1] += row_correction * value
        assert current[0] == previous[0] == formal_row[0]
        for power, divided_value in enumerate(divided, start=1):
            assert (current[power] - previous[power] - row_correction * divided_value) % prime == 0
        multiple = sum(
            coefficient * pow(group_product, degree_bound - 1 - power, prime)
            for power, coefficient in enumerate(divided)
        )
        det_sum = (det_sum + (h - 1) * other_product * multiple) % prime
        residual = (residual + prefix * (h - 1) * sum(pow(h, j, prime) for j in range(degree_bound))) % prime
        prefix = prefix * pow(h, degree_bound, prime) % prime

    difference = (orbit_value - normalized_value) % prime
    assert det_sum == pow(group_product, degree_bound, prime) * difference % prime
    assert residual == (pow(group_product, degree_bound, prime) - 1) % prime
    assert (det_sum - residual * difference) % prime == difference


def check_projective_frobenius(prime):
    exponent = prime
    separable_degree = prime + 1
    degree = exponent * separable_degree
    # P = 1 - y^separable_degree and F0 = x^degree. At x = 1, the
    # normalization algebra has alpha^separable_degree = 1.
    for y in (0, 1):
        normalized_value = (1 - pow(y, separable_degree, prime)) % prime
        homogenized_value = (1 - pow(y, degree, prime)) % prime
        assert homogenized_value == pow(normalized_value, exponent, prime)


if __name__ == "__main__":
    count = 0
    for prime in (2, 3, 5, 7):
        for determinants in product(range(prime), repeat=3):
            check_clearing(determinants, prime)
            count += 1
        check_projective_frobenius(prime)
    print(f"PASS: {count} determinant tuples and 8 projective Frobenius values")
