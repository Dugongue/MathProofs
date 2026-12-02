"""Exact integer replay of the three- and four-setting moment identities."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, prod

import numpy as np


N = 4
DIM = 16
DENOMINATOR = 4
HADAMARD = np.array(
    [[1, 1, 1, 1], [1, -1, 1, -1], [1, 1, -1, -1], [1, -1, -1, 1]]
)
I2 = np.eye(2, dtype=np.complex128)
QI = np.array([[0, 1j], [1j, 0]])
QJ = np.array([[0, -1], [1, 0]], dtype=np.complex128)
QK = np.diag([1j, -1j])


def gaussian_integer_realification(matrix):
    real = matrix.real.astype(np.int64)
    imaginary = matrix.imag.astype(np.int64)
    assert np.array_equal(real, matrix.real)
    assert np.array_equal(imaginary, matrix.imag)
    return np.block([[real, -imaginary], [imaginary, real]])


def hadamard_measurement(blocks):
    columns = [
        gaussian_integer_realification(np.concatenate([
            HADAMARD[row, col] * blocks[row] for row in range(4)
        ]))
        for col in range(4)
    ]
    return tuple(column @ column.T for column in columns)


def coordinate_measurement():
    identity = np.eye(DIM, dtype=np.int64)
    result = []
    for outcome in range(N):
        diagonal = np.zeros(DIM, dtype=np.int64)
        for offset in (0, DIM // 2):
            start = 2 * outcome + offset
            diagonal[start:start + 2] = DENOMINATOR
        result.append(diagonal[:, None] * identity)
    return tuple(result)


def scalar_polynomial(size):
    return [
        Fraction((-1) ** count * comb(size, count) * prod(range(N - count + 1, N + 1)),
                 N**count)
        for count in range(size + 1)
    ]


def benchmark(size, degree):
    coefficients = scalar_polynomial(size)
    series = []
    for index in range(degree):
        derivative = (index + 1) * coefficients[index + 1] if index < size else 0
        series.append(derivative - sum(
            coefficients[term] * series[index - term]
            for term in range(1, min(size, index) + 1)
        ))
    return -series[-1] / N


def gap(measurements, degree):
    trace_sum = sum(
        int(np.trace(np.linalg.matrix_power(sum(selection), degree)))
        for selection in product(*measurements)
    )
    return Fraction(trace_sum, DIM * N**len(measurements) * DENOMINATOR**degree) - benchmark(
        len(measurements), degree
    )


def energy(measurements, weighted=False):
    size = len(measurements)
    gram_denominator = DENOMINATOR**2
    scale = gram_denominator**size
    coefficients = [
        value * gram_denominator**index
        for index, value in enumerate(scalar_polynomial(size))
    ]
    assert all(coefficient.denominator == 1 for coefficient in coefficients)
    trace_sum = 0
    weighted_trace_sum = 0
    for selection in product(*measurements):
        gram = np.block([[left @ right for right in selection] for left in selection])
        corner_unit = np.zeros_like(gram)
        for index, projection in enumerate(selection):
            slot = slice(DIM * index, DIM * (index + 1))
            corner_unit[slot, slot] = DENOMINATOR * projection
        constant = coefficients[-1] / gram_denominator
        assert constant.denominator == 1
        value = int(constant) * corner_unit
        power = gram
        for exponent in range(1, size + 1):
            value += int(coefficients[size - exponent]) * power
            if exponent < size:
                power = power @ gram
        square = value @ value
        trace_sum += int(np.trace(square))
        if weighted:
            weighted_trace_sum += int(np.trace(gram @ square))
    normalization = DIM * N**size * scale**2
    return Fraction(trace_sum, normalization), Fraction(
        weighted_trace_sum, normalization * gram_denominator
    )


def check(measurements, label):
    alpha = Fraction(1, N)
    pairs = tuple(combinations(measurements, 2))
    triples = tuple(combinations(measurements, 3))
    pair_energy = sum(energy(pair)[0] for pair in pairs)
    pair_sixth = sum(gap(pair, 6) for pair in pairs)
    assert pair_energy == gap(measurements, 4)
    assert pair_sixth <= (16 + 2 * alpha) * pair_energy

    triple_energy = Fraction()
    weighted_triple_energy = Fraction()
    for triple in triples:
        partial_energy, weighted_partial = energy(triple, weighted=True)
        local_pair_energy = sum(energy(pair)[0] for pair in combinations(triple, 2))
        assert gap(triple, 6) == partial_energy + (15 + 36 * alpha) * local_pair_energy
        triple_energy += partial_energy
        weighted_triple_energy += weighted_partial

    full_energy, _ = energy(measurements)
    exact_eighth = (
        full_energy + 8 * weighted_triple_energy + (20 + 68 * alpha) * triple_energy
        - (28 + 124 * alpha) * pair_sixth
        + (490 + 2756 * alpha + 2158 * alpha**2 + 532 * alpha**3) * pair_energy
    )
    assert gap(measurements, 8) == exact_eighth
    print(f"{label}: fourth={pair_energy}, sixth={gap(measurements, 6)}, eighth={exact_eighth}")


def main():
    if not __debug__:
        raise RuntimeError("Run without Python optimization so assertions are active.")
    proper = (
        coordinate_measurement(),
        hadamard_measurement((I2, I2, I2, I2)),
        hadamard_measurement((I2, QI, QJ, QK)),
        hadamard_measurement((I2, QJ, QK, QI)),
    )
    check(proper, "four-setting Hadamard-Clifford design")
    first, second, third, fourth = proper
    check((
        (first[0] + first[1], 0 * first[1], first[2], first[3]),
        (second[0], second[1] + second[3], second[2], 0 * second[3]),
        third,
        fourth,
    ), "unequal outcome ranks with zero projections")
    deterministic = (DENOMINATOR * np.eye(DIM, dtype=np.int64),) + (
        np.zeros((DIM, DIM), dtype=np.int64),
    ) * 3
    check((deterministic, first, second, third), "deterministic setting with a sharp triple")


if __name__ == "__main__":
    main()
