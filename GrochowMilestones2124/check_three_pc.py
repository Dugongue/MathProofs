"""Exact symbolic tests for the three-slice sparse-PC+INV proof.

Run with Python 3. The tests exercise representative instances of the
determinant transport, projective branch descent, rectangular trace comparison,
and noncommutative word witnesses. They do not check the general theorem.
"""

from itertools import permutations


class Polynomial:
    variables = 3

    def __init__(self, value=0):
        if isinstance(value, dict):
            self.terms = {word: coefficient for word, coefficient in value.items() if coefficient}
        else:
            self.terms = {(0,) * self.variables: value} if value else {}

    @classmethod
    def variable(cls, index):
        return cls({tuple(int(i == index) for i in range(cls.variables)): 1})

    @staticmethod
    def coerce(value):
        return value if isinstance(value, Polynomial) else Polynomial(value)

    def __add__(self, other):
        terms = dict(self.terms)
        for word, coefficient in self.coerce(other).terms.items():
            terms[word] = terms.get(word, 0) + coefficient
        return Polynomial(terms)

    __radd__ = __add__

    def __neg__(self):
        return Polynomial({word: -coefficient for word, coefficient in self.terms.items()})

    def __sub__(self, other):
        return self + -self.coerce(other)

    def __rsub__(self, other):
        return self.coerce(other) - self

    def __mul__(self, other):
        terms = {}
        for first, a in self.terms.items():
            for second, b in self.coerce(other).terms.items():
                word = tuple(i + j for i, j in zip(first, second))
                terms[word] = terms.get(word, 0) + a * b
        return Polynomial(terms)

    __rmul__ = __mul__

    def __pow__(self, exponent):
        result = Polynomial(1)
        for _ in range(exponent):
            result *= self
        return result

    def __eq__(self, other):
        return self.terms == self.coerce(other).terms


def matrix(entries):
    return [[Polynomial.coerce(entry) for entry in row] for row in entries]


def identity(size):
    return matrix([[int(i == j) for j in range(size)] for i in range(size)])


def det(entries):
    size = len(entries)
    result = Polynomial()
    for order in permutations(range(size)):
        inversions = sum(order[i] > order[j] for i in range(size) for j in range(i + 1, size))
        term = Polynomial((-1) ** inversions)
        for i, j in enumerate(order):
            term *= entries[i][j]
        result += term
    return result


def minor(entries, row, column):
    return [[value for j, value in enumerate(values) if j != column]
            for i, values in enumerate(entries) if i != row]


def adjugate(entries):
    size = len(entries)
    return [[(-1) ** (i + j) * det(minor(entries, j, i)) for j in range(size)]
            for i in range(size)]


def multiply(left, right):
    return [[sum(a * b for a, b in zip(row, column)) for column in zip(*right)]
            for row in left]


def add(left, right):
    return [[a + b for a, b in zip(row_left, row_right)]
            for row_left, row_right in zip(left, right)]


def scale(weight, entries):
    return [[weight * a for a in row] for row in entries]


def trace(entries):
    return sum(row[i] for i, row in enumerate(entries))


def test_determinant_transport(x, y, z):
    # A_j has determinant 1. A nonconstant determinant of Y ensures that
    # the adjugate calculation also covers a nonunit clearing factor.
    a_j = matrix([[1, 1, 0], [0, 1, 1], [0, 0, 1]])
    a_k = matrix([[2, 3, 0], [1, 1, 4], [0, 5, 6]])
    x_witness = matrix([[1, x, 0], [0, 1, y], [0, 0, 1]])
    x_inverse = matrix([[1, -x, x * y], [0, 1, -y], [0, 0, 1]])
    y_witness = matrix([[z, 0, 0], [y, 1, 0], [x, z, 1]])
    b_j = multiply(multiply(y_witness, a_j), x_inverse)
    b_k = multiply(multiply(y_witness, a_k), x_inverse)
    delta = det(b_j)
    assert delta == z
    assert multiply(x_witness, x_inverse) == identity(3)
    m = multiply(adjugate(b_j), b_k)
    d = multiply(adjugate(a_j), a_k)
    m_power = d_power = identity(3)
    traces = [None]
    for exponent in range(1, 4):
        m_power = multiply(m_power, m)
        d_power = multiply(d_power, d)
        assert multiply(m_power, x_witness) == scale(
            delta ** exponent, multiply(x_witness, d_power)
        )
        traces.append(trace(m_power))
        assert traces[-1] == delta ** exponent * trace(d_power)
    second_coefficient = sum(det(minor(m, i, i)) for i in range(3))
    assert 3 * det(m) == second_coefficient * traces[1] - traces[1] * traces[2] + traces[3]
    assert det(m) == delta ** 2 * det(b_k) == delta ** 3 * det(d)

    # Test a word with two genuinely noncommuting normalized slice operators.
    a_l = matrix([[1, -1, 1], [2, 1, 0], [1, 0, 4]])
    b_l = multiply(multiply(y_witness, a_l), x_inverse)
    m_other = multiply(adjugate(b_j), b_l)
    d_other = multiply(adjugate(a_j), a_l)
    assert multiply(d, d_other) != multiply(d_other, d)
    m_word = multiply(multiply(m_other, m), m_other)
    d_word = multiply(multiply(d_other, d), d_other)
    assert multiply(m_word, x_witness) == scale(z ** 3, multiply(x_witness, d_word))
    assert trace(m_word) == z ** 3 * trace(d_word)


def test_rectangular_trace(x, y, z):
    left = matrix([[1 + x, y], [2 * x, x * y], [z ** 2, 3]])
    right = matrix([[2 * x, 1, 0], [z, x - z, y]])
    left_first = add(multiply(left, right), scale(-1, identity(3)))
    right_first = add(multiply(right, left), scale(-1, identity(2)))
    assert trace(left_first) - trace(right_first) == -1


def test_quadratic_selector_descent(x):
    # Write 4e_+ = 2 + x sqrt(2) for x^2 = 2. The multiplication matrix
    # over the basis (1, sqrt(2)) exposes both coordinates and has trace 4.
    four_e = matrix([[2, 2 * x], [x, 2]])
    four_e_conjugate = matrix([[2, -2 * x], [-x, 2]])
    assert trace(four_e) == 4
    assert add(four_e, four_e_conjugate) == scale(4, identity(2))
    assert add(multiply(four_e, four_e), scale(-4, four_e)) == scale(
        2 * (x * x - 2), identity(2)
    )


if __name__ == "__main__":
    x, y, z = (Polynomial.variable(i) for i in range(3))
    test_determinant_transport(x, y, z)
    test_rectangular_trace(x, y, z)
    test_quadratic_selector_descent(x)
    print("PASS: determinant transport, two-generator words, rectangular trace, quadratic descent")
