"""Check dual certificates for the 60 one-factor refits."""

import argparse
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import lcm
from pathlib import Path

from check_smirnov_table6 import read_factors


def pair(first, second):
    terms = Counter()
    for i, j in product(range(9), repeat=2):
        for (a, x), (b, y) in product(first[i], second[j]):
            terms[a + b, 9 * i + j] += x * y
    return {coordinate: value for coordinate, value in terms.items() if value}


def slices(free):
    fixed = [axis for axis in range(3) if axis != free]
    result = [dict() for _ in range(9)]
    for i, j, k in product(range(3), repeat=3):
        term = (3 * i + k, 3 * i + j, 3 * j + k)
        result[term[free]][9 * term[fixed[0]] + term[fixed[1]]] = Fraction(1)
    return result


def add_scaled(row, other, scale):
    for coordinate, value in other.items():
        entry = row.get(coordinate, 0) + scale * value
        if entry:
            row[coordinate] = entry
        else:
            row.pop(coordinate, None)


def equation_basis(generators, degree):
    basis = {}
    for generator in generators:
        equations = defaultdict(dict)
        for (exponent, coordinate), value in generator.items():
            for shift in range(degree + 1):
                equations[exponent + shift][81 * shift + coordinate] = Fraction(value)
        for row in equations.values():
            while row:
                pivot = min(row)
                if pivot in basis:
                    add_scaled(row, basis[pivot], -row[pivot])
                else:
                    divisor = row[pivot]
                    basis[pivot] = {key: value / divisor for key, value in row.items()}
                    break
    return basis


def witness(basis, target):
    reduced = target.copy()
    for pivot in sorted(basis):
        if pivot in reduced:
            add_scaled(reduced, basis[pivot], -reduced[pivot])
    if not reduced:
        return None
    chosen = min(reduced)
    values = {chosen: Fraction(1)}
    for pivot in sorted(basis, reverse=True):
        value = -sum(coefficient * values.get(i, 0)
                     for i, coefficient in basis[pivot].items() if i != pivot)
        if value:
            values[pivot] = value
    return values


def verifies(values, generators, target):
    # Verify the Laurent polynomial pairing independently of elimination.
    for generator in generators:
        result = Counter()
        for index, coefficient in values.items():
            degree, position = divmod(index, 81)
            for (exponent, coordinate), value in generator.items():
                if coordinate == position:
                    result[degree + exponent] += coefficient * value
        if any(result.values()):
            return False
    return bool(sum(coefficient * values.get(coordinate, 0)
                    for coordinate, coefficient in target.items()))


def cases(terms):
    for free in range(3):
        left, right = [axis for axis in range(3) if axis != free]
        pairs = [pair(term[left], term[right]) for term in terms]
        targets = slices(free)
        for deleted in range(20):
            retained = pairs[:deleted] + pairs[deleted + 1 :]
            yield (free + 1, deleted + 1), retained, targets


def generate(terms):
    print("# Free factor (1 output, 2 left, 3 right), deleted term, target slice.")
    print("# After | are triples degree,pair coordinate,integer coefficient.")
    print("# All factor, term, slice and pair coordinate numbers are one-based.")
    for (free, deleted), retained, targets in cases(terms):
        for degree in range(5):
            basis = equation_basis(retained, degree)
            for target_index, target in enumerate(targets, 1):
                values = witness(basis, target)
                if values:
                    assert verifies(values, retained, target)
                    denominator = lcm(*(value.denominator for value in values.values()))
                    cells = []
                    for index, value in sorted(values.items()):
                        power, position = divmod(index, 81)
                        cells.append(f"{power},{position + 1},{int(denominator * value)}")
                    print(f"{free} {deleted} {target_index} | " + " ".join(cells))
                    break
            else:
                continue
            break
        else:
            raise RuntimeError(f"No certificate found for {free}, {deleted}.")


def verify_table(path, terms):
    records = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        case, cells = line.split("|")
        free, deleted, target = map(int, case.split())
        assert 1 <= target <= 9 and (free, deleted) not in records
        values = {}
        for cell in cells.split():
            power, position, coefficient = map(int, cell.split(","))
            assert 0 <= power <= 4 and 1 <= position <= 81 and coefficient
            index = 81 * power + position - 1
            assert index not in values
            values[index] = coefficient
        assert values
        records[free, deleted] = target, values
    degree_counts = Counter()
    for case, retained, targets in cases(terms):
        target, values = records.pop(case)
        assert verifies(values, retained, targets[target - 1]), case
        degree_counts[max(index // 81 for index in values)] += 1
    assert not records
    print("Verified obstruction covectors by degree:", dict(sorted(degree_counts.items())))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--generate", action="store_true", help="regenerate the certificate table")
    options = parser.parse_args()
    terms = read_factors(Path(__file__).with_name("SmirnovTable6.txt"))
    if options.generate:
        generate(terms)
    else:
        verify_table(Path(__file__).with_name("SmirnovDualCertificates.txt"), terms)


if __name__ == "__main__":
    main()
