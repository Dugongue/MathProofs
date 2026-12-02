"""Exact controls for the projected and full even-dimensional wedge maps."""

from itertools import combinations, combinations_with_replacement
from math import comb


class Field:
    def __init__(self, order, modulus=None):
        self.order = order
        self.modulus = modulus
        self.characteristic = order if modulus is None else 2
        self.sums = [[self.add(a, b) for b in range(order)] for a in range(order)]
        self.products = [[self.mul(a, b) for b in range(order)] for a in range(order)]
        self.inverse = {
            a: next(b for b in range(1, order) if self.products[a][b] == 1)
            for a in range(1, order)
        }

    def add(self, a, b):
        return (a + b) % self.order if self.modulus is None else a ^ b

    def mul(self, a, b):
        if self.modulus is None:
            return a * b % self.order
        result = 0
        while b:
            if b & 1:
                result ^= a
            b >>= 1
            a <<= 1
            if a & self.order:
                a ^= self.modulus
        return result

    def power(self, a, exponent):
        result = 1
        for _ in range(exponent):
            result = self.products[result][a]
        return result

    def integer(self, value):
        return value % self.characteristic


def koszul_rows(field, n, a):
    p = n // 2 - 1
    indices = {items: i for i, items in enumerate(combinations(range(a), p))}
    for subset in combinations(range(a), p + 1):
        for derivative in (0, 1):
            for coordinate in range(p + 1):
                row = {}
                for position, node in enumerate(subset):
                    omitted = subset[:position] + subset[position + 1 :]
                    sign = (-1) ** position
                    for degree in range(derivative, n):
                        coefficient = sign * (degree if derivative else 1)
                        value = field.mul(
                            field.integer(coefficient),
                            field.power(node, coordinate + degree - derivative),
                        )
                        if value:
                            row[indices[omitted] * n + degree] = value
                yield row


def rank(field, rows):
    pivots = {}
    add, product = field.sums, field.products
    for row in rows:
        while row:
            column = min(row)
            value = row[column]
            if column not in pivots:
                scale = field.inverse[value]
                pivots[column] = {j: product[scale][v] for j, v in row.items()}
                break
            scaled = product[field.mul(value, field.integer(-1))]
            for j, v in pivots[column].items():
                updated = add[row.get(j, 0)][scaled[v]]
                if updated:
                    row[j] = updated
                elif j in row:
                    del row[j]
    return len(pivots)


def verify_dimensions(max_n):
    checked = 0
    for n in range(2, max_n + 1, 2):
        pairs = [(a, p) for a in range(1, n + 1) for p in range(a)]
        for ((a, p), (b, q), (c, r)) in combinations_with_replacement(pairs, 3):
            denominator = max((a - p) * (b - q) * (c - r), (p + 1) * (q + 1) * (r + 1))
            assert a * b * c <= (2 * n - 2) * denominator
            checked += 1
    return checked


def main():
    fields = [Field(2), Field(3), Field(4, 0b111), Field(5), Field(7), Field(8, 0b1011), Field(11)]
    cases = 0
    for field in fields:
        for n in range(2, 9, 2):
            for a in (n - 1, n):
                if a > field.order:
                    continue
                p = n // 2 - 1
                found = rank(field, koszul_rows(field, n, a))
                assert found == n * comb(a, p)
                simple_rank = comb(a - 1, p)
                if a == n - 1:
                    assert found == (2 * n - 2) * simple_rank
                else:
                    assert found * (n + 2) == 2 * n * n * simple_rank
                cases += 1
    print(f"{cases} explicit matrix rank checks over seven finite fields")
    print(f"{verify_dimensions(18)} exact exterior dimension checks through n=18")


if __name__ == "__main__":
    main()
