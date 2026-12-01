"""Exact small prime-field checks of the matched covector determinant formulas."""

from itertools import product
from math import prod
from random import Random


def transpose(matrix):
    return list(map(list, zip(*matrix)))


def multiply(left, right, q):
    return [
        [sum(x * y for x, y in zip(row, col)) % q for col in zip(*right)]
        for row in left
    ]


def eliminate(matrix, q):
    n = len(matrix)
    rows = [
        row[:] + [int(i == j) for j in range(n)]
        for i, row in enumerate(matrix)
    ]
    det = 1
    for i in range(n):
        pivot = next((j for j in range(i, n) if rows[j][i] % q), None)
        if pivot is None:
            return 0, None
        if pivot != i:
            rows[i], rows[pivot] = rows[pivot], rows[i]
            det = -det
        pivot_value = rows[i][i] % q
        det = det * pivot_value % q
        inverse = pow(pivot_value, -1, q)
        rows[i] = [(x * inverse) % q for x in rows[i]]
        for j in range(n):
            if j != i:
                coefficient = rows[j][i]
                rows[j] = [
                    (x - coefficient * y) % q for x, y in zip(rows[j], rows[i])
                ]
    return det, [row[n:] for row in rows]


def pfaffian(matrix, q):
    if not matrix:
        return 1
    total = 0
    for j in range(1, len(matrix)):
        if matrix[0][j]:
            keep = [k for k in range(1, len(matrix)) if k != j]
            minor = [[matrix[k][l] for l in keep] for k in keep]
            total += (-1) ** (j + 1) * matrix[0][j] * pfaffian(minor, q)
    return total % q


def contracted_data(tensor, covectors, q):
    n = len(covectors[0])
    matrices = []
    for mode in range(3):
        others = [j for j in range(3) if j != mode]
        matrix = [[0] * n for _ in range(n)]
        for index, value in tensor.items():
            i, j = (index[other] for other in others)
            matrix[i][j] = (matrix[i][j] + covectors[mode][index[mode]] * value) % q
        matrices.append(matrix)
    m1, m2, m3 = matrices
    z = sum(
        m3[i][j] * covectors[0][i] * covectors[1][j]
        for i, j in product(range(n), repeat=2)
    ) % q
    factors = [eliminate(matrix, q) for matrix in matrices]
    if not z or any(det == 0 for det, _ in factors):
        return None
    determinants = [det for det, _ in factors]
    if q == 2:
        return determinants, 1
    h = multiply(m3, transpose(factors[0][1]), q)
    form = multiply(h, transpose(m2), q)
    v = multiply(m3, [[entry] for entry in covectors[1]], q)
    border = v
    if n % 2 == 0:
        m3_inverse = factors[2][1]
        trace_vector = [[sum(
            m3_inverse[j][i] * tensor[i, j, k]
            for i, j in product(range(n), repeat=2)
        ) % q] for k in range(n)]
        u = multiply(h, trace_vector, q)
        border = [v_row + u_row for v_row, u_row in zip(v, u)]
    skew = [[(form[i][j] - form[j][i]) % q for j in range(n)] for i in range(n)]
    bordered = [row + extra for row, extra in zip(skew, border)]
    width = len(border[0])
    bordered += [[-x % q for x in row] + [0] * width for row in transpose(border)]
    pf = pfaffian(bordered, q)
    return (determinants, pf) if pf else None


def move(tensor, matrices, q):
    n = len(matrices[0])
    for mode, matrix in enumerate(matrices):
        out = dict.fromkeys(tensor, 0)
        for index in tensor:
            for source_entry in range(n):
                source = list(index)
                source[mode] = source_entry
                out[index] += matrix[index[mode]][source_entry] * tensor[tuple(source)]
            out[index] %= q
        tensor = out
    return tensor


def verify():
    rng = Random(239)
    tested = 0
    for q, n in product((2, 3, 5, 7), (2, 3, 4, 5, 6)):
        count = 0
        marks = [[1] + [0] * (n - 1) for _ in range(3)]
        for _ in range(240):
            tensor = {index: rng.randrange(q) for index in product(range(n), repeat=3)}
            source = contracted_data(tensor, marks, q)
            if source is None:
                continue
            matrices, determinants, target_marks = [], [], []
            for _ in range(3):
                while True:
                    matrix = [[rng.randrange(q) for _ in range(n)] for _ in range(n)]
                    det, inverse = eliminate(matrix, q)
                    if det:
                        matrices.append(matrix)
                        determinants.append(det)
                        target_marks.append(inverse[0])
                        break
            target = contracted_data(move(tensor, matrices, q), target_marks, q)
            assert target is not None
            ratios = [x * pow(y, -1, q) % q for x, y in zip(target[0], source[0])]
            assert ratios == [
                prod(d for j, d in enumerate(determinants) if j != i) % q
                for i in range(3)
            ]
            assert target[1] * pow(source[1], -1, q) % q == determinants[0]
            count += 1
        assert count > 0, (q, n)
        tested += count
    print(f"PASS: {tested} exact determinant recovery checks over four prime fields.")


if __name__ == "__main__":
    verify()
