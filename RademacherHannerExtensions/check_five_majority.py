"""Verify coefficientwise semidefiniteness in the five-sign majority region."""

from collections import defaultdict
from itertools import combinations, permutations, product
from math import prod


KEYS = tuple(22**j for j in range(6))
SIGNS = tuple((1,) + tail for tail in product((1, -1), repeat=4))
SIZE = 4


def multiply_linear(polynomial, linear):
    out = defaultdict(int)
    for jump, coefficient in zip(KEYS, linear):
        if coefficient:
            for powers, value in polynomial.items():
                out[powers + jump] += value * coefficient
    return {powers: value for powers, value in out.items() if value}


def add_scaled(target, source, factor):
    for key, coefficient in source.items():
        target[key] += factor * coefficient


def determinant_terms(subset):
    return tuple((
        (-1)**sum(row[i] > row[j] for i, j in combinations(range(len(row)), 2)),
        tuple((i * SIZE + j) for i, j in zip(subset, row)),
    ) for row in permutations(subset))


PRINCIPAL_MINORS = tuple(
    determinant_terms(subset)
    for size in range(1, SIZE + 1)
    for subset in combinations(range(SIZE), size)
)


def verify():
    # Variables are four descending gaps, minimum slack, and t.
    minimum = (1, 2, 1, 0, 1, 0)
    amplitude = [
        tuple(base + int(i <= j < SIZE) for j, base in enumerate(minimum))
        for i in range(SIZE + 1)
    ]
    denominators = []
    for row in SIGNS:
        orientation = 1 if sum(row) > 0 else -1
        denominator = tuple(
            orientation * sum(s * a[j] for s, a in zip(row, amplitude)) + int(j == 5)
            for j in range(6)
        )
        if min(denominator) < 0 or denominator[-1] != 1:
            raise ValueError("Invalid signed-sum orientation")
        denominators.append(denominator)

    complementary = []
    for omitted in range(len(SIGNS)):
        polynomial = {0: 1}
        for index, denominator in enumerate(denominators):
            if index != omitted:
                polynomial = multiply_linear(polynomial, denominator)
        complementary.append(polynomial)

    indices = range(1, SIZE + 1)
    normalized = {(i, j): defaultdict(int) for i in indices for j in indices}
    for i, j in combinations(range(SIZE + 1), 2):
        edge = defaultdict(int)
        for row, polynomial in zip(SIGNS, complementary):
            add_scaled(edge, polynomial, -row[i] * row[j])
        # The coefficient of b_j^2 is a_i times the product of the
        # grounded amplitudes with a_j omitted. The cross coefficient
        # in the symmetric matrix uses the entire grounded product.
        for vertex, other in ((i, j), (j, i)):
            if vertex in indices:
                diagonal = multiply_linear(edge, amplitude[other])
                for k in indices:
                    if k != vertex:
                        diagonal = multiply_linear(diagonal, amplitude[k])
                add_scaled(normalized[vertex, vertex], diagonal, 1)
        if i:
            off_diagonal = edge
            for k in indices:
                off_diagonal = multiply_linear(off_diagonal, amplitude[k])
            add_scaled(normalized[i, j], off_diagonal, -1)
            add_scaled(normalized[j, i], off_diagonal, -1)

    shift = tuple(v + int(j == 5) for j, v in enumerate(minimum))
    direction = {
        i: [(i, shift)] + ([(4, tuple(x - y for x, y in zip(amplitude[i], amplitude[0])))]
                           if i < 4 else [])
        for i in indices
    }
    coefficients = {}
    for (i, j), entry in normalized.items():
        for u, left in direction[i]:
            for v, right in direction[j]:
                transformed = multiply_linear(multiply_linear(entry, left), right)
                for powers, value in transformed.items():
                    matrix = coefficients.setdefault(powers, [0] * (SIZE**2))
                    matrix[(u - 1) * SIZE + v - 1] += value

    checked = 0
    for powers, matrix in coefficients.items():
        if not any(matrix):
            continue
        checked += 1
        if any(matrix[i * SIZE + j] != matrix[j * SIZE + i]
               for i, j in combinations(range(SIZE), 2)):
            raise ValueError(f"Found asymmetric coefficient at key {powers}")
        for minor in PRINCIPAL_MINORS:
            if sum(sign * prod(matrix[i] for i in entries) for sign, entries in minor) < 0:
                raise ValueError(f"Found negative principal minor at key {powers}")
    if checked != 64543:
        raise ValueError(f"Wrong support size {checked}")
    print(f"All 15 principal minors nonnegative for each of {checked} coefficient matrices.")


if __name__ == "__main__":
    verify()
