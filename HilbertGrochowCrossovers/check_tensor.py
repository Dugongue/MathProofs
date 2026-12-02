"""Exact controls for the coefficient convolution in multivariate Reach."""

from collections import defaultdict
from itertools import product
from random import Random


def polynomial_product(left, right, prime):
    coefficients = defaultdict(int)
    for alpha, left_coefficient in left.items():
        for beta, right_coefficient in right.items():
            exponent = tuple(a + b for a, b in zip(alpha, beta))
            coefficients[exponent] += left_coefficient * right_coefficient
    return {exponent: value % prime for exponent, value in coefficients.items() if value % prime}


def shifted_pairing(source, functional, shift, prime):
    return sum(
        value * functional.get(tuple(a + g for a, g in zip(alpha, shift)), 0)
        for alpha, value in source.items()
    ) % prime


def sparse_polynomial(random, prime, variables, degree_bound, term_count):
    return {
        tuple(random.randrange(degree_bound) for _ in range(variables)): random.randrange(1, prime)
        for _ in range(term_count)
    }


def run_checks():
    random = Random(20261202)
    trials = 0
    for prime, variables, height in product((2, 3, 13), range(1, 5), range(1, 5)):
        length = 2 * variables * (height - 1) + 3
        for _ in range(40):
            source = sparse_polynomial(random, prime, variables, length, 10)
            reverse = sparse_polynomial(random, prime, variables, length, 10)
            source.update(sparse_polynomial(random, prime, variables, height, 5))
            reverse.update(sparse_polynomial(random, prime, variables, height, 5))
            functional = {
                tuple(length - 1 - power for power in exponent): value
                for exponent, value in reverse.items()
            }
            coefficient_product = polynomial_product(source, reverse, prime)
            exponent = min(coefficient_product, key=sum)
            assert sum(exponent) <= 2 * variables * (height - 1)
            shift = tuple(length - 1 - power for power in exponent)
            assert all(power >= 2 for power in shift)
            assert shifted_pairing(source, functional, shift, prime) == coefficient_product[exponent]
            for _ in range(10):
                shift = tuple(random.randrange(2, length) for _ in range(variables))
                exponent = tuple(length - 1 - power for power in shift)
                assert shifted_pairing(source, functional, shift, prime) == coefficient_product.get(exponent, 0)
            trials += 1
    return trials


if __name__ == "__main__":
    print(f"{run_checks()} exact trials passed")
