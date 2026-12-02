"""Exact checks of the bimap commutant and its transport over finite fields."""

from random import Random


def matmul(a, b, p):
    return [[sum(x*y for x, y in zip(row, col)) % p for col in zip(*b)] for row in a]


def transpose(matrix):
    return list(map(list, zip(*matrix)))


def difference(a, b, p):
    return [(x-y) % p for ar, br in zip(a, b) for x, y in zip(ar, br)]


def identity(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def rref(rows, n, p):
    pivots = []
    for j in range(n):
        k = len(pivots)
        pivot = next((i for i in range(k, len(rows)) if rows[i][j] % p), None)
        if pivot is None:
            continue
        rows[k], rows[pivot] = rows[pivot], rows[k]
        scale = pow(rows[k][j] % p, -1, p)
        rows[k] = [x*scale % p for x in rows[k]]
        for i, row in enumerate(rows):
            if i != k and row[j]:
                rows[i] = [(x - row[j]*y) % p for x, y in zip(row, rows[k])]
        pivots.append(j)
    return pivots


def inverse(a, p):
    n = len(a)
    rows = [row[:] + unit for row, unit in zip(a, identity(n))]
    if len(rref(rows, n, p)) != n:
        return None
    return [row[n:] for row in rows]


def kernel_matrices(columns, n, p):
    rows = transpose(columns)
    pivots = rref(rows, n*n, p)
    result = []
    for free in set(range(n*n)) - set(pivots):
        vector = [0]*(n*n)
        vector[free] = 1
        for i, pivot in enumerate(pivots):
            vector[pivot] = -rows[i][free] % p
        result.append([vector[n*i:n*(i+1)] for i in range(n)])
    return result


def matrix_units(n):
    for i in range(n):
        for j in range(n):
            result = [[0]*n for _ in range(n)]
            result[i][j] = 1
            yield result


def self_adjoint(forms, p):
    n = len(forms[0])
    columns = [
        [value for form in forms for value in difference(
            matmul(transpose(unit), form, p), matmul(form, unit, p), p)]
        for unit in matrix_units(n)
    ]
    return kernel_matrices(columns, n, p)


def commutant(operators, p):
    n = len(operators[0])
    columns = [
        [value for op in operators for value in difference(matmul(unit, op, p), matmul(op, unit, p), p)]
        for unit in matrix_units(n)
    ]
    return kernel_matrices(columns, n, p)


def sample_invertible(n, p, rng):
    while True:
        a = [[rng.randrange(p) for _ in range(n)] for _ in range(n)]
        ai = inverse(a, p)
        if ai is not None:
            assert matmul(a, ai, p) == identity(n)
            return a, ai


def check(p, dimensions, alternating, seed):
    rng = Random(seed)
    n = sum(dimensions)
    s = len(dimensions)
    w = s - 1
    labels = identity(w) + [[1]*w]
    projections = []
    forms = [[[0]*n for _ in range(n)] for _ in range(w)]
    offset = 0
    for index, (d, label) in enumerate(zip(dimensions, labels)):
        form = identity(d)
        if index == alternating:
            assert d == 2
            form = [[0, 1], [1, 0]]
        p_i = [[0]*n for _ in range(n)]
        for i in range(d):
            p_i[offset+i][offset+i] = 1
            for j in range(d):
                for out in range(w):
                    forms[out][offset+i][offset+j] = form[i][j]*label[out]
        projections.append(p_i)
        offset += d

    source_sa = self_adjoint(forms, p)
    assert len(commutant(source_sa, p)) == s
    x, xi = sample_invertible(n, p, rng)
    z, _ = sample_invertible(w, p, rng)
    new_forms = []
    for weights in z:
        form = [[sum(c*f[i][j] for c, f in zip(weights, forms)) % p
                 for j in range(n)] for i in range(n)]
        new_forms.append(matmul(matmul(transpose(xi), form, p), xi, p))
    target_sa = self_adjoint(new_forms, p)
    assert len(target_sa) == len(source_sa)
    assert len(commutant(target_sa, p)) == s
    images = [matmul(matmul(x, pr, p), xi, p) for pr in projections]
    for i, image in enumerate(images):
        assert matmul(image, image, p) == image
        for op in target_sa:
            assert matmul(op, image, p) == matmul(image, op, p)
        for j, other in enumerate(images):
            if i != j:
                assert not any(map(any, matmul(image, other, p)))
        for form in new_forms:
            assert matmul(transpose(image), form, p) == matmul(form, image, p)


if __name__ == "__main__":
    cases = [(p, dims, 1 if dims[1] == 2 else None, 83*p+i)
             for p in (2, 3, 5, 7)
             for dims in ((1, 2, 1), (2, 2, 1), (1, 1, 1, 2))
             for i in range(5)]
    for parameters in cases:
        check(*parameters)
    base = [[1, 0, 0], [0, 0, 1], [0, 1, 0]]
    transform = transpose([[1, 1, 0], [1, 0, 1], [1, 1, 1]])
    assert matmul(matmul(transpose(transform), base, 2), transform, 2) == identity(3)
    print(f"{len(cases)} exact commutant, idempotent and conjugation tests in four characteristics.")
    print("Characteristic-two diagonal-plus-hyperbolic identity passed.")
