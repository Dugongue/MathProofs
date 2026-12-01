"""Exact controls for radical determinant signs over F3. Standard library only."""
from itertools import product
from random import Random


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


def family(d, r=2):
    n = (d+1)*r
    slices = []
    for i, j in product(range(r), repeat=2):
        block = [[0]*n for _ in range(n)]
        for t in range(d+1):
            block[t*r+i][t*r+j] = 1
        slices.append(block)
    for t in range(1, d+1):
        for j in range(r):
            for i in range(j):
                block = [[0]*n for _ in range(n)]
                block[t*r+i][j] = 1
                slices.append(block)
    return slices


def change_basis(slices, f, g, h):
    n = len(g)
    gi = inverse(g)
    vertices = [flatten(multiply(multiply(h, block), gi)) for block in slices]
    return [square(combine(c, vertices), n) for c in zip(*inverse(f))]


def ordered_endomorphisms(slices):
    n = len(slices[0])
    rows = []
    for matrix in slices:
        for i, j in product(range(n), repeat=2):
            row = [0]*(2*n*n)
            for t in range(n):
                row[t*n+j] = matrix[i][t]
                row[n*n+i*n+t] = -matrix[t][j] % 3
            rows.append(row)
    return null(rows, 2*n*n)


def coordinate_sign(radical, n):
    # First select a quotient basis from the standard coordinate vectors.
    products = [col for z in radical for col in zip(*z)]
    candidates = products + eye(n)
    _, pivots, _ = elimination(zip(*candidates), len(candidates))
    quotient = [j-len(products) for j in pivots if j >= len(products)]
    adapted = [[row[j] for row in z] for z in radical for j in quotient]
    adapted.extend(eye(n)[j] for j in quotient)
    assert len(adapted) == n and len(quotient) % 2 == 0
    # The transpose of the adapted matrix has the same determinant.
    return det(adapted)


def measured(slices, d):
    n = len(slices[0])
    algebra = ordered_endomorphisms(slices)
    assert len(algebra) == d+1
    # On these examples E = k + J with J^2 = 0. Exhaustive nilpotents
    # independently recover the radical without using the hidden transport.
    nilpotents = []
    for coeff in product(range(3), repeat=len(algebra)):
        v = combine(coeff, algebra)
        a, b = square(v[:n*n], n), square(v[n*n:], n)
        if not any(flatten(multiply(a, a))) and not any(flatten(multiply(b, b))):
            nilpotents.append(v)
    assert len(nilpotents) == 3**d
    _, chosen, _ = elimination(zip(*nilpotents), len(nilpotents))
    assert len(chosen) == d
    basis = [nilpotents[j] for j in chosen]
    return tuple(coordinate_sign([square(v[k:k+n*n], n) for v in basis], n)
                 for k in (0, n*n))


def random_matrix(n, sign, rng):
    while True:
        matrix = [[rng.randrange(3) for _ in range(n)] for _ in range(n)]
        if det(matrix) == sign:
            return matrix


def verify(d, rng):
    a = family(d)
    n, u = len(a[0]), len(a)
    a = change_basis(a, random_matrix(u, 2, rng), random_matrix(n, 1, rng),
                     random_matrix(n, 2, rng))
    base = measured(a, d)
    assert all(base)
    count = 0
    positive = 0
    for fs, gs, hs in product((1, 2), repeat=3):
        b = change_basis(a, random_matrix(u, fs, rng), random_matrix(n, gs, rng),
                         random_matrix(n, hs, rng))
        target = measured(b, d)
        offsets = tuple(x*y % 3 for x, y in zip(target, base))
        assert offsets == (gs, hs)
        positive += int(offsets == (1, 1))
        count += 1
    assert positive == 2
    print(f"radical dimension {d}, shape {(u,n,n)}: {count} sign triples verified")


if __name__ == "__main__":
    rng = Random(143)
    for d in (1, 3):
        verify(d, rng)
