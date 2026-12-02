"""Exact cut classification and mixed-star checks for the odd determinant."""

from collections import Counter
from functools import cache
from itertools import combinations, combinations_with_replacement, permutations, product
from random import Random


ORDER = 5
CUTS = tuple(combinations(range(ORDER), 1)) + tuple(combinations(range(ORDER), 2))
ZERO = (0,) * ORDER


def compositions(total, length):
    if length == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for tail in compositions(total - first, length - 1):
            yield (first,) + tail


TRAILING_RELATIONS = tuple(
    tuple((0,) * i + term
          for term in compositions(i + 1, ORDER - i)
          if term[0] != i + 1)
    for i in range(ORDER)
)


def nonzero_entries(coefficients):
    return tuple(sorted((key, value) for key, value in coefficients.items() if value))


@cache
def reduce_monomial(exponents):
    for i, exponent in enumerate(exponents):
        if exponent <= i:
            continue
        reduced = Counter()
        for term in TRAILING_RELATIONS[i]:
            new = list(map(sum, zip(exponents, term)))
            new[i] -= i + 1
            reduced.subtract(dict(reduce_monomial(tuple(new))))
        return nonzero_entries(reduced)
    return ((exponents, 1),)


@cache
def multiply_cut(normal_form, cut_index):
    result = Counter()
    for exponents, coefficient in normal_form:
        for i in CUTS[cut_index]:
            shifted = list(exponents)
            shifted[i] += 1
            for monomial, factor in reduce_monomial(tuple(shifted)):
                result[monomial] += coefficient * factor
    return nonzero_entries(result)


TOP_MONOMIALS = tuple(
    (p, (-1) ** sum(a > b for a, b in combinations(p, 2)))
    for p in permutations(range(ORDER))
)


@cache
def top_test_shift(exponents):
    """Complementary monomials with a nonzero alternating top coefficient."""
    return tuple(
        (tuple(y - x for x, y in zip(exponents, top)), sign)
        for top, sign in TOP_MONOMIALS if all(x <= y for x, y in zip(exponents, top))
    )


def has_nonzero_top_pairing(cut_indices):
    factors = [CUTS[index] for index in cut_indices]
    paired = Counter()
    for term in product(*factors):
        exponents = tuple(term.count(i) for i in range(ORDER))
        for shift, sign in top_test_shift(exponents):
            paired[shift] += sign
    return any(paired.values())


def cut_classification():
    expected = {tuple([i] * 5) for i in range(5)}
    expected.add(tuple(range(5)))
    for i in range(5):
        arms = [j for j, members in enumerate(CUTS) if len(members) == 2 and i in members]
        expected.add(tuple(sorted([i, *arms])))
    sizes = []
    for length in range(1, 6):
        surviving = set()
        checked = 0
        for indices in combinations_with_replacement(range(len(CUTS)), length):
            normal = ((ZERO, 1),)
            for index in indices:
                normal = multiply_cut(normal, index)
            if not normal:
                surviving.add(indices)
            assert bool(normal) == has_nonzero_top_pairing(indices)
            checked += 1
        assert surviving == (expected if length == 5 else set())
        sizes.append((length, checked, len(surviving)))
    return sizes


def determinant(rows, prime):
    rows = [list(row) for row in rows]
    value = 1
    for col in range(len(rows)):
        pivot = next((i for i in range(col, len(rows)) if rows[i][col] % prime), None)
        if pivot is None:
            return 0
        if pivot != col:
            value = -value
            rows[col], rows[pivot] = rows[pivot], rows[col]
        lead = rows[col][col] % prime
        value = value * lead % prime
        inverse = pow(lead, -1, prime)
        for i in range(col + 1, len(rows)):
            ratio = rows[i][col] * inverse % prime
            for j in range(col + 1, len(rows)):
                rows[i][j] = (rows[i][j] - ratio * rows[col][j]) % prime
    return value % prime


def pfaffian(entries, indices, prime):
    if not indices:
        return 1
    first, *rest = indices
    return sum(
        (-1) ** j * entries[first][index] *
        pfaffian(entries, rest[:j] + rest[j + 1:], prime)
        for j, index in enumerate(rest)
    ) % prime


def mixed_star_check(order, prime, trials=16):
    random = Random(14607 + 17 * order + prime)

    def omega(u, v):
        return sum(u[i] * v[i + 1] - u[i + 1] * v[i]
                   for i in range(0, order - 1, 2)) % prime

    rank_five = [
        [(1 if j == i + 1 and i % 2 == 0 else -1 if j == i - 1 and i % 2 == 1 else 0)
         if i < order - 1 and j < order - 1 else int(i == j == order - 1)
         for j in range(order)]
        for i in range(order)
    ]
    assert determinant(rank_five, prime) == 1
    for _ in range(trials):
        vectors = [[random.randrange(prime) for _ in range(order)] for _ in range(order)]
        entries = [[omega(u, v) for v in vectors] + [u[-1]] for u in vectors]
        entries.append([-v[-1] for v in vectors] + [0])
        whole = list(range(order + 1))
        coefficients = [
            (-1) ** (j + 1) * pfaffian(entries, [i for i in whole if i not in (0, j)], prime)
            for j in range(1, order + 1)
        ]
        assert pfaffian(entries, whole, prime) == determinant(vectors, prime)
        factors = [entries[0][j] for j in range(1, order + 1)]
        shear_values = [random.randrange(prime) for _ in range(order - 1)]
        center = vectors[0][-1]
        for j, value in enumerate(shear_values):
            factors[j] += center * value
            coefficients[-1] -= value * coefficients[j]
        assert sum(a * b for a, b in zip(factors, coefficients)) % prime == determinant(vectors, prime)
    return trials


if __name__ == "__main__":
    for length, count, survivors in cut_classification():
        print(f"{length} cuts, {count} exact multisets, {survivors} survivors")
    total = sum(mixed_star_check(n, p) for n in (5, 7, 9) for p in (2, 3, 5))
    print(f"{total} exact Pfaffian and shear checks, with full-rank shear in every tested size and field")
