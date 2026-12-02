"""Replay the five-layer identities and transporter dimensions over small fields."""

from collections.abc import Iterable


def zero(rows, columns):
    return [[0] * columns for _ in range(rows)]


def identity(size):
    return [[int(i == j) for j in range(size)] for i in range(size)]


def combine(x, y, ax, ay, p):
    return [[(ax * a + ay * b) % p for a, b in zip(ra, rb)]
            for ra, rb in zip(x, y)]


def multiply(x, y, p):
    columns = tuple(zip(*y))
    return [[sum(a * b for a, b in zip(row, column)) % p for column in columns]
            for row in x]


def power(x, n, p):
    result = identity(len(x))
    for _ in range(n):
        result = multiply(result, x, p)
    return result


def rank(rows: Iterable[list[int]], p):
    reduced = []
    for row in rows:
        row = [x % p for x in row]
        for pivot, basis in reduced:
            coefficient = row[pivot]
            row = [(x - coefficient * y) % p for x, y in zip(row, basis)]
        pivot = next((i for i, x in enumerate(row) if x), None)
        if pivot is not None:
            inverse = pow(row[pivot], -1, p)
            reduced.append((pivot, [(inverse * x) % p for x in row]))
    return len(reduced)


def put_block(matrix, i, j, block):
    n = len(block)
    for offset, row in enumerate(block):
        matrix[i * n + offset][j * n:(j + 1) * n] = row


def construct(d, diag, arrow, p):
    n = len(diag)
    a = zero(d * n, d * n)
    shear = zero(d * n, d * n)
    for j in range(d - 1):
        put_block(a, j + 1, j, identity(n))
    put_block(shear, 0, d - 1, diag)
    put_block(shear, 1, d - 1, arrow)
    c = combine(multiply(shear, a, p), multiply(a, shear, p), 1, -1, p)
    return a, shear, c


def hom_dimension(source, target, p):
    inputs = len(source[0])
    outputs = len(target[0])

    def column(i, j):
        entries = []
        for x, y in zip(source, target):
            for u in range(outputs):
                for v in range(inputs):
                    val = (x[j][v] if u == i else 0) - (y[u][i] if v == j else 0)
                    entries.append(val)
        return entries

    return inputs * outputs - rank(
        (column(i, j) for i in range(outputs) for j in range(inputs)), p
    )


def main():
    checks = 0
    for p in (2, 3, 5):
        d0 = [[1, 1], [0, 1]]
        d1 = [[1, 0], [1, 1]]
        l0 = [[1, 0], [1, 1]]
        l1 = [[0, 1], [1, 1]]
        for d in (5, 6, 7):
            a, shear, c = construct(d, d0, l0, p)
            b, _, e = construct(d, d1, l1, p)
            size = len(a)
            assert multiply(c, c, p) == zero(size, size)
            assert rank(c, p) == 4
            assert hom_dimension((a, c), (b, e), p) == hom_dimension((d0, l0), (d1, l1), p)
            assert hom_dimension((a, c), (a, c), p) == hom_dimension((d0, l0), (d0, l0), p)
            for t in range(p):
                pair = combine(a, c, 1, t, p)
                lhs = combine(identity(size), shear, 1, t, p)
                rhs = combine(identity(size), shear, 1, -t, p)
                assert pair == multiply(multiply(lhs, a, p), rhs, p)
                assert [rank(power(pair, k, p), p) for k in range(d + 1)] == [
                    2 * (d - k) for k in range(d + 1)
                ]
                checks += 1
    print(f"Verified {checks} pencil slices over F2, F3 and F5, with transporter dimension checks.")


if __name__ == "__main__":
    main()
