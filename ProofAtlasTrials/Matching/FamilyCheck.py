"""Finite checks of the simultaneous matching construction, Python 3.10+."""

from itertools import product
from math import prod
from random import Random


ROWS = (7, 9, 4, 12, 3, 5, 0, 8, 1, 11)
COLS = tuple(range(10))


def reserve(labels, used, pattern):
    inv = {v: i for i, v in enumerate(labels)}
    for shift in range(len(labels) - max(pattern)):
        vertices = [inv[x + shift] for x in pattern]
        if used.isdisjoint(vertices):
            used.update(vertices)
            return vertices
    raise AssertionError("no available translation")


choices = list(product((0, 1), repeat=5))


def red(bits):
    return sum(bits) + bits[-1]


def verify(r):
    n = 100 * (r - 1) + 13
    rng = Random(731 * r)
    used_rows, used_cols = set(), set()
    for _ in range(r):
        a, b = (rng.sample(range(n), n) for _ in range(2))
        rows = reserve(a, used_rows, ROWS)
        cols = reserve(b, used_cols, COLS)
        # Factor the smaller of the two adjacent exponents from each
        # row of every switch. The normalized degree is at most five.
        for x in range(6):
            total = 0
            for bits in choices:
                if red(bits) != 3:
                    continue
                weight = (-1) ** sum(bits)
                for i in range(10):
                    j = i ^ bits[i // 2]
                    e = b[cols[j]] - b[cols[i - i % 2]]
                    assert e in (0, 1)
                    weight *= (x + a[rows[i]]) ** e
                total += weight
            assert total == 0
    assert len(used_rows) == len(used_cols) == 10 * r
    assert {red(x) for x in choices} == set(range(7))
    assert sum(red(x) == 3 for x in choices) == 8
    for digits in product(range(7), repeat=r):
        weight = sum(d * 4**i for i, d in enumerate(digits))
        assert (weight == 4**r - 1) == (digits == (3,) * r)
    print("r=%d n=%d passed" % (r, n))


if __name__ == "__main__":
    for r in range(1, 7):
        verify(r)
    assert sum((-1) ** (sum(a) + sum(b)) for a in choices for b in choices
               if red(a) + red(b) == 6) == -84
