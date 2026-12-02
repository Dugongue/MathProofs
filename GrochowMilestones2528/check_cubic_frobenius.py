"""Exact characteristic-three checks for the cubic-system conductor proof."""

from collections import defaultdict
from itertools import combinations_with_replacement, product
from math import comb


def sparse_sum(*polynomials):
    result = defaultdict(int)
    for polynomial in polynomials:
        for monomial, coefficient in polynomial.items():
            result[monomial] += coefficient
    return {m: c % 3 for m, c in result.items() if c % 3}


def sparse_mul(left, right, cutoff=None):
    result = defaultdict(int)
    for (m, a), (n, b) in product(left.items(), right.items()):
        power = tuple(x + y for x, y in zip(m, n))
        if cutoff is None or power[0] < cutoff:
            result[power] += a * b
    return {m: c % 3 for m, c in result.items() if c % 3}


def monomial(*powers):
    return {powers: 1}


class Span:
    def __init__(self):
        self.pivots = {}

    def reduce(self, polynomial):
        while polynomial:
            pivot = max(polynomial)
            if pivot not in self.pivots:
                break
            multiple = {m: -polynomial[pivot] * c for m, c in self.pivots[pivot].items()}
            polynomial = sparse_sum(polynomial, multiple)
        return polynomial

    def add(self, polynomial):
        remainder = self.reduce(polynomial)
        if remainder:
            pivot = max(remainder)
            scale = remainder[pivot]
            self.pivots[pivot] = {m: c * scale % 3 for m, c in remainder.items()}

    def contains(self, polynomial):
        return not self.reduce(polynomial)


def compositions(total, parts):
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in compositions(total - first, parts - 1):
            yield (first,) + rest


def check_specialized_projection():
    checked = 0
    for directions, columns in ((1, 1), (1, 3), (2, 1), (2, 2), (3, 1), (3, 2), (4, 1)):
        column_basis = tuple(compositions(2 * directions, directions))
        for exponent_columns in product(column_basis, repeat=columns):
            high = [v // 3 for column in exponent_columns for v in column]
            coefficient = 0
            for eta in product(*(range(h + 1) for h in high)):
                if sum(eta) == 0:
                    continue
                term = (-1) ** (sum(eta) + 1)
                for h, j in zip(high, eta):
                    term *= comb(h, j)
                coefficient += term
            assert coefficient % 3 == int(any(high))
            checked += 1
    return checked


def check_binary_reduction():
    checked = 0
    for p, q, r, s in product(range(3), repeat=4):
        denominator = (1 - q * r) % 3
        if not denominator:
            continue
        l2 = (q * s - p) * pow(denominator, -1, 3)
        l4 = (r * p - s) * pow(denominator, -1, 3)
        row = (-q - p * l2, l2, 1, l4, -r - s * l4)
        complement = ((1, p, q, 0, 0), (0, 1, p, q, 0),
                      (0, r, s, 1, 0), (0, 0, r, s, 1))
        assert all(sum(a * b for a, b in zip(row, column)) % 3 == 0 for column in complement)
        assert row[2] == 1
        checked += 1
    return checked


def check_binary_ideal():
    u, v, r, s = (monomial(*(int(i == j) for i in range(4))) for j in range(4))
    double = lambda poly: {m: 2 * c % 3 for m, c in poly.items()}
    quadratics = ((u, double(v), {}), ({}, double(u), v),
                  (r, double(s), {}), ({}, double(r), s))
    exact_products = Span()
    for first, second in combinations_with_replacement(quadratics, 2):
        exact_products.add(sparse_sum(*(sparse_mul(a, b) for a, b in zip(first, reversed(second)))))
    displayed_generators = [sparse_mul(x, y) for x, y in
                            ((u, u), (v, v), (r, r), (s, s), (u, v), (u, r), (v, s), (r, s))]
    displayed_generators.append(sparse_sum(sparse_mul(u, s), sparse_mul(v, r)))
    assert all(exact_products.contains(g) for g in displayed_generators)
    assert len(exact_products.pivots) == len(displayed_generators) == 9
    triple_span = Span()
    for variable, generator in product((u, v, r, s), displayed_generators):
        triple_span.add(sparse_mul(variable, generator))
    assert all(triple_span.contains(monomial(*powers)) for powers in compositions(3, 4))


def exact_example_generators():
    c, a, b, z, w, y = (monomial(*(int(i == j) for i in range(6))) for j in range(6))
    z_shift = sparse_sum(z, sparse_mul(a, y))
    w_shift = sparse_sum(w, sparse_mul(b, y))
    z_square = sparse_mul(z_shift, z_shift)
    first = sparse_sum(sparse_mul(z_square, z_shift),
                       sparse_mul(c, sparse_mul(z_square, w_shift)))
    second = sparse_mul(sparse_mul(w_shift, w_shift), w_shift)
    results = defaultdict(list)
    for component in (first, second):
        coefficient_polys = defaultdict(dict)
        for monomial_exponents, value in component.items():
            if monomial_exponents[-1]:
                coefficient_polys[monomial_exponents[3:]][monomial_exponents[:3]] = value
        for external_powers, poly in coefficient_polys.items():
            results[external_powers[-1]].append(poly)
    return results


def check_example_family(cutoff=6):
    generators = exact_example_generators()
    products_by_degree = [[monomial(0, 0, 0)]]
    for total in range(1, 5):
        products_by_degree.append([
            sparse_mul(gen, previous, cutoff)
            for degree in range(1, min(3, total) + 1)
            for gen in generators[degree]
            for previous in products_by_degree[total - degree]
        ])

    def image_span(degree):
        span = Span()
        for poly, c_power in product(products_by_degree[degree], range(cutoff)):
            span.add(sparse_mul(poly, monomial(c_power, 0, 0), cutoff))
        return span

    top = image_span(4)
    assert [top.contains(monomial(i, 2, 2)) for i in range(cutoff)] == [
        i >= 2 for i in range(cutoff)
    ]
    cubic = image_span(3)
    assert not cubic.contains(monomial(0, 3, 0))
    assert cubic.contains(monomial(2, 3, 0))


if __name__ == '__main__':
    specialized = check_specialized_projection()
    reductions = check_binary_reduction()
    check_binary_ideal()
    check_example_family()
    print(f'Checked {specialized} specialized monomials and {reductions} binary reductions.')
    print('Checked the binary quadratic ideal and exact one-parameter truncated conductor thresholds.')
