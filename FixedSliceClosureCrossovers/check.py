"""Exact finite controls for the template reindexing and determinant frame."""

from fractions import Fraction
from itertools import combinations, product
from math import gcd
from random import Random


def determinant(matrix):
    rows = [[Fraction(entry) for entry in row] for row in matrix]
    result = Fraction(1)
    for i in range(len(rows)):
        pivot = next((j for j in range(i, len(rows)) if rows[j][i]), None)
        if pivot is None:
            return 0
        if i != pivot:
            rows[i], rows[pivot] = rows[pivot], rows[i]
            result *= -1
        value = rows[i][i]
        result *= value
        for row in rows[i + 1:]:
            factor = row[i] / value
            for column in range(i + 1, len(rows)):
                row[column] -= factor * rows[i][column]
    return result


def sign(permutation):
    inversions = sum(a > b for a, b in combinations(permutation, 2))
    return (-1) ** inversions


def test_templates():
    rng = Random(719)
    count = 0
    for (a, b), d in product(((2, 3), (2, 4), (4, 6), (3, 3)), (1, 2)):
        u_count, v_count = b // gcd(a, b), a // gcd(a, b)
        old_rows = list(product(range(d), range(a), range(u_count)))
        old_cols = list(product(range(d), range(b), range(v_count)))
        new_rows = sorted(old_rows, key=lambda x: (x[0], x[2], x[1]))
        new_cols = sorted(old_cols, key=lambda x: (x[0], x[2], x[1]))
        parity = sign([old_rows.index(x) for x in new_rows]) * sign(
            [old_cols.index(x) for x in new_cols]
        )
        for _ in range(3):
            slices = [[[rng.randrange(-3, 4) for _ in range(b)] for _ in range(a)]
                      for _ in range(3)]
            coeffs = {(i, u, v, s, t): rng.randrange(-3, 4)
                      for i, u, v, s, t in product(range(3), range(u_count),
                                                  range(v_count), range(d), range(d))}

            def entry(row, col):
                s, x, u = row
                t, y, v = col
                return sum(coeffs[i, u, v, s, t] * slices[i][x][y] for i in range(3))

            original = [[entry(row, col) for col in old_cols] for row in old_rows]
            reindexed = [[entry(row, col) for col in new_cols] for row in new_rows]
            assert determinant(original) == parity * determinant(reindexed)
            count += 1
    return count


def test_frames():
    forms = [[1, x, x*x] for x in range(4)]
    assert all(determinant(triple) for triple in combinations(forms, 3))
    for data_size in range(1, 101):
        common = 2 * (11 * data_size + 12) + 1
        sizes = [common + i * (data_size + 1) for i in range(1, 5)]
        adjustment = next(r for r in range(3) if (data_size + sum(sizes) + r) % 3)
        sizes[-1] += adjustment
        assert all(b > a + data_size for a, b in zip(sizes, sizes[1:]))
    return 100


if __name__ == "__main__":
    print(f"PASS: {test_templates()} exact determinant controls and {test_frames()} frame sizes.")
