"""Exact dyadic-matrix checks and rational coefficient checks for the manuscript."""

from fractions import Fraction
from itertools import permutations, product
from math import factorial, prod


def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def zeros(n):
    return [[0 for _ in range(n)] for _ in range(n)]


def add(a, b):
    return [[x + y for x, y in zip(row_a, row_b)] for row_a, row_b in zip(a, b)]


def scale(a, scalar):
    return [[scalar * x for x in row] for row in a]


def multiply(a, b):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def adjoint(a):
    return [[x.conjugate() for x in row] for row in zip(*a)]


def roots_poly(n, weights, z):
    # Evaluates the manuscript's monic companion polynomial D.
    result = 0
    count = len(weights)
    for selected in product([False, True], repeat=count):
        order = sum(selected)
        falling = prod(n - j for j in range(order))
        weight = prod(w for w, use in zip(weights, selected) if use)
        result += (-1) ** order * Fraction(falling * weight, n**order) * z ** (count - order)
    return result


def quaternionic_triple():
    signs = [[1, 1, 1, 1], [1, -1, 1, -1], [1, 1, -1, -1], [1, -1, -1, 1]]
    unitary = [eye(2), [[0, 1j], [1j, 0]], [[0, 1], [-1, 0]], [[1j, 0], [0, -1j]]]
    settings = []
    for kind in range(3):
        projectors = []
        for outcome in range(4):
            embedding = []
            for row in range(4):
                if kind == 0:
                    block = scale(eye(2), int(row == outcome))
                else:
                    block = scale(eye(2) if kind == 1 else unitary[row], signs[row][outcome] / 2)
                embedding.extend(block)
            projectors.append(multiply(embedding, adjoint(embedding)))
        settings.append(projectors)
    return settings


def check_ambient_resolvent(projectors, weights, z):
    # All entries here are dyadic Gaussian rationals exactly represented in binary64.
    n = len(projectors[0])
    count = len(weights)
    dim = len(projectors[0][0])
    D = float(roots_poly(n, weights, z))
    for outcomes in product(range(n), repeat=count):
        selected = [p[a] for p, a in zip(projectors, outcomes)]
        selected_sum = zeros(dim)
        for p, w in zip(selected, weights):
            selected_sum = add(selected_sum, scale(p, w))
        rhs = scale(eye(dim), D)
        for path_length in range(1, count + 1):
            for path in permutations(range(count), path_length):
                word = eye(dim)
                for i in path:
                    word = multiply(word, selected[i])
                complement = [w for i, w in enumerate(weights) if i not in path]
                coeff = roots_poly(n, complement, z) * prod(weights[i] for i in path)
                rhs = add(rhs, scale(word, float(coeff)))
        lhs = multiply(add(scale(eye(dim), z), scale(selected_sum, -1)), rhs)
        assert lhs == scale(eye(dim), float(z * D)), (weights, z, outcomes)


def scalar_coeff(n, power_n, k):
    return [
        (-1) ** ell * Fraction(factorial(k), factorial(k - ell)) *
        Fraction(prod(power_n - i for i in range(ell)), factorial(ell) * n**ell)
        for ell in range(k + 1)
    ][::-1]


def polynomial_value(coeff, z):
    return sum(v * z**ell for ell, v in enumerate(coeff))


def polynomial_prime(coeff, z):
    return sum(ell * v * z**(ell - 1) for ell, v in enumerate(coeff) if ell)


def check_scalar_calibration():
    for n in range(2, 9):
        for k in range(2, 10):
            D = scalar_coeff(n, n, k)
            M = scalar_coeff(n, n - 1, k)
            N = scalar_coeff(n, n - 2, k)
            for z in [Fraction(0), Fraction(5, 2), Fraction(-2, 7)]:
                dz, mz, nz = (polynomial_value(poly, z) for poly in (D, M, N))
                ddz, dmz = (polynomial_prime(poly, z) for poly in (D, M))
                assert n * mz == (n - k) * dz + z * ddz
                assert dmz == n * (mz - dz)
                assert (n - 1) * (nz - mz) == z * dmz - k * mz


if __name__ == "__main__":
    triple = quaternionic_triple()
    for weights in [(1, 1, 1), (1, 3, 6), (-1, -1, -1), (-5, 1, 2), (0, -2, 1)]:
        for z in [2, 5, 7]:
            check_ambient_resolvent(triple, weights, z)
    check_scalar_calibration()
    print("Checked 960 exact dyadic 8-by-8 resolvent identities; checked 504 exact rational calibration identities.")
