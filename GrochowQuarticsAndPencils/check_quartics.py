"""Exact small-field controls for the wedge and graph arguments."""

from itertools import combinations, permutations, product
from random import Random


def apply(matrix, vector, prime):
    return tuple(sum(a * b for a, b in zip(row, vector)) % prime for row in matrix)


def scalar_quotient_control(prime):
    # After a basis change take a = e_1. Then det(Ps, a, s) is a
    # binary minor in the last two coordinates, for each test vector s.
    vectors = list(product(range(prime), repeat=3))
    accepted = set()
    for entries in product(range(prime), repeat=6):
        rows = entries[:3], entries[3:]
        for s in vectors:
            y, z = apply(rows, s, prime)
            if (s[1] * z - s[2] * y) % prime:
                break
        else:
            accepted.add(entries)
    assert accepted == {(0, t, 0, 0, 0, t) for t in range(prime)}


PAIRS = tuple(combinations(range(4), 2))


def wedge(u, v):
    return tuple(u[i] * v[j] - v[i] * u[j] for i, j in PAIRS)


def pfaffian(w):
    ab, ac, ad, bc, bd, cd = w
    return ab * cd - ac * bd + ad * bc


def determinant(rows):
    total = 0
    for order in permutations(range(4)):
        inversions = sum(order[i] > order[j] for i, j in PAIRS)
        value = (-1) ** inversions
        for row, col in enumerate(order):
            value *= rows[row][col]
        total += value
    return total


def graph_control():
    generator = Random(728913)
    cases = 0
    for _ in range(20):
        rows = [tuple(generator.randrange(-5, 6) for _ in range(4)) for _ in range(4)]
        edges = [wedge(rows[i], rows[j]) for i, j in PAIRS]
        det = determinant(rows)
        omega_values = tuple(b[0] + b[5] for b in edges)
        assert pfaffian(omega_values) == det
        for flags in product((0, 1), repeat=6):
            coefficients = tuple(flag * generator.randrange(1, 6) for flag in flags)
            total = tuple(sum(c * b[r] for c, b in zip(coefficients, edges)) for r in range(6))
            assert pfaffian(total) == pfaffian(coefficients) * det
            cases += 1
    return cases


if __name__ == "__main__":
    for p in (2, 3, 5):
        scalar_quotient_control(p)
    print("Scalar quotient control passed in characteristics 2, 3 and 5.")
    print(f"Integral Pfaffian and determinant checks passed for {graph_control()} graph samples.")
