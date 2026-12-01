"""Linear algebra over the field of three elements."""

def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def multiply(a, b):
    columns = list(zip(*b))
    return [[sum(x*y for x, y in zip(row, col)) % 3 for col in columns] for row in a]


def elimination(matrix, width):
    rows = [list(row) for row in matrix]
    pivots = []
    determinant = 1
    for j in range(width):
        i = len(pivots)
        k = next((k for k in range(i, len(rows)) if rows[k][j]), None)
        if k is None:
            continue
        if i != k:
            rows[k], rows[i] = rows[i], rows[k]
            determinant = -determinant
        pivot = rows[i][j]
        determinant = determinant * pivot % 3
        rows[i] = [x*pivot % 3 for x in rows[i]]
        for k, row in enumerate(rows):
            factor = row[j]
            if k != i and factor:
                rows[k] = [(x-factor*y) % 3 for x, y in zip(row, rows[i])]
        pivots.append(j)
    return rows, pivots, determinant % 3


def det(matrix):
    _, pivots, value = elimination(matrix, len(matrix))
    return value if len(pivots) == len(matrix) else 0


def inverse(matrix):
    n = len(matrix)
    rows, pivots, _ = elimination([row+unit for row, unit in zip(matrix, eye(n))], n)
    assert len(pivots) == n
    return [row[n:] for row in rows]


def combine(coefficients, vectors):
    return [sum(x*y for x, y in zip(coefficients, column)) % 3 for column in zip(*vectors)]


def null(matrix, n):
    rows, pivots, _ = elimination(matrix, n)
    basis = []
    for j in range(n):
        if j in pivots:
            continue
        v = [0]*n
        v[j] = 1
        for i, p in enumerate(pivots):
            v[p] = -rows[i][j] % 3
        basis.append(v)
    return basis


def flatten(matrix):
    return [x for row in matrix for x in row]


def square(v, n):
    return [v[i:i+n] for i in range(0, len(v), n)]


