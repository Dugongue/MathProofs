"""Exact checks for two-copy Hankel tomography and frequency unwrapping."""

from fractions import Fraction as F
from itertools import product
from math import comb, factorial


def transpose(matrix):
    return [list(column) for column in zip(*matrix)]


def multiply(a, b):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def inverse(matrix):
    size = len(matrix)
    rows = [list(map(F, row)) + [F(i == j) for j in range(size)] for i, row in enumerate(matrix)]
    for col in range(size):
        pivot = next(i for i in range(col, size) if rows[i][col])
        rows[col], rows[pivot] = rows[pivot], rows[col]
        scale = rows[col][col]
        rows[col] = [x / scale for x in rows[col]]
        for i in range(size):
            if i != col:
                scale = rows[i][col]
                rows[i] = [x - scale * y for x, y in zip(rows[i], rows[col])]
    return [row[size:] for row in rows]


def make_expectation(kraus):
    identity = [[F(1), F(0)], [F(0), F(1)]]

    def evaluate(word):
        matrix = identity
        for i, j in reversed(word):
            matrix = multiply(multiply(transpose(kraus[i]), matrix), kraus[j])
        return (matrix[0][0] + matrix[1][1]) / 2

    return evaluate


def verify_two_copy(evaluate, sites, k):
    basis = list(product(range(k), repeat=sites))
    rho = {
        (u, v): evaluate(tuple(zip(v, u)))
        for u in basis
        for v in basis
    }
    alphabet = list(product(range(k), repeat=2))
    for fixed in product((None, *alphabet), repeat=sites):
        expected = sum(
            rho[u, v] ** 2
            for u in basis
            for v in basis
            if all(f is None or f == (v[j], u[j]) for j, f in enumerate(fixed))
        )
        # Direct evaluation of Tr((rho x rho) O) by its nonzero action on basis vectors.
        measured = F(0)
        for u in basis:
            for v in basis:
                if any(f is not None and f != (v[j], u[j]) for j, f in enumerate(fixed)):
                    continue
                # Both SWAP and the surviving fixed matrix units exchange the indices.
                measured += rho[u, v] * rho[v, u]
        assert measured == expected


def verify_reconstruction(kraus, anchors, kappa):
    evaluate = make_expectation(kraus)
    k = len(kraus)
    alphabet = list(product(range(k), repeat=2))
    hankel = [[evaluate((a, b)) for b in anchors] for a in anchors]
    size = len(anchors)
    assert multiply(hankel, transpose(hankel)) == [
        [kappa**2 * int(i == j) for j in range(size)] for i in range(size)
    ]
    solve = inverse(hankel)
    shifts = {
        letter: multiply(
            [[evaluate((a, letter, b)) for b in anchors] for a in anchors], solve
        )
        for letter in alphabet
    }
    end = [[evaluate((a,))] for a in anchors]
    start = multiply([[evaluate((a,)) for a in anchors]], solve)
    for length in range(4):
        for word in product(alphabet, repeat=length):
            row = start
            for letter in word:
                row = multiply(row, shifts[letter])
            assert multiply(row, end)[0][0] == evaluate(word)
    verify_two_copy(evaluate, 2, k)


def verify_heavy_branches():
    for length, fanout, heavy in product((1, 4, 10), (2, 4, 16), (F(1, 16), F(1, 3))):
        level_error = heavy / (4 * length * (fanout + 1))
        guaranteed_factor = 1 - (fanout + 1) * level_error / heavy
        for child in (heavy, 2 * heavy, F(1)):
            for parent in (child, child + F(1, 2), child + 2):
                assert (child - level_error) / (parent + fanout * level_error) >= (
                    child / parent * guaranteed_factor
                )
        assert guaranteed_factor**length >= F(3, 4)


def centered_mod_one(phase):
    return phase - (phase + F(1, 2)).__floor__()


def verify_unwrap():
    cases = 0
    for base, levels in product((2, 3, 7, 16), (1, 2, 3, 4)):
        # Turn units, so the initial true angle in this control lies in [0, 1/8].
        scale = base**levels
        error = F(1, 64 * base)
        frequencies = [F(scale * k, 8 * 31) for k in range(32)]
        for s in frequencies:
            for directions in product((-1, 1), repeat=levels):
                estimate = None
                for j in range(levels, 0, -1):
                    t = F(1, base**j)
                    reported = centered_mod_one(s * t + directions[j - 1] * error)
                    if estimate is not None:
                        reported += (estimate * t - reported + F(1, 2)).__floor__()
                    estimate = reported / t
                    assert abs(estimate - s) <= error / t
                cases += 1
    return cases


def verify_dicke_projection():
    # The first two terms in the arctanh series give log(2)>69/100.
    assert 2 * (F(1, 3) + F(1, 81)) > F(69, 100)
    for copies, batches in product((1, 4, 16, 32, 64, 200, 1000), (1, 2, 4, 8)):
        lower_log = F(69, 100) * ((288 * batches**2).bit_length() - 1)
        smaller_radius_squared = copies * lower_log / 2
        discarded = sum(
            comb(copies, weight) for weight in range(copies + 1)
            if (2 * weight - copies) ** 2 > 4 * smaller_radius_squared
        )
        assert F(discarded, 2**copies) <= F(1, 144 * batches**2)


def compositions(total, parts):
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for tail in compositions(total - first, parts - 1):
            yield (first, *tail)


def verify_multinomial_projection():
    controls = 0
    for copies, phases, batches in product((8, 21, 56), (2, 3), (1, 2, 4)):
        levels = phases + 1
        mean = F(copies, levels)
        log_lower = F(69, 100) * ((288 * phases * batches**2).bit_length() - 1)
        radius_squared = copies * log_lower / 2
        factorials = [factorial(i) for i in range(copies + 1)]
        total = discarded = 0
        for counts in compositions(copies, levels):
            weight = factorials[copies]
            for count in counts:
                weight //= factorials[count]
            total += weight
            if any((count - mean) ** 2 > radius_squared for count in counts[1:]):
                discarded += weight
        assert total == levels**copies
        assert F(discarded, total) <= F(1, 144 * batches**2)
        controls += 1
    return controls


if __name__ == "__main__":
    pauli = [
        [[F(1, 2), 0], [0, F(1, 2)]],
        [[0, F(1, 2)], [F(1, 2), 0]],
        [[F(1, 2), 0], [0, -F(1, 2)]],
        [[0, -F(1, 2)], [F(1, 2), 0]],
    ]
    alternating = [[[0, 0], [1, 0]], [[0, 1], [0, 0]]]
    # Convert the second example explicitly to fractions to keep every step exact.
    alternating = [[[F(x) for x in row] for row in matrix] for matrix in alternating]
    verify_reconstruction(pauli, [(0, i) for i in range(4)], F(1, 16))
    verify_reconstruction(alternating, [(0, 0), (1, 1)], F(1, 2))
    verify_heavy_branches()
    verify_dicke_projection()
    print("Two-copy masses and Hankel realizations checked for two stationary processes.")
    print("Heavy-branch and Dicke band controls passed.")
    assert all(centered_mod_one(F(alias)) == 0 for alias in range(64))
    print(f"Exact phase unwrapping passed {verify_unwrap()} controls and 64 compulsory-time aliases.")
    print(f"Multinomial bands checked in {verify_multinomial_projection()} controls.")
