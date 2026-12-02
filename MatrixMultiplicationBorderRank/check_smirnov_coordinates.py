"""Check the finite support data in the coordinate-support lower bound."""

from itertools import product
from pathlib import Path

from check_smirnov_table6 import read_factors


def labels(terms, coordinate):
    return {
        index for index, factors in enumerate(terms, 1)
        if all(factor[position - 1] for factor, position in zip(factors, coordinate))
    }


def main():
    terms = read_factors(Path(__file__).with_name("SmirnovTable6.txt"))
    target = {
        (3 * i + k + 1, 3 * i + j + 1, 3 * j + k + 1)
        for i, j, k in product(range(3), repeat=3)
    }
    compulsory = {
        1: (2, 1, 2), 2: (3, 3, 9), 3: (9, 8, 6), 5: (2, 3, 8),
        6: (9, 7, 3), 8: (3, 1, 3), 9: (5, 5, 5), 10: (8, 8, 5),
        11: (6, 4, 3), 12: (3, 2, 6), 14: (1, 3, 7), 15: (8, 9, 8),
        16: (2, 2, 5), 17: (8, 7, 2), 18: (6, 6, 9), 19: (5, 6, 8),
        20: (5, 4, 2),
    }
    assert set(compulsory) == set(range(1, 21)) - {4, 7, 13}
    for term, coordinate in compulsory.items():
        assert coordinate in target and labels(terms, coordinate) == {term}

    for i, left in enumerate((1, 2)):
        for j, right in enumerate((1, 4)):
            coord = (1, left, right)
            assert (coord in target) == (i == j)
            assert labels(terms, coord) == {4, 7}

    coordinates = {
        (3, 5, 4): (0, {3}), (4, 5, 4): (1, {3}),
        (9, 5, 4): (0, {3}), (9, 8, 6): (1, {3}),
        (4, 2, 6): (0, {12}), (3, 2, 6): (1, {12}),
        (4, 8, 6): (0, {3, 12}), (3, 8, 6): (0, {3, 12}),
    }
    for coordinate, (target_value, support) in coordinates.items():
        assert int(coordinate in target) == target_value
        assert labels(terms, coordinate) - {13} == support
    print("Verified the support of the 17 compulsory labels, the rank-two slice,")
    print("and every coordinate in the polynomial separating equation.")


if __name__ == "__main__":
    main()
