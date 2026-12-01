from fractions import Fraction
from itertools import combinations
from random import Random


ZERO = (0, 0)
ONE = (1, 0)
THETA = (0, 1)


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def negative(a):
    return -a[0], -a[1]


def sub(a, b):
    return add(a, negative(b))


class QuadraticRing:
    def __init__(self, d):
        self.trace = 0 if d <= 2 else 1
        self.theta_norm = d if d <= 2 else (d + 1) // 4
        self.division_bound = Fraction(1 + d, 4) if d <= 2 else Fraction(4 + d, 16)

    def product(self, a, b):
        return (
            a[0] * b[0] - self.theta_norm * a[1] * b[1],
            a[0] * b[1] + a[1] * b[0] + self.trace * a[1] * b[1],
        )

    def conjugate(self, a):
        return a[0] + self.trace * a[1], -a[1]

    def norm(self, a):
        x, y = a
        return x * x + self.trace * x * y + self.theta_norm * y * y

    def quotient_remainder(self, a, b):
        numerator = self.product(a, self.conjugate(b))
        norm = self.norm(b)
        b_coordinate = Fraction(numerator[1], norm)
        q_b = round(b_coordinate)
        remaining_real = Fraction(numerator[0], norm) + Fraction(self.trace, 2) * (b_coordinate - q_b)
        quotient = round(remaining_real), q_b
        remainder = sub(a, self.product(quotient, b))
        assert self.norm(remainder) <= self.division_bound * norm
        return quotient, remainder

    def bezout(self, a, b):
        old_x, x = ONE, ZERO
        old_y, y = ZERO, ONE
        while b != ZERO:
            quotient, remainder = self.quotient_remainder(a, b)
            a, b = b, remainder
            old_x, x = x, sub(old_x, self.product(quotient, x))
            old_y, y = y, sub(old_y, self.product(quotient, y))
        return a, old_x, old_y

    def determinant(self, a, b):
        return sub(self.product(a[0], b[1]), self.product(a[1], b[0]))

    def dot(self, a, b):
        return add(self.product(a[0], b[0]), self.product(a[1], b[1]))

    def matrix_product(self, a, b):
        return tuple(tuple(self.dot(row, col) for col in zip(*b)) for row in a)

    def determinant_one(self, a, b):
        g, x, y = self.bezout(a, b)
        assert self.norm(g) == 1
        return (a, negative(self.product(self.conjugate(g), y))), (b, self.product(self.conjugate(g), x))


def shear(t):
    return ((ONE, t), (ZERO, ONE))


TURN = ((ZERO, negative(ONE)), (ONE, ZERO))
IDENTITY = ((ONE, ZERO), (ZERO, ONE))


def inverse(matrix):
    return ((matrix[1][1], negative(matrix[0][1])), (negative(matrix[1][0]), matrix[0][0]))


def double_coset(ring, matrix):
    a, d = matrix[0][0], matrix[1][0]
    if d == ZERO:
        representative = ((a, ZERO), (ZERO, ring.conjugate(a)))
        quotient = ZERO
    else:
        quotient, residue = ring.quotient_remainder(a, d)
        representative = ring.determinant_one(residue, d)
    normalized = ring.matrix_product(inverse(ring.matrix_product(shear(quotient), representative)), matrix)
    right = normalized[0][1]
    assert normalized == shear(right)
    rebuilt = ring.matrix_product(ring.matrix_product(shear(quotient), representative), shear(right))
    assert rebuilt == matrix


def euclidean_words(ring, matrix):
    operations = []
    while matrix[1][0] != ZERO:
        quotient, _ = ring.quotient_remainder(matrix[0][0], matrix[1][0])
        matrix = ring.matrix_product(TURN, ring.matrix_product(shear(negative(quotient)), matrix))
        operations.extend((shear(quotient), inverse(TURN)))
    unit = matrix[0][0]
    diagonal = ((unit, ZERO), (ZERO, ring.conjugate(unit)))
    operations.extend((diagonal, shear(ring.product(ring.conjugate(unit), matrix[0][1]))))
    result = IDENTITY
    for operation in operations:
        result = ring.matrix_product(result, operation)
    return result, (len(operations) - 2) // 2


def color_lifts(d):
    first = (ONE, ZERO)
    if d in (1, 2, 7):
        root = 1 if d == 1 else 0
        return [first, (ZERO, ONE), (ONE, ONE)], ONE, lambda a: (a[0] + root * a[1]) % 2
    if d == 3:
        return [first, (ZERO, ONE), (ONE, ONE), (THETA, ONE)], ONE, lambda a: (a[0] + 2 * a[1]) % 3
    return [first] + [(x, ONE) for x in [ZERO, ONE, THETA, add(ONE, THETA)]], (15, 0), lambda a: (a[0] % 2, a[1] % 2)


def main():
    rng = Random(592437)
    pair_count = 0
    for d in (1, 2, 3, 7, 11):
        ring = QuadraticRing(d)
        lifts, target, residue = color_lifts(d)
        assert residue(target) != residue(ZERO)
        for u, v in combinations(lifts, 2):
            value = ring.determinant(u, v)
            assert residue(value) != residue(ZERO)
            perpendicular = negative(v[1]), v[0]
            quotient, remainder = ring.quotient_remainder(target, ring.dot(u, perpendicular))
            assert remainder == ZERO
            column = tuple(ring.product(x, quotient) for x in perpendicular)
            assert ring.dot(u, column) == target and ring.dot(v, column) == ZERO
            pair_count += 1

        def random_element():
            return rng.randint(-60, 60), rng.randint(-60, 60)

        for test in range(200):
            a, b = random_element(), random_element()
            g, x, y = ring.bezout(a, b)
            assert g == add(ring.product(a, x), ring.product(b, y))
            matrix = shear(a)
            if test % 4:
                matrix = ring.matrix_product(matrix, ring.matrix_product(TURN, shear(b)))
                matrix = ring.matrix_product(matrix, ring.matrix_product(TURN, shear(random_element())))
            double_coset(ring, matrix)
            assert euclidean_words(ring, matrix)[0] == matrix

        large = (2 ** 256 + 1, 2 ** 192 + 1)
        matrix = ((ONE, ZERO), (large, ONE))
        reconstructed, divisions = euclidean_words(ring, matrix)
        assert reconstructed == matrix and divisions <= 2

    print("Checked 1,000 Euclidean/Bézout and signed double-coset controls over five rings.")
    print(f"Checked the finite-color lifts on {pair_count} distinct color pairs.")
    print("Reconstructed the 257-bit input matrix over every ring using at most two Euclidean divisions.")


if __name__ == "__main__":
    main()
