"""Independent exact certificates for two more five-sign regions."""

from collections import defaultdict
from itertools import combinations, product
from math import prod

from check_five_majority import (
    PRINCIPAL_MINORS, SIGNS, add_scaled, multiply_linear,
)


def signed_forms(amplitudes):
    return [tuple(sum(s * a[j] for s, a in zip(row, amplitudes)) for j in range(6))
            for row in SIGNS]


def cofactors(forms):
    denominators = []
    for form in forms:
        if min(form) < 0:
            form = tuple(-value for value in form)
        if min(form) < 0 or form[-1] != 0:
            raise ValueError("Unresolved sign of a signed sum")
        denominators.append(form[:5] + (1,))
    complementary = []
    for omitted in range(len(SIGNS)):
        polynomial = {0: 1}
        for index, denominator in enumerate(denominators):
            if index != omitted:
                polynomial = multiply_linear(polynomial, denominator)
        complementary.append(polynomial)
    return complementary


def balanced_two_smallest():
    # Variables (u,w,v,J,K,t), with H=J+K.
    amplitudes = [
        (2, 2, 1, 3, 4, 0), (1, 2, 1, 3, 4, 0),
        (1, 2, 1, 2, 2, 0), (1, 1, 1, 2, 2, 0), (1, 1, 0, 2, 2, 0),
    ]
    complementary = cofactors(signed_forms(amplitudes))
    matrix_coefficients = {}

    def emit(polynomial, i, j, sign):
        for powers, coefficient in polynomial.items():
            matrix = matrix_coefficients.setdefault(powers, [0] * 16)
            matrix[(i - 1) * 4 + j - 1] += sign * coefficient

    for i, j in combinations(range(5), 2):
        edge = defaultdict(int)
        for row, polynomial in zip(SIGNS, complementary):
            add_scaled(edge, polynomial, -row[i] * row[j])
        for vertex, other in ((i, j), (j, i)):
            if vertex:
                diagonal = multiply_linear(edge, amplitudes[other])
                for k in range(1, 5):
                    if k != vertex:
                        diagonal = multiply_linear(diagonal, amplitudes[k])
                emit(diagonal, vertex, vertex, 1)
        if i:
            off_diagonal = edge
            for k in range(1, 5):
                off_diagonal = multiply_linear(off_diagonal, amplitudes[k])
            emit(off_diagonal, i, j, -1)
            emit(off_diagonal, j, i, -1)

    count = 0
    for powers, matrix in matrix_coefficients.items():
        if not any(matrix):
            continue
        for minor in PRINCIPAL_MINORS:
            if sum(sign * prod(matrix[i] for i in entries) for sign, entries in minor) < 0:
                raise ValueError(f"Negative principal minor at key {powers}")
        count += 1
    print(f"Two-smallest certificate: PSD for all {count} nonzero coefficients.")


def pair_merge(minimum, gaps, expected):
    amplitudes = [
        tuple(m + sum(gap[j] for gap in gaps[i:]) for j, m in enumerate(minimum))
        for i in range(5)
    ]
    plus = tuple(a + b for a, b in zip(amplitudes[0], amplitudes[1]))
    minus = gaps[0]
    forms = signed_forms(amplitudes)
    complementary = cofactors(forms)
    numerator = defaultdict(int)
    # Each representative has leading sign +, so its signed sum is
    # the argument contributed directly to either K(A) or K(B).
    for row, form, polynomial in zip(SIGNS, forms, complementary):
        factor, sign = (minus, -1) if row[1] == 1 else (plus, 1)
        term = multiply_linear(multiply_linear(polynomial, form), factor)
        add_scaled(numerator, term, sign)
    count = sum(c != 0 for c in numerator.values())
    if min(numerator.values()) < 0 or count != expected:
        raise ValueError("Failed pair-merge polynomial certificate")
    print(f"Pair merge: all {count} nonzero coefficients positive.")


def main():
    balanced_two_smallest()
    pair_merge((1, 1, 0, 0, 0, 0), [
        (3, 1, 1, 2, 0, 0), (0, 0, 0, 0, 1, 0),
        (0, 0, 1, 0, 0, 0), (0, 0, 0, 1, 0, 0),
    ], 23070)
    pair_merge((1, 0, 0, 0, 0, 0), [
        (1, 1, 2, 2, 0, 0), (0, 0, 0, 0, 1, 0),
        (0, 1, 0, 0, 0, 0), (0, 0, 1, 2, 0, 0),
    ], 23798)


if __name__ == "__main__":
    main()
