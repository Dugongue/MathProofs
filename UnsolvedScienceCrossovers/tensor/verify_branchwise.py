"""Replay the exact finite certificates for BranchwiseMatrixMultiplication.md."""
from collections import Counter
from hashlib import sha256
from itertools import product
from math import gcd
from pathlib import Path
import argparse
import json

PINS = {
    "0jz-winograd-2x2.json": "87c8b2df472a12ad9857ec52ce777ad699954b2a1ee8b01e9d34dbbb9c6d31fe",
    "integral-repair49.json": "81258788e039f1693161bc58b91539b8d03b9dbcdd572381180315ab81e87f86",
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def load(root, filename, size, length):
    raw = (root / filename).read_bytes()
    require(sha256(raw).hexdigest() == PINS[filename], f"Unexpected input bytes for {filename}")
    data = json.loads(raw)
    require(all(data[key] == size for key in ("m", "k", "n")), f"Unexpected format for {filename}")
    require(all(len(data[key]) == length for key in "UVW"), f"Unexpected length for {filename}")
    scheme = list(zip(*(data[key] for key in "UVW"), strict=True))
    for term in scheme:
        for factor in term:
            require(len(factor) == size, "Unexpected matrix dimension")
            require(all(len(row) == size for row in factor), "Unexpected row length")
            require(all(type(x) is int for row in factor for x in row), "Nonintegral coefficient")
            require(gcd(*(x for row in factor for x in row)) == 1, "Nonprimitive factor")
    return scheme


def verify_matrix_multiplication(size, scheme):
    cells = tuple(product(range(size), repeat=2))
    for (i, j), (u, k), (v, w) in product(cells, repeat=3):
        coefficient = sum(left[i][j] * right[u][k] * out[v][w]
                          for left, right, out in scheme)
        target = int(i == v and j == u and k == w)
        require(coefficient == target, f"Incorrect coefficient at {(i, j, u, k, v, w)}")


def determinant(matrix):
    if not matrix:
        return 1
    return sum((-1)**j * x * determinant([row[:j] + row[j+1:] for row in matrix[1:]])
               for j, x in enumerate(matrix[0]))


def verify_rank_witnesses(winograd, repair):
    patterns = Counter(tuple(determinant(matrix) != 0 for matrix in term)
                       for term in winograd)
    require(patterns == {(False, False, False): 6, (True, True, True): 1},
            "Incorrect Winograd rank pattern")
    require(all(abs(determinant(matrix)) <= 1 for term in winograd for matrix in term),
            "Winograd determinant is not a unit or zero")
    witness = repair[39][2]
    minor = [[witness[i][j] for j in (0, 1, 3)] for i in (0, 1, 2)]
    require(determinant(witness) == 0, "Incorrect 4 by 4 determinant")
    require(determinant(minor) == -1, "Incorrect 3 by 3 minor")


def multiply(left, right):
    return [[sum(x*y for x, y in zip(row, column, strict=True)) for column in zip(*right)]
            for row in left]


def cycle(term):
    left, right, out = term
    return multiply(multiply(left, right), list(zip(*out)))


def subtract(left, right):
    return [[x-y for x, y in zip(row, other, strict=True)]
            for row, other in zip(left, right, strict=True)]


def product_trace(left, right):
    return sum(x*y for row, column in zip(left, zip(*right), strict=True)
               for x, y in zip(row, column, strict=True))


def bareiss(matrix):
    rows = [row.copy() for row in matrix]
    sign = 1
    previous = 1
    for k in range(len(rows) - 1):
        pivot_row = next((i for i in range(k, len(rows)) if rows[i][k]), None)
        if pivot_row is None:
            return 0
        if pivot_row != k:
            rows[k], rows[pivot_row] = rows[pivot_row], rows[k]
            sign = -sign
        pivot = rows[k][k]
        for i in range(k + 1, len(rows)):
            for j in range(k + 1, len(rows)):
                numerator = pivot * rows[i][j] - rows[i][k] * rows[k][j]
                rows[i][j], remainder = divmod(numerator, previous)
                require(remainder == 0, "Nonexact division in fraction-free elimination")
            rows[i][k] = 0
        previous = pivot
    return sign * rows[-1][-1]


def verify_cyclic_basis(winograd, repair):
    outer = [cycle(term) for term in winograd]
    anchor = outer[5]
    require([product_trace(anchor, other) for other in outer] == [1, 1, 1, 1, 1, 2, 1],
            "Incorrect pair-trace anchoring weights")
    inner = [cycle(term) for term in repair]
    indices = list(range(14)) + [15, 32]
    basis = [[x for row in inner[i] for x in row] for i in indices]
    require(bareiss(basis) == -1, "The cyclic products do not give the expected integral basis")


def trace_coefficients(winograd, repair):
    outer = [cycle(term) for term in winograd]
    inner = [cycle(term) for term in repair]
    elementary = [[int((i, j) == (1, 0)) for j in range(4)] for i in range(4)]
    outer_weight = sum(product_trace(outer[0], other)**2 for other in outer[1:])
    polynomial = [0] * 5
    for left in inner:
        product_left = multiply(elementary, left)
        commutator = subtract(product_left, multiply(left, elementary))
        quadratic = multiply(product_left, elementary)
        for right in inner:
            q = [product_trace(left, right),
                 product_trace(commutator, right),
                 -product_trace(quadratic, right)]
            for i, j in product(range(3), repeat=2):
                polynomial[i + j] += q[i] * q[j]
    require(outer_weight == 3, "Incorrect outer trace weight")
    require(polynomial == [1254, 0, 384, 0, 36], "Incorrect inner trace polynomial")
    return [0] + [outer_weight * coefficient for coefficient in polynomial[1:]]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("data", type=Path, nargs="?", default=Path(__file__).parent,
                        help="Directory containing pinned input JSONs")
    options = parser.parse_args()
    winograd = load(options.data, "0jz-winograd-2x2.json", 2, 7)
    repair = load(options.data, "integral-repair49.json", 4, 49)
    verify_matrix_multiplication(2, winograd)
    verify_matrix_multiplication(4, repair)
    verify_rank_witnesses(winograd, repair)
    verify_cyclic_basis(winograd, repair)
    print("Verified both seed tensor identities, all factor primitivity, rank witnesses, and the integral cyclic basis.")
    print("H(D_t) - H(D_0) coefficients from degree 0 to 4:", trace_coefficients(winograd, repair))


if __name__ == "__main__":
    main()
