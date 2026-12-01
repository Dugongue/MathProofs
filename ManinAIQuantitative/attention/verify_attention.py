"""Exact arithmetic checks for two families of finite-field attention targets."""

from fractions import Fraction
from itertools import product
from math import prod


def matrix_from_pairing(table, q, r):
    vectors = list(product(range(q), repeat=r))
    return [
        [table[sum(a * b for a, b in zip(x, y)) % q] for y in vectors]
        for x in vectors
    ]


def rank(matrix):
    rows = [list(map(Fraction, row)) for row in matrix]
    pivot_row = 0
    for column in range(len(rows[0])):
        pivot = next(
            (i for i in range(pivot_row, len(rows)) if rows[i][column]), None
        )
        if pivot is None:
            continue
        rows[pivot_row], rows[pivot] = rows[pivot], rows[pivot_row]
        base_row = rows[pivot_row]
        for row in rows[pivot_row + 1:]:
            if row[column]:
                scale = row[column] / base_row[column]
                for j in range(column, len(row)):
                    row[j] -= scale * base_row[j]
        pivot_row += 1
    return pivot_row


def square(matrix):
    columns = list(zip(*matrix))
    return [[sum(a * b for a, b in zip(row, col)) for col in columns] for row in matrix]


def verify(q, r, generator, twice_cosine):
    size = q**r
    ray_count = (size - 1) // (q - 1)
    powers = [pow(generator, j, q) for j in range(q - 1)]
    assert len(set(powers)) == q - 1

    cosine_twice = dict(zip(powers, twice_cosine))
    cosine_twice[0] = 0
    scores = matrix_from_pairing(cosine_twice, q, r)
    assert all(sum(row) == 0 for row in scores)
    assert rank(scores) == 2 * ray_count

    # For lambda=log(4), exp(lambda * C(u)) equals 2**(2*C(u)).
    weights = {u: Fraction(2)**value for u, value in cosine_twice.items()}
    assert rank(matrix_from_pairing(weights, q, r)) == size

    # For a=1/2, four times the centered weight matrix is integer.
    centered_weights = {u: -value for u, value in cosine_twice.items()}
    centered = matrix_from_pairing(centered_weights, q, r)
    assert all(sum(row) == 0 for row in centered)
    assert centered == list(map(list, zip(*centered)))
    gram = square(centered)
    gram_squared = square(gram)
    eigenvalue = (size // q) * (q - 1)**2
    assert gram_squared == [[eigenvalue * value for value in row] for row in gram]
    assert sum(gram[i][i] for i in range(size)) == 2 * ray_count * eigenvalue
    assert rank([[4 + value for value in row] for row in centered]) == 1 + 2 * ray_count

    # The table for log(1-C/2) is even on the multiplicative group.
    # Twice its kth Fourier coefficient is the logarithm of this rational product.
    order = q - 1
    orbit_weights = [1 - Fraction(value, 4) for value in twice_cosine]
    for frequency in range(order):
        rational_product = prod(
            weight**twice_cosine[frequency * j % order]
            for j, weight in enumerate(orbit_weights)
        )
        assert rational_product != 1

    if r == 1:
        # Drop the sine moment. The remaining cosine and mean give rank two.
        two_feature_scores = [
            [-Fraction(cosine_twice[x] * cosine_twice[y], 2) for y in range(q)]
            for x in range(q)
        ]
        one_error = Fraction(max(sum(map(abs, row)) for row in centered), 4 * q)
        two_error = max(
            sum(abs(entry - estimate) for entry, estimate in zip(row, predicted))
            for row, predicted in zip(centered, two_feature_scores)
        ) / (4 * q)
        assert rank([[4 + value for value in row] for row in two_feature_scores]) == 2
        assert (one_error, two_error) == {
            5: (Fraction(1, 5), Fraction(1, 5)),
            7: (Fraction(2, 7), Fraction(3, 14)),
        }[q]

    print(
        f"q={q}, r={r}: width/cache {2 * ray_count}/{size} and "
        f"{size - 1}/{1 + 2 * ray_count}; exact rational checks passed"
    )


if __name__ == "__main__":
    for dimension in (1, 2):
        verify(5, dimension, 2, [2, 0, -2, 0])
        verify(7, dimension, 3, [2, 1, -1, -2, -1, 1])
