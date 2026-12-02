"""Exact finite-field replays of the sparse power and trace identities."""

from random import Random


def identity(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def multiply(a, b, p):
    return [[sum(x*y for x, y in zip(row, column)) % p
             for column in zip(*b)] for row in a]


def add(a, b, p, sign=1):
    return [[(aij + sign*bij) % p for aij, bij in zip(ar, br)]
            for ar, br in zip(a, b)]


def subtract(a, b, p):
    return add(a, b, p, -1)


def power(a, exponent, p):
    result = identity(len(a))
    while exponent:
        if exponent % 2:
            result = multiply(result, a, p)
        a = multiply(a, a, p)
        exponent //= 2
    return result


def trace(a):
    return sum(row[i] for i, row in enumerate(a))


def inverse(a, p):
    n = len(a)
    array = [row[:] + unit for row, unit in zip(a, identity(n))]
    for j in range(n):
        pivot = next((i for i in range(j, n) if array[i][j] % p), None)
        if pivot is None:
            return None
        array[j], array[pivot] = array[pivot], array[j]
        recip = pow(array[j][j], -1, p)
        array[j] = [(value*recip) % p for value in array[j]]
        for i in range(n):
            if i != j:
                scale = array[i][j]
                array[i] = [(x - scale*y) % p for x, y in zip(array[i], array[j])]
    return [row[n:] for row in array]


def check(p, n, seed):
    rng = Random(seed)
    unit = identity(n)

    def random_matrix():
        return [[rng.randrange(p) for _ in unit] for _ in unit]

    def random_invertible():
        while True:
            matrix = random_matrix()
            inv = inverse(matrix, p)
            if inv is not None:
                return matrix, inv

    a, b, x, y = (random_matrix() for _ in range(4))
    u, v = rng.randrange(15), rng.randrange(15)
    au, av, bu, bv = [power(m, j, p) for m, j in ((a, u), (a, v), (b, u), (b, v))]
    hu = subtract(multiply(x, au, p), multiply(bu, x, p), p)
    hv = subtract(multiply(x, av, p), multiply(bv, x, p), p)
    huv = subtract(multiply(x, power(a, u+v, p), p), multiply(power(b, u+v, p), x, p), p)
    assert huv == add(multiply(hu, av, p), multiply(bu, hv, p), p)

    def rank_projector(rank):
        left, left_inv = random_invertible()
        right, right_inv = random_invertible()
        diag = [[int(i == j and i < rank) for j in range(n)] for i in range(n)]
        matrix = multiply(multiply(left, diag, p), right, p)
        dagger = multiply(multiply(right_inv, diag, p), left_inv, p)
        return matrix, dagger, multiply(matrix, dagger, p)

    k = rng.randrange(n)
    d, d_dagger, pa = rank_projector(rng.randrange(k+1, n+1))
    e, _, pb = rank_projector(k)
    h = subtract(multiply(x, d, p), multiply(e, x, p), p)
    g = subtract(multiply(d, y, p), multiply(y, e, p), p)
    yx, xy = multiply(y, x, p), multiply(x, y, p)
    first = multiply(multiply(y, h, p), y, p)
    second = multiply(multiply(subtract(unit, yx, p), d, p), y, p)
    third = multiply(multiply(y, e, p), subtract(xy, unit, p), p)
    assert g == add(add(first, second, p), third, p)

    lhs = trace(multiply(pa, yx, p)) - trace(multiply(pb, xy, p))
    t1 = trace(multiply(multiply(y, h, p), d_dagger, p))
    t2 = trace(multiply(multiply(multiply(y, pb, p), h, p), d_dagger, p))
    t3 = trace(multiply(multiply(multiply(subtract(unit, pa, p), y, p), pb, p), x, p))
    assert (lhs - (t1-t2-t3)) % p == 0

    m = [[rng.randrange(p) for _ in range(2)] for _ in range(3)]
    r = [[rng.randrange(p) for _ in range(3)] for _ in range(2)]
    c = [[]]
    for i in range(3):
        j, h = [j for j in range(3) if j != i]
        signed_minor = (-1)**i * (m[j][0]*m[h][1] - m[j][1]*m[h][0])
        c[0].append(signed_minor % p)
    cm = multiply(c, m, p)
    assert cm == [[0, 0]]
    assert c == subtract(multiply(cm, r, p),
                         multiply(c, subtract(multiply(m, r, p), identity(3), p), p), p)


if __name__ == "__main__":
    cases = [(p, n, 19*n+i) for p in (2, 3, 5, 7, 11) for n in range(1, 8)
             for i in range(10)]
    for prime, size, seed in cases:
        check(prime, size, seed)
    print(f"{len(cases)} exact product, reverse, rank-trace, and cofactor identity replays.")
