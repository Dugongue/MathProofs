"""Check Smirnov's Table 6 Laurent identity over the integers."""

from collections import Counter
from itertools import product
from pathlib import Path
import re


TERM = re.compile(r"([+-]?)(\d*)(x(?:\^(-?\d+))?)?")


def monomials(expression):
    if expression == "0":
        return ()
    terms = []
    cursor = 0
    while cursor < len(expression):
        match = TERM.match(expression, cursor)
        if match.end() == cursor:
            raise ValueError(expression)
        sign, magnitude, variable, power = match.groups()
        if not (magnitude or variable):
            raise ValueError(expression)
        coefficient = int(magnitude or "1") * (-1 if sign == "-" else 1)
        exponent = int(power or "1") if variable else 0
        terms.append((exponent, coefficient))
        cursor = match.end()
    return tuple(terms)


def read_factors(path):
    rows = [
        line.split("|")
        for line in path.read_text(encoding="utf-8").splitlines()
        if line.strip() and not line.startswith("#")
    ]
    assert len(rows) == 60 and all(len(row) == 3 for row in rows)
    triples = []
    for start in range(0, len(rows), 3):
        block = rows[start : start + 3]
        factors = tuple(
            tuple(monomials(entry) for row in block for entry in row[column].split())
            for column in range(3)
        )
        assert all(len(factor) == 9 for factor in factors)
        triples.append(factors)
    return triples


def expand(triples):
    result = Counter()
    for triple in triples:
        sparse = [
            [(coordinate, exponent, coeff) for coordinate, p in enumerate(factor)
             for exponent, coeff in p]
            for factor in triple
        ]
        for (c, e, x), (a, f, y), (b, g, z) in product(*sparse):
            result[e + f + g, c, a, b] += x * y * z
    return {position: value for position, value in result.items() if value != 0}


def matmul():
    return {
        (0, 3 * i + k, 3 * i + j, 3 * j + k): 1
        for i, j, k in product(range(3), repeat=3)
    }


def main():
    path = Path(__file__).with_name("SmirnovTable6.txt")
    packed = expand(read_factors(path))
    low = {key: value for key, value in packed.items() if key[0] <= 0}
    expected = matmul()
    if low != expected:
        bad = sorted(key for key in set(low) | set(expected)
                     if low.get(key, 0) != expected.get(key, 0))
        raise AssertionError([(key, low.get(key, 0), expected.get(key, 0)) for key in bad])
    histogram = Counter(key[0] for key in packed)
    print("Exact Smirnov rank-20 identity verified.")
    print("Nonzero entries by Laurent exponent:", dict(sorted(histogram.items())))


if __name__ == "__main__":
    main()
