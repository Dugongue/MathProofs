"""Small exact checks for the integer-character method and the Frobenius step."""

from itertools import permutations, product
from math import comb, factorial


def field_rank(rows, prime):
    pivot = 0
    for column in range(len(rows[0])):
        found = next((i for i in range(pivot, len(rows)) if rows[i][column]), None)
        if found is None:
            continue
        rows[pivot], rows[found] = rows[found], rows[pivot]
        inverse = pow(rows[pivot][column], -1, prime)
        basis = [(value * inverse) % prime for value in rows[pivot]]
        for index in range(pivot + 1, len(rows)):
            scale = rows[index][column]
            if scale:
                rows[index] = [
                    (entry - scale * lead) % prime
                    for entry, lead in zip(rows[index], basis)
                ]
        pivot += 1
        if pivot == len(rows):
            break
    return pivot


def check_splitting_bases():
    cases = 0
    for size in range(2, 6):
        shifts = list(product(*(range(size - index) for index in range(size))))
        assert len(shifts) == factorial(size)
        for prime in (11, 17):
            points = list(permutations(range(1, size + 1)))
            rows = []
            for point in points:
                powers = [
                    [pow(value, degree, prime) for degree in range(size)]
                    for value in point
                ]
                row = []
                for degrees in shifts:
                    value = 1
                    for entry_powers, degree in zip(powers, degrees):
                        value = value * entry_powers[degree] % prime
                    row.append(value)
                rows.append(row)
            assert field_rank(rows, prime) == factorial(size)
            cases += 1
    return cases


def check_binomial_indices():
    cases = 0
    for size in range(2, 121):
        for prime in (2, 3, 5, 7, 11, 13, 17, 19):
            if size % prime:
                continue
            power = 1
            while size % (power * prime) == 0:
                power *= prime
            surviving = [j for j in range(1, size + 1) if comb(size, j) % prime]
            assert surviving[0] == power
            assert all(j % power == 0 for j in surviving)
            cases += 1
    return cases


def check_multisymmetric_bilinear_boundary():
    for size in range(2, 33):
        rows = [[int(i != j) for j in range(size)] for i in range(size)]
        assert field_rank(rows, 2) == size - (size % 2)
    return 31


if __name__ == "__main__":
    basis = check_splitting_bases()
    binomial = check_binomial_indices()
    bilinear = check_multisymmetric_bilinear_boundary()
    print(f"PASS: {basis} splitting-basis tables, {binomial} binomial cases, {bilinear} bilinear ranks")
