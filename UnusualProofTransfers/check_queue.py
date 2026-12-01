"""Exact finite replays of the adaptive population lattice for queueing."""

from fractions import Fraction as F
from functools import cache
from heapq import heappop, heappush
from itertools import combinations_with_replacement, product
from math import factorial, prod
from random import Random


def evaluate(point, monomial):
    return prod(coordinate**power for coordinate, power in zip(point, monomial))


def increment(vector, coordinate, amount=1):
    return tuple(value + (amount if index == coordinate else 0)
                 for index, value in enumerate(vector))


def eliminate(rows, right=None):
    matrix = [
        [F(x) for x in row] + ([] if right is None else [F(right[index])])
        for index, row in enumerate(rows)
    ]
    columns = len(rows[0])
    rank = 0
    for column in range(columns):
        pivot = next((i for i in range(rank, len(rows)) if matrix[i][column]), None)
        if pivot is None:
            continue
        matrix[rank], matrix[pivot] = matrix[pivot], matrix[rank]
        divisor = matrix[rank][column]
        matrix[rank] = [x / divisor for x in matrix[rank]]
        for i, row in enumerate(matrix):
            if i != rank and row[column]:
                scale = row[column]
                matrix[i] = [x - scale * y for x, y in zip(row, matrix[rank])]
        rank += 1
    if right is None:
        return rank
    assert rank == columns == len(rows)
    return [row[-1] for row in matrix]


def standard_basis(points):
    width = len(points[0])
    zero = (0,) * width
    candidates = [(zero[::-1], zero)]
    seen = {zero}
    rejected = []
    retained = []
    while candidates and len(retained) < len(points):
        _, monomial = heappop(candidates)
        if any(all(x <= y for x, y in zip(divisor, monomial)) for divisor in rejected):
            continue
        columns = retained + [monomial]
        matrix = [[evaluate(point, exponent) for exponent in columns] for point in points]
        if eliminate(matrix) != len(columns):
            rejected.append(monomial)
            continue
        retained.append(monomial)
        for coordinate in range(width):
            next_monomial = increment(monomial, coordinate)
            if next_monomial not in seen:
                seen.add(next_monomial)
                heappush(candidates, (next_monomial[::-1], next_monomial))
    assert len(retained) == len(points)
    return retained


@cache
def finite_inversion_table(size, start, alphabet):
    table = {}
    for values in combinations_with_replacement(alphabet, size):
        key = tuple(sum(x**k for x in values) for k in range(start, start + size))
        assert key not in table
        table[key] = values
    return table


def replay(demands, delays, known, alphabet):
    width = len(delays)
    centers = len(demands)
    zero = (0,) * width
    measured = {zero: F(1)}
    log_coefficients = {zero: F(0)}
    acquisition_order = []

    @cache
    def normalizer(rows, exponent):
        if rows == 0:
            return prod(delay**power / factorial(power)
                        for delay, power in zip(delays, exponent))
        return normalizer(rows - 1, exponent) + sum(
            demands[rows - 1][j] * normalizer(rows, increment(exponent, j, -1))
            for j in range(width) if exponent[j]
        )

    def acquire(exponent):
        if exponent in measured:
            return
        coordinate = next(j for j in range(width) if exponent[j])
        neighbor = increment(exponent, coordinate, -1)
        reply = normalizer(centers, neighbor) / normalizer(centers, exponent)
        measured[exponent] = measured[neighbor] / reply
        degree = sum(exponent)
        remainder = F(0)
        for divisor in product(*(range(power + 1) for power in exponent)):
            if divisor == zero or divisor == exponent:
                continue
            complement = tuple(x - y for x, y in zip(exponent, divisor))
            remainder += sum(divisor) * log_coefficients[divisor] * measured[complement]
        log_coefficients[exponent] = measured[exponent] - remainder / degree
        acquisition_order.append(exponent)

    prefixes = {(): centers}
    start = 1 if known else 2
    for axis in range(width):
        before_stage = len(acquisition_order)
        recovered = {}
        moments = {point: [] for point in prefixes}
        previous_basis = None
        for k in range(start, max(prefixes.values()) + start):
            active = [point for point, count in prefixes.items() if count >= k - start + 1]
            basis = standard_basis(active)
            if previous_basis is not None:
                assert set(basis) <= set(previous_basis)
            if previous_basis is None:
                assert all(beta + (0,) * (width - axis) in measured for beta in basis)
            levels = range(1, k + 1) if previous_basis is None else [k]
            planned = [beta + (j,) + (0,) * (width - axis - 1) for beta in basis for j in levels]
            for exponent in sorted(planned, key=lambda e: (sum(e), e)):
                acquire(exponent)
            right = []
            for beta in basis:
                exponent = beta + (k,) + (0,) * (width - axis - 1)
                degree = sum(exponent)
                value = log_coefficients[exponent] * F(
                    prod(factorial(p) for p in exponent), factorial(degree - 1)
                )
                if degree == 1:
                    assert known
                    value -= delays[axis]
                value -= sum(
                    evaluate(point, beta) * sum(x**k for x in values)
                    for point, values in recovered.items()
                )
                right.append(value)
            matrix = [[evaluate(point, exponent) for point in active] for exponent in basis]
            for point, value in zip(active, eliminate(matrix, right)):
                moments[point].append(value)
                if prefixes[point] == k - start + 1:
                    recovered[point] = finite_inversion_table(
                        prefixes[point], start, alphabet
                    )[tuple(moments[point])]
            previous_basis = basis
        assert len(acquisition_order) - before_stage == centers + (0 if known else len(prefixes))
        prefixes = {
            point + (value,): values.count(value)
            for point, values in recovered.items()
            for value in set(values)
        }

    assert sorted(point for point, count in prefixes.items() for _ in range(count)) == sorted(demands)
    if not known:
        for axis in range(width):
            unit = increment(zero, axis)
            assert log_coefficients[unit] - sum(row[axis] for row in demands) == delays[axis]
    assert len(acquisition_order) <= (1 if known else 2) * width * centers
    if known:
        assert len(acquisition_order) == width * centers
    assert max(map(sum, acquisition_order)) <= centers + (0 if known else 1)
    return len(acquisition_order)


if __name__ == "__main__":
    rng = Random(42)
    alphabet = tuple(map(F, ("0", "1/2", "2", "3")))
    cases = 0
    probes = 0
    for _ in range(40):
        n, m = rng.randint(1, 5), rng.randint(1, 5)
        rows = tuple(tuple(rng.choice(alphabet) for _ in range(m)) for _ in range(n))
        delays = tuple(F(rng.randint(1, 7), 3) for _ in range(m))
        for known in (False, True):
            probes += replay(rows, delays, known, alphabet)
            cases += 1
    print(f"PASS: {cases} exact demand-recovery replays, {probes} exact scalar throughput replies")
