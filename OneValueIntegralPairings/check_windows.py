"""Exact finite checks of the pencil restriction formulas. Python standard library."""

from fractions import Fraction
from itertools import product


def annihilator(rows, width):
    matrix = [[Fraction(value) for value in row] for row in rows]
    pivots = []
    for col in range(width):
        count = len(pivots)
        index = next((i for i in range(count, len(matrix)) if matrix[i][col]), None)
        if index is None:
            continue
        matrix[count], matrix[index] = matrix[index], matrix[count]
        pivot = matrix[count][col]
        matrix[count] = [a / pivot for a in matrix[count]]
        for i, row in enumerate(matrix):
            if i != count and row[col]:
                matrix[i] = [a - row[col] * b for a, b in zip(row, matrix[count])]
        pivots.append(col)
    basis = []
    for col in range(width):
        if col in pivots:
            continue
        vector = [Fraction(0)] * width
        vector[col] = Fraction(1)
        for i, pivot in enumerate(pivots):
            vector[pivot] = -matrix[i][col]
        basis.append(vector)
    return basis


def dot(v, w):
    return sum(x * y for x, y in zip(v, w))


def unit(n, index):
    return [int(i == index) for i in range(n)]


def check_regular():
    number = 0
    for n in (6, 7, 9, 10):
        for s in range(1, n // 3 + 1):
            for a, b in product((-2, 0, 1), repeat=2):
                # Companion map with T e_(n-1) = a e_0 + b e_1.
                cols = [unit(n, i + 1) for i in range(n - 1)] + [[a, b] + [0] * (n - 2)]
                Y = [unit(n, 3 * i) for i in range(s)]
                TY = [unit(n, 3 * i + 1) for i in range(s)]
                T2Y = [unit(n, 3 * i + 2) for i in range(s)]
                H = annihilator(Y + TY, n)
                X = annihilator(TY + T2Y, n)
                Z = annihilator(H + [[dot(h, v) for v in cols] for h in H], n)
                assert len(Z) == s
                assert all(sum(v[i] != 0 for i in range(n) if i % 3 or i >= 3 * s) == 0 for v in Z)
                assert all(dot(x, y) == 0 for x in X for y in TY)
                rows = [[dot(x, y) for y in Y] for x in X]
                assert len(annihilator(rows, s)) == 0
                number += 1
    return number


def check_singular():
    for k in range(1, 101):
        slots = list(range(0, k, 3))
        tests = [i + 2 for i in slots[:-1]]
        tail = k - 1 - slots[-1]
        if tail:
            tests.append(k if tail == 1 else k - 1)
        killed = {q for j in tests for q in (j - 1, j) if 0 <= q < k}
        assert killed == set(range(k)) - set(slots)
        assert len({q for i in slots for q in (i, i + 1)}) == 2 * len(slots)
        assert all(0 <= i <= k for i in tests)
    return 100


if __name__ == "__main__":
    print(f"{check_regular()} exact regular-pencil restrictions and {check_singular()} singular-block restrictions passed.")
