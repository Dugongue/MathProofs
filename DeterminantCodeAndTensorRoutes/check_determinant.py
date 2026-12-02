"""Exact finite-field controls for complementary-minor jets and affine shifts."""

from itertools import combinations
from random import Random


def partial_wedge(subset, replacements):
    wedge = [replacements.get(index, index) for index in subset]
    if len(set(wedge)) < len(subset):
        return None, 0
    inversions = sum(a > b for a, b in combinations(wedge, 2))
    return tuple(sorted(wedge)), (-1) ** inversions


def matrix_unit_control(n, prime):
    subsets = tuple(combinations(range(n), n-2))
    checked = 0
    for source in subsets:
        for target in subsets:
            removed = sorted(set(source)-set(target))
            inserted = sorted(set(target)-set(source))
            entries = {}
            for subset in subsets:
                if not removed:
                    i, j = sorted(set(range(n))-set(source))
                    value = 1 - (i in subset) - (j in subset) + (i in subset and j in subset)
                    result = subset
                elif len(removed) == 1:
                    i, j = removed[0], inserted[0]
                    h = next(index for index in range(n) if index not in source and index != j)
                    result, sign = partial_wedge(subset, {i: j})
                    value = sign * (i in subset) * (h not in subset)
                else:
                    result, sign = partial_wedge(subset, dict(zip(removed, inserted)))
                    value = sign * all(index in subset for index in removed)
                if value % prime:
                    entries[result, subset] = value % prime
            assert set(entries) == {(target, source)}
            assert entries[target, source] in {1, prime-1}
            checked += 1
    return checked


def determinant(matrix, prime):
    a = [list(row) for row in matrix]
    result = 1
    for j in range(len(a)):
        pivot = next((i for i in range(j, len(a)) if a[i][j] % prime), None)
        if pivot is None:
            return 0
        if pivot != j:
            a[pivot], a[j] = a[j], a[pivot]
            result = -result
        value = a[j][j] % prime
        result = result * value % prime
        inv = pow(value, -1, prime)
        for i in range(j+1, len(a)):
            multiple = inv * a[i][j] % prime
            for h in range(j+1, len(a)):
                a[i][h] = (a[i][h] - multiple * a[j][h]) % prime
    return result


def coefficient(a, b, power, prime):
    n = len(a)
    value = 0
    for selected in combinations(range(n), power):
        columns = [b if j in selected else a for j in range(n)]
        term = [[columns[j][i][j] for j in range(n)] for i in range(n)]
        value += determinant(term, prime)
    return value % prime


def minor(matrix, rows, columns, prime):
    return determinant([[matrix[i][j] for j in columns] for i in rows], prime)


def shift_and_laplace_control(n, prime, trials=8):
    rng = Random(497137 + 10*n + prime)
    all_indices = tuple(range(n))
    two_sets = list(combinations(all_indices, 2))
    checked = 0
    for _ in range(trials):
        a = [[rng.randrange(prime) for _ in all_indices] for _ in all_indices]
        b = [[rng.randrange(prime) for _ in all_indices] for _ in all_indices]
        predicted = sum(
            (-1)**(sum(rows)+sum(columns))
            * minor(a, [i for i in all_indices if i not in rows],
                    [j for j in all_indices if j not in columns], prime)
            * minor(b, rows, columns, prime)
            for rows in two_sets for columns in two_sets
        )
        assert coefficient(a, b, 2, prime) == predicted % prime
        for i in all_indices:
            for j in all_indices:
                partial = [[0]*n for _ in all_indices]
                rows = [h for h in all_indices if h != i]
                columns = [h for h in all_indices if h != j]
                for row, column in zip(rows, columns):
                    partial[row][column] = 1
                actual = coefficient(b, partial, n-1, prime)
                assert actual == ((-1)**(i+j)*b[i][j]) % prime
                checked += 1
    return trials, checked


if __name__ == "__main__":
    primes = (2, 3, 5)
    units = sum(matrix_unit_control(n, p) for n in range(2, 9) for p in primes)
    counts = [shift_and_laplace_control(n, p) for n in range(2, 7) for p in primes]
    print(f"{units} exterior matrix units checked over characteristics 2, 3 and 5.")
    print(f"{sum(c[0] for c in counts)} Laplace coefficient checks and "
          f"{sum(c[1] for c in counts)} affine shift coordinate checks passed.")
