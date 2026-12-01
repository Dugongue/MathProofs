"""Enumerate literal row and column factors on small sparse binary matrices."""

from functools import lru_cache
from itertools import combinations, product
from math import comb
from random import Random


def observations(matrix):
    active = {i for column in matrix for i, target in column if target == 1}
    arcs = set()
    for column in matrix:
        if len(column) != 2:
            continue
        (i, a), (j, b) = column
        if a != b and i in active and j in active:
            arcs.add((i, j) if a == 1 else (j, i))
    return active, arcs


def colorable(active, arcs, colors):
    vertices = sorted(active)
    for coloring in product(range(colors), repeat=len(vertices)):
        at = dict(zip(vertices, coloring))
        if all(at[i] != at[j] for i, j in arcs):
            return True
    return False


@lru_cache(maxsize=None)
def vector_space(width, modulus):
    factor_alphabet = range(modulus) if modulus else range(2)
    return tuple(product(factor_alphabet, repeat=width))


@lru_cache(maxsize=None)
def column_admits(rows, values, width, modulus):
    for column in vector_space(width, modulus):
        dots = tuple(sum(a * b for a, b in zip(row, column)) for row in rows)
        if modulus:
            dots = tuple(dot % modulus for dot in dots)
        if dots == values:
            return True
    return False


def literal_factorization(matrix, width, modulus):
    active, _ = observations(matrix)
    vertices = sorted(active)
    zero = (0,) * width
    nonzero = vector_space(width, modulus)[1:]
    for assignment in product(nonzero, repeat=len(vertices)):
        rows = dict(zip(vertices, assignment))
        if all(column_admits(tuple(rows.get(i, zero) for i, _ in column),
                            tuple(target for _, target in column), width, modulus)
               for column in matrix):
            return True
    return False


def nonnegative_model(active, arcs, width):
    vertices = sorted(active)
    for assignment in product(range(1, 1 << width), repeat=len(vertices)):
        sets = dict(zip(vertices, assignment))
        if all(sets[i] & ~sets[j] for i, j in arcs):
            return True
    return False


def check_modular(matrix, modulus, residue_size):
    active, arcs = observations(matrix)
    for width in (1, 2):
        colors = (residue_size ** width - 1) // (residue_size - 1)
        assert literal_factorization(matrix, width, modulus) == colorable(active, arcs, colors)


def main():
    patterns = [tuple(zip(rows, labels)) for count in range(3)
                for rows in combinations(range(3), count)
                for labels in product(range(2), repeat=count)]
    for matrix in product(patterns, repeat=3):
        active, arcs = observations(matrix)
        check_modular(matrix, 2, 2)
        for width in (1, 2):
            assert literal_factorization(matrix, width, None) == nonnegative_model(active, arcs, width)
        incoming = {j for _, j in arcs}
        induced = {(i, j) for i, j in arcs if i in incoming}
        assert nonnegative_model(active, arcs, 2) == colorable(incoming, induced, 2)

    rng = Random(20261201)
    for modulus, residue_size in ((3, 3), (4, 2), (6, 2)):
        for _ in range(120):
            check_modular(rng.choices(patterns, k=4), modulus, residue_size)

    def paired_clique(size):
        return [((i, 1),) for i in range(size)] + [tuple(zip((i, j), labels))
                for i, j in combinations(range(size), 2) for labels in ((1, 0), (0, 1))]

    assert literal_factorization(paired_clique(3), 2, 2)
    assert not literal_factorization(paired_clique(3), 2, None)
    assert literal_factorization(paired_clique(3), 3, None)
    assert not literal_factorization(paired_clique(4), 2, 2)
    assert not literal_factorization(paired_clique(4), 2, 4)
    assert literal_factorization(paired_clique(4), 2, 3)
    assert not literal_factorization(paired_clique(5), 2, 3)

    print('Checked 6,859 matrices over F2 and for exact arithmetic with nonnegative binary factors.')
    print('Checked 360 further matrices modulo 3, 4 and 6 against their projective palettes.')
    for signed_width in range(2, 9):
        clique = 2 ** signed_width - 1
        nonnegative_width = next(r for r in range(1, 2 * signed_width + 1) if comb(r, r // 2) >= clique)
        print(f'K_{clique}: signed {signed_width}; nonnegative and Boolean {nonnegative_width}')


if __name__ == '__main__':
    main()
