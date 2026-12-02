"""Test one-mode refits of term deletions from a Laurent decomposition.

Input is a transcription of Smirnov's Table 6.
"""

import argparse
import json
from fractions import Fraction
from itertools import product
from pathlib import Path

from check_smirnov_table6 import expand, matmul, read_factors


def sparse_add(target, key, coefficient):
    value = target.get(key, 0) + coefficient
    if value:
        target[key] = value
    else:
        target.pop(key, None)


def pair_product(first, second):
    result = {}
    for (i, e, a), (j, f, b) in product(first, second):
        sparse_add(result, (e + f, 9 * i + j), a * b)
    return result


def normalize(column):
    if not column:
        return {}
    first_power = min(power for power, _ in column)
    return {(power - first_power, i): x for (power, i), x in column.items()}


def constant(column):
    return [Fraction(column.get((0, i), 0)) for i in range(81)]


def linear_combination(columns, relation):
    result = {}
    for column, coefficient in zip(columns, relation):
        if coefficient:
            for key, value in column.items():
                sparse_add(result, key, coefficient * value)
    return result


def column_echelon(columns):
    """Return normalized pivot rows and the first dependence, if any."""
    rows = {}
    n = len(columns)
    for j, original in enumerate(columns):
        current = original.copy()
        weights = [Fraction(int(i == j)) for i in range(n)]
        for pivot, (row, row_weights) in rows.items():
            scale = current[pivot]
            if scale:
                current = [x - scale * y for x, y in zip(current, row)]
                weights = [x - scale * y for x, y in zip(weights, row_weights)]
        pivot = next((i for i, x in enumerate(current) if x), None)
        if pivot is None:
            return rows, weights
        scale = current[pivot]
        rows[pivot] = ([x / scale for x in current], [x / scale for x in weights])
    return rows, None


def in_span(vector, rows):
    vector = vector.copy()
    for pivot, (row, _) in rows.items():
        scale = vector[pivot]
        if scale:
            vector = [x - scale * y for x, y in zip(vector, row)]
    return not any(vector)


def saturated_basis(columns):
    """Return the limit basis, wedge order, and refit pole bounds."""
    full_rank = all(columns)
    columns = [normalize(col) for col in columns if col]
    transform = [{(0, i): Fraction(1)} for i in range(len(columns))]
    wedge_order = 0
    while True:
        rows, relation = column_echelon([constant(col) for col in columns])
        if relation is None:
            poles = {}
            for generator in transform:
                for power, i in generator:
                    poles[i] = max(poles.get(i, 0), -power)
            return rows, wedge_order if full_rank else None, max(poles.values(), default=0)
        support = [i for i, coefficient in enumerate(relation) if coefficient]
        replace = max(support, key=lambda i: max(power for power, _ in columns[i]))
        combination = linear_combination(columns, relation)
        assert all(power > 0 for power, _ in combination)
        if combination:
            order = min(power for power, _ in combination)
            wedge_order += order
            columns[replace] = normalize(combination)
            coeffs = linear_combination(transform, relation)
            transform[replace] = {(power - order, i): x for (power, i), x in coeffs.items()}
        else:
            columns.pop(replace)
            transform.pop(replace)
            full_rank = False


def target_coordinates():
    return {(3 * i + j, 3 * j + k, 3 * i + k) for i, j, k in product(range(3), repeat=3)}


def target_slices(free):
    fixed = [i for i in range(3) if i != free]
    slices = [[Fraction(0) for _ in range(81)] for _ in range(9)]
    for term in target_coordinates():
        slices[term[free]][9 * term[fixed[0]] + term[fixed[1]]] = Fraction(1)
    return slices


def combined_rank(rows, extra):
    basis = [row for row, _ in rows.values()]
    for item in extra:
        _, relation = column_echelon(basis + [item])
        if relation is None:
            basis.append(item)
    return len(basis)


