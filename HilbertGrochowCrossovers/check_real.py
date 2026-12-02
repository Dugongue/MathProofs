"""Exact finite controls for the real paired-slot construction."""

from fractions import Fraction


def unit_vector(size, index):
    return [Fraction(int(i == index)) for i in range(size)]


def vector_add(left, right):
    return [a + b for a, b in zip(left, right)]


def dot(left, right):
    return sum(a * b for a, b in zip(left, right))


def apply(matrix, vector):
    return [dot(row, vector) for row in matrix]


def power_apply(matrix, exponent, vector):
    for _ in range(exponent):
        vector = apply(matrix, vector)
    return vector


def columns_to_matrix(columns):
    return [list(row) for row in zip(*columns)]


def inverse(matrix):
    size = len(matrix)
    identity = [unit_vector(size, i) for i in range(size)]
    rows = [row + e for row, e in zip(matrix, identity)]
    for j in range(size):
        pivot = next(i for i in range(j, size) if rows[i][j])
        rows[j], rows[pivot] = rows[pivot], rows[j]
        rows[j] = [x / rows[j][j] for x in rows[j]]
        for i, row in enumerate(rows):
            if i != j and row[j]:
                rows[i] = [x - row[j] * y for x, y in zip(row, rows[j])]
    return [row[size:] for row in rows]


def check_step(d, groups, rho):
    slots = sum(len(group) for group in groups)
    size = slots * d
    x = [[Fraction(0) for _ in range(size)] for _ in range(size)]
    y = [[Fraction(0) for _ in range(size)] for _ in range(size)]
    for slot in range(slots):
        for i in range(d):
            if i + 1 < d:
                x[slot * d + i + 1][slot * d + i] = Fraction(1, 3)
            if slot + 1 < slots:
                y[(slot + 1) * d + i][slot * d + i] = rho
    slot = 0
    for group in groups:
        if len(group) == 1:
            for i in range(d - 1):
                y[slot * d + i + 1][slot * d + i] = group[0] / 3
        else:
            trace, norm_sq = group
            for i in range(d - 1):
                y[(slot + 1) * d + i + 1][(slot + 1) * d + i] = trace / 3
            for i in range(d - 2):
                y[slot * d + i + 2][(slot + 1) * d + i] = -norm_sq / (9 * rho)
        slot += len(group)

    standard = [unit_vector(size, i) for i in range(size)]
    assert all(not any(power_apply(y, slots, e)) for e in standard)
    cyclic_columns = []
    for j in range(slots):
        previous = power_apply(y, j, standard[0])
        for i in range(d):
            cyclic_columns.append(power_apply(x, i, previous))
    basis = columns_to_matrix(cyclic_columns)
    coordinates = inverse(basis)
    epsilon = Fraction(1, 7)
    shift_columns = []
    for i, e in enumerate(standard):
        wrap = [Fraction(0) for _ in range(size)]
        for j in range(slots - 1):
            wrap[(j + 1) * d] = epsilon * coordinates[j * d + d - 1][i]
        shift_columns.append(vector_add(apply(x, e), apply(basis, wrap)))
    shift = columns_to_matrix(shift_columns)
    for e in standard:
        assert power_apply(shift, d, e) == [epsilon * entry for entry in apply(y, e)]
        assert not any(power_apply(shift, size, e))
    assert any(power_apply(shift, size - 1, standard[0]))
    for e in standard:
        assert not any(power_apply(shift, d * d, e)[:d])
    for e in standard[-d:]:
        assert not any(power_apply(shift, d * d, e))
    return size


if __name__ == "__main__":
    lower = (Fraction(-1),)
    upper = (Fraction(1),)
    zero = (Fraction(0),)
    rho = Fraction(1, 2)
    # Four copies of the pair i/2, -i/2 cancel the endpoints' second moment.
    pair = (Fraction(0), Fraction(1, 4))
    cases = [
        (1, [lower, zero, upper]),
        (2, [lower, zero, zero, zero, upper]),
        (3, [lower, pair, pair, pair, pair, upper]),
    ]
    dimensions = [check_step(d, groups, rho) for d, groups in cases]
    print(f"Exact rational checks passed at total dimensions {dimensions}.")
