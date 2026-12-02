"""Exact integer checks of the tracial moment identities on two test families."""
from fractions import Fraction
from itertools import combinations, permutations, product
from math import comb, factorial, prod

import numpy as np


OUTCOMES = 4
REAL_DIMENSION = 16
COMPLEX_DIMENSION = 8
I2 = np.eye(2, dtype=complex)
QUATERNION_I = np.array([[0, 1j], [1j, 0]])
QUATERNION_J = np.array([[0, -1], [1, 0]], dtype=complex)
QUATERNION_K = np.diag([1j, -1j])
HADAMARD = np.array(
    [[1, 1, 1, 1], [1, -1, 1, -1], [1, 1, -1, -1], [1, -1, -1, 1]]
)


def integer_realification(matrix):
    real = matrix.real.astype(np.int64)
    imaginary = matrix.imag.astype(np.int64)
    assert np.array_equal(real, matrix.real)
    assert np.array_equal(imaginary, matrix.imag)
    return np.block([[real, -imaginary], [imaginary, real]])


def hadamard_measurement(blocks):
    columns = [np.concatenate([HADAMARD[row, col] * blocks[row] for row in range(4)])
               for col in range(4)]
    integer_columns = [integer_realification(column) for column in columns]
    return tuple(column @ column.T for column in integer_columns)


def coordinate_measurement():
    measurement = []
    for outcome in range(OUTCOMES):
        projection = np.zeros((COMPLEX_DIMENSION, COMPLEX_DIMENSION), dtype=complex)
        projection[2 * outcome:2 * outcome + 2, 2 * outcome:2 * outcome + 2] = 4 * I2
        measurement.append(integer_realification(projection))
    return tuple(measurement)


def benchmark(weights, degree):
    """Compute -[z^(degree-1)] Q'(z)/Q(z) divided by the outcome number."""
    polynomial = [Fraction(1)]
    for subset_size in range(1, min(len(weights), OUTCOMES) + 1):
        coefficient = Fraction(
            (-1) ** subset_size * factorial(OUTCOMES),
            factorial(OUTCOMES - subset_size) * OUTCOMES**subset_size,
        )
        polynomial.append(coefficient * sum(prod(subset) for subset in combinations(weights, subset_size)))
    quotient = []
    for index in range(degree):
        derivative = polynomial[index + 1] * (index + 1) if index + 1 < len(polynomial) else 0
        quotient.append(derivative - sum(
            polynomial[term] * quotient[index - term]
            for term in range(1, min(len(polynomial), index + 1))
        ))
    return -quotient[-1] / OUTCOMES


def defect_numerator(selection, anchor):
    others = [index for index in range(len(selection)) if index != anchor]
    anchor_projection = selection[anchor]
    total = -OUTCOMES * factorial(len(selection) - 1) * anchor_projection
    for ordering in permutations(others):
        term = anchor_projection.copy()
        for index in ordering:
            term = term @ selection[index]
        total += term @ anchor_projection
    return total


def moment(measurements, weights, degree):
    integer_sum = 0
    for selection in product(*measurements):
        selected = sum(weight * projection for weight, projection in zip(weights, selection, strict=True))
        integer_sum += int(np.trace(np.linalg.matrix_power(selected, degree)))
    return Fraction(integer_sum, REAL_DIMENSION * OUTCOMES**(len(measurements) + degree))


def defect_contribution(measurements, weights, order, anchor):
    result = Fraction(0)
    for settings in combinations(range(len(measurements)), order):
        integer_sum = 0
        for selection in product(*(measurements[index] for index in settings)):
            numerator = defect_numerator(selection, anchor)
            integer_sum += int(np.trace(numerator @ numerator))
        result += (
            order * prod(weights[index] ** 2 for index in settings) *
            Fraction(integer_sum, REAL_DIMENSION * OUTCOMES**(3 * order + 2))
        )
    return result


def validate_pvm(measurements):
    for measurement in measurements:
        assert np.array_equal(sum(measurement), OUTCOMES * np.eye(REAL_DIMENSION, dtype=np.int64))
        for first, second in product(range(OUTCOMES), repeat=2):
            expected = OUTCOMES * measurement[first] if first == second else 0 * measurement[first]
            assert np.array_equal(measurement[first] @ measurement[second], expected)


def main():
    if not __debug__:
        raise RuntimeError("Run without Python optimization so assertions are active.")
    proper = (
        coordinate_measurement(),
        hadamard_measurement((I2, I2, I2, I2)),
        hadamard_measurement((I2, QUATERNION_I, QUATERNION_J, QUATERNION_K)),
        hadamard_measurement((I2, QUATERNION_J, QUATERNION_K, QUATERNION_I)),
    )
    validate_pvm(proper)
    for order in (2, 3):
        for settings in combinations(proper, order):
            for selection in product(*settings):
                for anchor in range(order):
                    assert not defect_numerator(selection, anchor).any()
    weights = (1, 2, -1, 3)
    exact_gap = moment(proper, weights, 8) - benchmark(weights, 8)
    assert exact_gap > 0
    for anchor in range(4):
        assert exact_gap == defect_contribution(proper, weights, 4, anchor)
    unit_gap = moment(proper, (1, 1, 1, 1), 8) - benchmark((1, 1, 1, 1), 8)

    first = proper[0]
    second = proper[1]
    uneven = (
        (first[0] + first[1], 0 * first[1], first[2], first[3]),
        (second[0], second[1] + second[3], second[2], 0 * second[3]),
        proper[2],
        proper[3],
    )
    validate_pvm(uneven)
    uneven_gap = moment(uneven, weights, 4) - benchmark(weights, 4)
    assert uneven_gap > 0
    for anchor in range(2):
        assert uneven_gap == defect_contribution(uneven, weights, 2, anchor)
    print(f"fourth-order defect gap, unit weights: {unit_gap}")
    print(f"fourth-order defect gap, signed weights: {exact_gap}")
    print(f"second-order defect gap, uneven outcome ranks and signed weights: {uneven_gap}")


if __name__ == "__main__":
    main()
