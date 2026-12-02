"""Expand the grounded four-sign Laplacian minors over the integers.

Run with Python 3. No floating-point arithmetic or third-party packages.
The polynomial data are generated from the signs and linear forms.
"""

from itertools import combinations, permutations, product
from math import prod as integer_product


VARIABLES = 5
ZERO_POWERS = (0,) * VARIABLES
ONE = {ZERO_POWERS: 1}
SIGNS = [(1, *tail) for tail in product((1, -1), repeat=3)]


def add(*polynomials):
    result = {}
    for polynomial in polynomials:
        for powers, coefficient in polynomial.items():
            result[powers] = result.get(powers, 0) + coefficient
    return {powers: coefficient for powers, coefficient in result.items() if coefficient}


def scale(polynomial, factor):
    return {powers: factor * coefficient for powers, coefficient in polynomial.items()
            if factor * coefficient}


def multiply(left, right):
    if len(left) > len(right):
        left, right = right, left
    result = {}
    for (a, b, c, d, e), first in left.items():
        for (f, g, h, i, j), second in right.items():
            powers = (a + f, b + g, c + h, d + i, e + j)
            result[powers] = result.get(powers, 0) + first * second
    return {powers: coefficient for powers, coefficient in result.items() if coefficient}


def polynomial_product(polynomials):
    result = ONE
    for polynomial in polynomials:
        result = multiply(result, polynomial)
    return result


def linear(coefficients):
    return {tuple(int(i == j) for i in range(VARIABLES)): coefficient
            for j, coefficient in enumerate(coefficients) if coefficient}


def grounded_laplacian(amplitudes, flipped_rows):
    shift = linear((0, 0, 0, 0, 1))
    denominators = []
    for index, row in enumerate(SIGNS):
        orientation = -1 if index in flipped_rows else 1
        denominator = add(shift, *(scale(a, orientation * s) for a, s in zip(amplitudes, row)))
        if denominator.get((0, 0, 0, 0, 1)) != 1 or min(denominator.values()) < 1:
            raise ValueError(f"Invalid denominator in sign row {index}")
        denominators.append(denominator)

    complementary_products = [
        polynomial_product(denominators[:i] + denominators[i + 1:])
        for i in range(len(SIGNS))
    ]
    weights = {}
    for i, j in combinations(range(4), 2):
        signed_sum = add(*(scale(term, -row[i] * row[j])
                           for row, term in zip(SIGNS, complementary_products)))
        weights[i, j] = polynomial_product((amplitudes[i], amplitudes[j], signed_sum))

    return [[add(*(weight for edge, weight in weights.items() if i in edge))
             if i == j else scale(weights[min(i, j), max(i, j)], -1)
             for j in range(1, 4)] for i in range(1, 4)]


def determinant(matrix, degree):
    terms = []
    for permutation in permutations(range(degree)):
        parity = integer_product(-1 if permutation[i] > permutation[j] else 1
                                 for i, j in combinations(range(degree), 2))
        term = polynomial_product(matrix[i][permutation[i]] for i in range(degree))
        terms.append(scale(term, parity))
    return add(*terms)


def verify_region(name, amplitude_forms, flipped_rows, expected_sizes):
    matrix = grounded_laplacian([linear(form) for form in amplitude_forms], flipped_rows)
    sizes = []
    for order in range(1, 4):
        polynomial = determinant(matrix, order)
        if not polynomial or min(polynomial.values()) <= 0:
            raise ValueError(f"{name} has a nonpositive coefficient in minor {order}")
        if any(sum(powers) != 9 * order for powers in polynomial):
            raise ValueError(f"{name} has an unexpected degree in minor {order}")
        sizes.append(len(polynomial))
    if tuple(sizes) != expected_sizes:
        raise ValueError(f"{name} has unexpected support sizes {sizes}")
    print(f"{name}: all coefficients nonnegative, positive support {tuple(sizes)}")


def main():
    # G <= 0, variables (r, f, d, u, t), with f = -G.
    verify_region("G <= 0", [
        (2, 1, 1, 1, 0), (1, 1, 1, 1, 0),
        (1, 1, 1, 0, 0), (0, 0, 1, 0, 0),
    ], {6, 7}, (668, 6495, 21111))

    # G >= 0, variables (m, n, v, u, t), with (g, h) = (m, m + n).
    verify_region("G >= 0, g <= h", [
        (4, 1, 2, 1, 0), (2, 1, 1, 1, 0),
        (2, 1, 1, 0, 0), (2, 1, 0, 0, 0),
    ], {7}, (668, 6558, 26509))

    # G >= 0, variables (m, n, v, u, t), with (g, h) = (m + n, n).
    verify_region("G >= 0, h <= g", [
        (3, 4, 2, 1, 0), (1, 2, 1, 1, 0),
        (1, 2, 1, 0, 0), (1, 2, 0, 0, 0),
    ], {7}, (678, 6599, 26731))


if __name__ == "__main__":
    main()