def sparse_rank(columns):
    rows = {}
    for column in columns:
        vector = {key: Fraction(value) for key, value in column.items()}
        while vector:
            pivot = min(vector)
            scale = vector[pivot]
            if pivot not in rows:
                rows[pivot] = {key: value / scale for key, value in vector.items()}
                break
            for key, value in rows[pivot].items():
                sparse_add(vector, key, -scale * value)
    return len(rows)


def rank_with_bounded_pole_limits(columns, target, pole_bound):
    """Rank of target slices plus limits attainable using the given pole bound."""
    truncated = [
        {(power - shift, i): v for (power, i), v in normalize(col).items() if power <= shift}
        for col in columns for shift in range(pole_bound + 1)
    ]
    negative_parts = [{key: v for key, v in col.items() if key[0] < 0} for col in truncated]
    target_columns = [{(0, i): v for i, v in enumerate(vector) if v} for vector in target]
    return sparse_rank(truncated + target_columns) - sparse_rank(negative_parts)


def verify_smirnov(terms):
    assert {key: value for key, value in expand(terms).items() if key[0] <= 0} == matmul()


def sparse_factors(terms):
    """Convert output/left/right triples to left/right/output sparse factors."""
    return [
        [
            [(i, power, coefficient) for i, entry in enumerate(factor) for power, coefficient in entry]
            for factor in (left, right, output)
        ]
        for output, left, right in terms
    ]


def controls():
    e0 = {(0, 0): 1}
    e0_plus_te1 = {(0, 0): 1, (1, 1): 1}
    e0_plus_t2e2 = {(0, 0): 1, (2, 2): 1}
    dependent = {(1, 0): 2}
    rows, order, _ = saturated_basis([e0, e0_plus_te1, e0_plus_t2e2, dependent])
    assert len(rows) == 3
    assert set(rows) == {0, 1, 2}
    assert order is None
    rows, order, max_pole = saturated_basis([e0, e0_plus_te1, e0_plus_t2e2])
    assert len(rows) == 3 and order == 3 and max_pole == 2


def profile(terms):
    assert len(terms) == 20
    verify_smirnov(terms)
    terms = sparse_factors(terms)
    print("Verified all pole and constant coefficients of the 20-term scheme.")
    for free in range(3):
        x, y = (i for i in range(3) if i != free)
        dictionary = [pair_product(term[x], term[y]) for term in terms]
        target = target_slices(free)
        full, full_order, full_pole = saturated_basis(dictionary)
        assert all(in_span(vector, full) for vector in target)
        results = []
        for deleted in range(len(dictionary)):
            retained = dictionary[:deleted] + dictionary[deleted + 1 :]
            rows, order, max_pole = saturated_basis(retained)
            missing = [i + 1 for i, vector in enumerate(target) if not in_span(vector, rows)]
            results.append({
                "deleted": deleted + 1,
                "limit_dimension": len(rows),
                "normalized_wedge_order": order,
                "largest_change_of_basis_pole": max_pole,
                "extra_target_dimension": combined_rank(rows, target) - len(rows),
                "target_plus_pole_three_limits": rank_with_bounded_pole_limits(retained, target, 3),
                "missing_slices": missing,
            })
        print(json.dumps({
            "free_mode": free + 1,
            "full_limit_dimension": len(full),
            "full_normalized_wedge_order": full_order,
            "full_largest_change_of_basis_pole": full_pole,
            "deletions": results,
        }))
        assert all(result["missing_slices"] for result in results), "A deletion can be refit."
        assert all(result["limit_dimension"] == 19 for result in results)
        assert all(result["extra_target_dimension"] == 1 for result in results)
        assert all(result["largest_change_of_basis_pole"] == 6 for result in results)
        assert all(result["target_plus_pole_three_limits"] == 20 for result in results)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("dataset", nargs="?", type=Path, default=Path(__file__).with_name("SmirnovTable6.txt"))
    options = parser.parse_args()
    controls()
    profile(read_factors(options.dataset))


if __name__ == "__main__":
    main()
