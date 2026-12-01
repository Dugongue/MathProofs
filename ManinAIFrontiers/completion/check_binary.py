import sys
from itertools import combinations, product
from random import Random

sys.dont_write_bytecode = True

from check import determinant, double_coset, inverse, multiply, unipotent


IDENTITY = ((1, 0), (0, 1))
ROTATION = ((0, -1), (1, 0))


def generators(matrix):
    powers = []
    while matrix[1][0]:
        divisor = matrix[1][0]
        quotient = (matrix[0][0] + abs(divisor) // 2) // abs(divisor)
        if divisor < 0:
            quotient = -quotient
        matrix = multiply(ROTATION, multiply(unipotent(-quotient), matrix))
        powers.extend((('T', quotient), ('S', -1)))
    sign = matrix[0][0]
    if sign == -1:
        powers.append(('S', 2))
    powers.append(('T', sign * matrix[0][1]))
    return powers


def matrix_of_powers(powers):
    result = IDENTITY
    for generator, exponent in powers:
        value = unipotent(exponent)
        if generator == 'S':
            value = IDENTITY
            for _ in range(exponent % 4):
                value = multiply(value, ROTATION)
        result = multiply(result, value)
    return result


def forest_labels(size, edges):
    neighbors = [[] for _ in range(size)]
    for index, (source, target, transfer) in enumerate(edges):
        neighbors[source].append((target, transfer, index))
        neighbors[target].append((source, inverse(transfer), index))
    labels = {}
    tree_edges = set()
    for root in range(size):
        if root in labels:
            continue
        labels[root] = IDENTITY
        stack = [root]
        while stack:
            source = stack.pop()
            for target, transfer, index in neighbors[source]:
                if target in labels:
                    continue
                labels[target] = multiply(labels[source], transfer)
                tree_edges.add(index)
                stack.append(target)
    loops = [
        multiply(multiply(labels[source], transfer), inverse(labels[target]))
        for index, (source, target, transfer) in enumerate(edges)
        if index not in tree_edges
    ]
    return labels, loops


def separated_loop_word(loops):
    normal = []
    syllables = [part for loop in loops for part in (("z", 1), ("G", loop))]
    syllables.append(("z", -len(loops)))
    for factor, value in syllables:
        neutral = 0 if factor == "z" else IDENTITY
        if value == neutral:
            continue
        if normal and normal[-1][0] == factor:
            _, previous = normal.pop()
            value = previous + value if factor == "z" else multiply(previous, value)
        if value != neutral:
            normal.append((factor, value))
    return normal


def rank_two_from_rank_one(data, a, b):
    result = [[x * y for y in b] for x in a]
    blanks = [(i, j) for i, row in enumerate(data) for j, value in enumerate(row) if value is None]
    rows = {i for i, value in enumerate(a) if value}
    cols = {j for j, value in enumerate(b) if value}
    if not rows or not cols:
        for (i, j), (k, l) in combinations(blanks, 2):
            if i != k and j != l:
                result[i][j] = result[k][l] = 1
                return result
        return None

    for i, j in blanks:
        if rows != {i} and cols != {j}:
            result[i][j] += 1
            return result
    if len(rows) == len(cols) == 1:
        i = next(iter(rows))
        j = next(iter(cols))
        j_other = next((l for k, l in blanks if k == i and l != j), None)
        i_other = next((k for k, l in blanks if l == j and k != i), None)
        if i_other is not None and j_other is not None:
            result[i][j_other] = result[i_other][j] = 1
            return result
    return None


def main():
    for k in (-1, 1):
        d = k * (2 ** 256 + 7)
        matrix = ((1, 0), (d, 1))
        assert matrix_of_powers(generators(matrix)) == matrix

    rng = Random(762891)
    for _ in range(250):
        matrices = [IDENTITY] * 7
        for i in range(7):
            matrices[i] = matrix_of_powers([('T', rng.randrange(-90, 91)), ('S', 1), ('T', rng.randrange(-90, 91))])
            assert matrix_of_powers(generators(matrices[i])) == matrices[i]
        edges = []
        prescribed = []
        for a, b in combinations(range(7), 2):
            if rng.randrange(3) == 0:
                transfer = multiply(inverse(matrices[a]), matrices[b])
                p, representative, q = double_coset(transfer)
                edges.append((a, b, multiply(multiply(unipotent(p), representative), unipotent(q))))
                prescribed.append((a, b, transfer[1][0]))
        labels, loops = forest_labels(7, edges)
        assert not separated_loop_word(loops)
        for a, b, target in prescribed:
            assert multiply(inverse(labels[a]), labels[b])[1][0] == target

    for loops in product((IDENTITY, unipotent(1), unipotent(-1)), repeat=6):
        assert (not separated_loop_word(loops)) == all(loop == IDENTITY for loop in loops)

    cases = 0
    for a0, a1, b0, b1 in product((-1, 0, 1), repeat=4):
        a, b = (a0, a1), (b0, b1)
        for mask in product((False, True), repeat=4):
            flat = [a[i] * b[j] if mask[2 * i + j] else None for i, j in product(range(2), repeat=2)]
            matrix = [flat[:2], flat[2:]]
            choices = product(*[(x,) if x is not None else (0, 1) for x in flat])
            exact = any(determinant(x[:2], x[2:]) != 0 for x in choices)
            result = rank_two_from_rank_one(matrix, a, b)
            assert (result is not None) == exact
            if result is not None:
                assert determinant(*result) != 0
                assert all(matrix[i][j] in (None, result[i][j]) for i, j in product(range(2), repeat=2))
            cases += 1

    print("Reconstructed 250 group-transfer systems and replayed two 257-bit determinant constants.")
    print("Checked all 729 separation controls with six loop coefficients each.")
    print(f"Compared the exact-rank alternatives with exhaustive completions on {cases} rank-one controls.")


if __name__ == "__main__":
    main()
