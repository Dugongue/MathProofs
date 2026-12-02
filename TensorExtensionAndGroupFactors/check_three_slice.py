"""Exact controls for coefficient kernel charts and three-slice Chow periods."""

from itertools import combinations, permutations, product
from random import Random


def parity(order):
    return (-1) ** sum(order[i] > order[j] for i, j in combinations(range(len(order)), 2))


def add(left, right, p, scale=1):
    result = left.copy()
    for exponent, value in right.items():
        result[exponent] = (result.get(exponent, 0) + scale * value) % p
    return {i: a for i, a in result.items() if a}


def mul(left, right, p):
    result = {}
    for i, a in left.items():
        for j, b in right.items():
            result[i+j] = (result.get(i+j, 0) + a*b) % p
    return {i: a for i, a in result.items() if a}


def poly_determinant(matrix, p):
    result = {}
    for order in permutations(range(len(matrix))):
        term = {0: 1}
        for i, j in enumerate(order):
            term = mul(term, matrix[i][j], p)
        result = add(result, term, p, parity(order))
    return result


def rank(matrix, p):
    rows = [row[:] for row in matrix]
    pivot_row = 0
    for j in range(len(rows[0])):
        pivot = next((i for i in range(pivot_row, len(rows)) if rows[i][j] % p), None)
        if pivot is None:
            continue
        rows[pivot_row], rows[pivot] = rows[pivot], rows[pivot_row]
        inv = pow(rows[pivot_row][j] % p, -1, p)
        for i in range(pivot_row + 1, len(rows)):
            scale = rows[i][j] * inv
            rows[i] = [(a - scale * b) % p for a, b in zip(rows[i], rows[pivot_row])]
        pivot_row += 1
    return pivot_row


def polynomial_matrix_product(left, right, p):
    result = [[{} for _ in right[0]] for _ in left]
    for i, row in enumerate(left):
        for j in range(len(right[0])):
            for k, entry in enumerate(row):
                result[i][j] = add(result[i][j], mul(entry, right[k][j], p), p)
    return result


def chart_control(matrix, p):
    side = len(matrix[0])
    weight = side * (side + 1) // 2 + 1
    gram = [[{} for _ in range(side)] for _ in range(side)]
    for i, j in product(range(side), repeat=2):
        gram[i][j] = {weight*(k+1)+i+1: row[i]*row[j] % p
                      for k, row in enumerate(matrix) if row[i]*row[j] % p}
    coeffs = [{0: 1}]
    for degree in range(1, side + 1):
        coefficient = {}
        for indices in combinations(range(side), degree):
            minor = [[gram[i][j] for j in indices] for i in indices]
            coefficient = add(coefficient, poly_determinant(minor, p), p)
        coeffs.append(coefficient)
    r = rank(matrix, p)
    assert all(bool(coefficient) == (i <= r) for i, coefficient in enumerate(coeffs))
    identity = [[{0: 1} if i == j else {} for j in range(side)] for i in range(side)]
    kernel = [[{} for _ in range(side)] for _ in range(side)]
    power = identity
    for i in range(r + 1):
        for j, k in product(range(side), repeat=2):
            kernel[j][k] = add(kernel[j][k], mul(coeffs[r-i], power[j][k], p), p, (-1)**i)
        power = polynomial_matrix_product(power, gram, p)
    numeric = [[{0: value} if value else {} for value in row] for row in matrix]
    assert not any(entry for row in polynomial_matrix_product(numeric, kernel, p) for entry in row)
    for exponent in coeffs[r]:
        assert rank([[entry.get(exponent, 0) for entry in row] for row in kernel], p) == side-r


def ffmul(left, right):
    """Multiply in F_2[z]/(z^6+z+1)."""
    result = 0
    while right:
        if right & 1:
            result ^= left
        right >>= 1
        left <<= 1
        if left & 64:
            left ^= 67
    return result


def ffpower(value, exponent):
    result = 1
    while exponent:
        if exponent & 1:
            result = ffmul(result, value)
        value = ffmul(value, value)
        exponent >>= 1
    return result


def inverse(matrix):
    rows = [row[:] + [int(i == j) for j in range(3)] for i, row in enumerate(matrix)]
    for j in range(3):
        pivot = next(i for i in range(j, 3) if rows[i][j])
        rows[pivot], rows[j] = rows[j], rows[pivot]
        scalar = ffpower(rows[j][j], 62)
        rows[j] = [ffmul(scalar, a) for a in rows[j]]
        for i in range(3):
            if i != j:
                scalar = rows[i][j]
                rows[i] = [a ^ ffmul(scalar, b) for a, b in zip(rows[i], rows[j])]
    assert [row[:3] for row in rows] == [[int(i == j) for j in range(3)] for i in range(3)]
    return [row[3:] for row in rows]


def chow_factor(inverse_forms, order):
    """Return the 4-hyperplane determinant on one projective linear component."""
    basis = [{0: 1}]
    for i in range(3):
        basis.append({1 + 3*j + order[i]: inverse_forms[j][i]
                      for j in range(3) if inverse_forms[j][i]})
    polynomial = {}
    for columns in permutations(range(4)):
        for choice in product(*(basis[j].items() for j in columns)):
            indices, coefficients = zip(*choice)
            value = 1
            for a in coefficients:
                value = ffmul(a, value)
            polynomial[indices] = polynomial.get(indices, 0) ^ value
    polynomial = {key: value for key, value in polynomial.items() if value}
    scalar = ffpower(polynomial[min(polynomial)], 62)
    return tuple(sorted((key, ffmul(value, scalar)) for key, value in polynomial.items()))


def check_chow_cycles(form_matrix, expected):
    basis = inverse(form_matrix)
    charts = {chow_factor(basis, order) for order in permutations(range(3))}
    assert len(charts) == 6
    available = charts.copy()
    cycles = []
    while available:
        initial = min(available)
        current = initial
        length = 0
        while current in available:
            available.remove(current)
            current = tuple((key, ffpower(value, 2)) for key, value in current)
            length += 1
        assert current == initial
        cycles.append(length)
    assert sorted(cycles) == [expected] * (6 // expected)
    assert {4*length for length in cycles} == {4*expected}
    for degree in range(1, 20):
        accepted = any(degree % length == 0 for length in cycles)
        assert accepted == (degree % expected == 0)


if __name__ == "__main__":
    matrices = 0
    for entries in product(range(2), repeat=6):
        chart_control([list(entries[:3]), list(entries[3:])], 2)
        matrices += 1
    generator = Random(751429)
    for p in (2, 3, 5):
        for _ in range(20):
            chart_control([[generator.randrange(p) for _ in range(4)] for _ in range(3)], p)
            matrices += 1
    assert all(ffpower(a, 63) == 1 for a in range(1, 64))
    square_roots = [a for a in range(64) if ffpower(a, 2) ^ a ^ 1 == 0]
    cube_roots = [a for a in range(64) if ffpower(a, 3) ^ a ^ 1 == 0]
    assert len(square_roots) == 2 and len(cube_roots) == 3
    check_chow_cycles([[1, 0, 0], [0, 1, 0], [0, 0, 1]], 1)
    check_chow_cycles([[1, 0, 0]] + [[0, 1, a] for a in square_roots], 2)
    check_chow_cycles([[1, a, ffpower(a, 2)] for a in cube_roots], 3)
    print(f"{matrices} exact kernel-chart controls in characteristics 2, 3, and 5")
    print("Chow-factor Frobenius periods 1, 2, and 3 in three diagonal slice examples")
