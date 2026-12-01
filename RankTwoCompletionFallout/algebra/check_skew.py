from fractions import Fraction
from itertools import product
from math import lcm


ANCHOR = [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]


def omega(u, v):
    return u[0] * v[2] + u[1] * v[3] - u[2] * v[0] - u[3] * v[1]


def row_vector(u):
    x, y, z = u
    return x, y, 0, z


def col_vector(v):
    x, y, z = v
    return 0, -z, x, y


def scores(vectors):
    return [[omega(u, v) for v in vectors] for u in vectors]


def recovered_vector(matrix, column):
    a, b, c, d = (matrix[row][column] for row in range(4))
    return -c, -d, a, b


def rank(matrix):
    rows = [[Fraction(x) for x in row] for row in matrix]
    pivots = 0
    for col in range(len(rows[0])):
        pivot = next((i for i in range(pivots, len(rows)) if rows[i][col]), None)
        if pivot is None:
            continue
        rows[pivot], rows[pivots] = rows[pivots], rows[pivot]
        for i in range(pivots + 1, len(rows)):
            scale = rows[i][col] / rows[pivots][col]
            if scale:
                rows[i] = [a - scale * b for a, b in zip(rows[i], rows[pivots])]
        pivots += 1
    return pivots


def modular_fraction(x, modulus):
    value = Fraction(x)
    return value.numerator * pow(value.denominator, -1, modulus) % modulus


def crt_vectors(two, three, modulus):
    even = modulus & -modulus
    odd = modulus // even
    inverse = pow(odd, -1, even)
    return [
        tuple(
            u + odd * ((v - u) * inverse % even)
            for u, v in zip(
                (modular_fraction(x, odd) for x in pair[0]),
                (modular_fraction(y, even) for y in pair[1]),
            )
        )
        for pair in zip(two, three)
    ]


def main():
    checked = 0
    for left, right in product(list(product((-1, 0, 1), repeat=3)), repeat=2):
        u, v = row_vector(left), col_vector(right)
        assert omega(ANCHOR[0], u) == omega(ANCHOR[2], v) == 0
        assert omega(u, v) == sum(x * y for x, y in zip(left, right))
        checked += 1

    factors = [(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 0, 0)]
    vectors = ANCHOR + [row_vector(x) for x in factors] + [col_vector(x) for x in factors]
    near = scores(vectors)
    assert rank(near) == 4
    assert [recovered_vector(near, col) for col in range(len(near))] == vectors
    row, col = 7, 11
    exact = [line[:] for line in near]
    exact[row][col], exact[col][row] = 0, 0
    assert near[row][col] == 1
    assert rank(exact) == 6
    rectangular_cross = [line[8:12] for line in exact[4:8]]
    assert rank(rectangular_cross) == 4

    two = ANCHOR + [row_vector((Fraction(1, 2), 0, 0)), col_vector((0, 0, 0))]
    three = ANCHOR + [row_vector((0, 0, 0)), col_vector((Fraction(1, 3), 0, 0))]
    anchor_observations = {
        (i, j): omega(ANCHOR[i], ANCHOR[j]) for i in range(4) for j in range(i + 1, 4)
    }
    common_observations = {**anchor_observations, (0, 4): 0, (2, 5): 0, (4, 5): 0}
    for values, common_denominator in [(two, 2), (three, 3)]:
        matrix = scores(values)
        assert rank(matrix) == 4
        assert lcm(*(Fraction(x).denominator for row in matrix for x in row)) == common_denominator
        assert all(matrix[i][j] == value for (i, j), value in common_observations.items())
    moduli = (2, 3, 4, 6, 12, 19, 35, 126)
    for modulus in moduli:
        matrix = scores(crt_vectors(two, three, modulus))
        assert all((matrix[i][j] - value) % modulus == 0 for (i, j), value in common_observations.items())

    print(f"Verified {checked} signed dot products in the symplectic chart.")
    print("Verified the rank-four near fit and its rank-six exact repair.")
    print(f"Verified denominator-two and denominator-three witnesses and {len(moduli)} modular replays.")


if __name__ == "__main__":
    main()
