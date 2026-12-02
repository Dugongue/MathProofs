"""Replay a complete raw one-square certificate and the 7-by-7 CRT identity."""

from itertools import count


class Polynomial:
    def __init__(self, terms):
        self.terms = {key: value for key, value in terms.items() if value}

    @staticmethod
    def lift(value):
        if isinstance(value, Polynomial):
            return value
        return Polynomial({(): value})

    def __add__(self, other):
        terms = self.terms.copy()
        for key, value in self.lift(other).terms.items():
            terms[key] = terms.get(key, 0) + value
        return Polynomial(terms)

    __radd__ = __add__

    def __neg__(self):
        return Polynomial({key: -value for key, value in self.terms.items()})

    def __sub__(self, other):
        return self + (-self.lift(other))

    def __rsub__(self, other):
        return self.lift(other) + (-self)

    def __mul__(self, other):
        terms = {}
        for key_left, value_left in self.terms.items():
            for key_right, value_right in self.lift(other).terms.items():
                key = tuple(sorted(key_left + key_right))
                terms[key] = terms.get(key, 0) + value_left * value_right
        return Polynomial(terms)

    __rmul__ = __mul__

    def __pow__(self, exponent):
        result = self.lift(1)
        for _ in range(exponent):
            result = result * self
        return result


def matmul(left, right):
    return [
        [
            sum(a * b for a, b in zip(row, column))
            for column in zip(*right)
        ]
        for row in left
    ]


def mat_subtract(left, right):
    return [[a - b for a, b in zip(row_l, row_r)] for row_l, row_r in zip(left, right)]


def raw_pencil_replay():
    variables = count()

    def variable():
        return Polynomial({(next(variables),): 1})

    def matrix():
        return [[variable() for _ in range(2)] for _ in range(2)]

    P, P_inv, Q, Q_inv, Z, Z_inv = [matrix() for _ in range(6)]
    a, b = Z[0]
    c, d = Z[1]
    p, q = Z_inv[0]
    identity = [[1, 0], [0, 1]]
    J = [[0, -1], [1, 0]]
    G = [[a + b, 0], [0, a - b]]
    H = [[c + d, 0], [0, c - d]]
    v, u = a + b, c + d

    F0 = mat_subtract(matmul(matmul(P, G), Q), identity)
    F1 = mat_subtract(matmul(matmul(P, H), Q), J)
    E_Q = mat_subtract(matmul(Q, Q_inv), identity)
    E_P = mat_subtract(matmul(P_inv, P), identity)
    E_Z = mat_subtract(matmul(Z_inv, Z), identity)

    F = mat_subtract(matmul(matmul(J, P), G), matmul(P, H))
    row = matmul([P_inv[0]], [[-u, v], [-v, -u]])
    row_J = matmul(row, J)
    row_F = matmul(row, F)
    length = p * p + q * q
    eigen_constraint = u * u + v * v
    entries = []
    for i in range(2):
        for j in range(2):
            entries.append((-length * row_J[0][i] * Q_inv[j][0], F0[i][j]))
            entries.append((length * row[0][i] * Q_inv[j][0], F1[i][j]))
        entries.append((length * row_F[0][i], E_Q[i][0]))
    entries.append((length * eigen_constraint, E_P[0][0]))
    entries.extend((p * v + q * u + 1, equation) for equation in E_Z[0])

    square_root = p * u - q * v
    certificate = square_root**2 + sum(multiplier * raw for multiplier, raw in entries)
    assert certificate.terms == {(): -1}
    assert set().union(*(set(key) for key in square_root.terms)) <= {
        variable_id for matrix_ in (Z, Z_inv)
        for row_ in matrix_ for entry in row_
        for key in entry.terms for variable_id in key
    }

    complex_similarity = [[1, 1], [-1j, 1j]]
    assert matmul(J, complex_similarity) == matmul(
        complex_similarity, [[1j, 0], [0, -1j]]
    )
    print("2 x 2 raw real-only pencil certificate checked.")


def spectral_gate_replay():
    x = Polynomial({(0,): 1})
    real_factor = x * (x**2 - 4)
    minimal = real_factor * (x**2 + 1)**2
    gate_numerator = x**2 * (x**2 - 4) * (11 + 6 * x**2)
    square_numerator = real_factor * (17 + 7 * x**2)
    assert (square_numerator**2 + 100 * gate_numerator).terms == (
        minimal * x * (49 * x**2 - 56)
    ).terms
    assert (gate_numerator - 25).terms == (
        (x**2 + 1)**2 * (6 * x**2 - 25)
    ).terms
    assert (square_numerator + 75 * x + 25 * x**3).terms == (
        (x**2 + 1)**2 * 7 * x
    ).terms
    print("7 x 7 example's rational square and CRT residues checked.")


if __name__ == "__main__":
    raw_pencil_replay()
    spectral_gate_replay()
