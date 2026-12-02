"""Exact controls for the mod-two obstruction and component counting."""

from itertools import permutations, product
from math import factorial
from random import Random


def closure(seed, multiply):
    result = {0, *seed}
    while True:
        grown = result | {multiply(a, b) for a in result for b in result}
        if grown == result:
            return result
        result = grown


def character_control(order, multiply):
    inverses = [next(b for b in range(order) if multiply(a, b) == 0)
                for a in range(order)]
    phi = closure(
        {multiply(a, a) for a in range(order)}
        | {multiply(multiply(inverses[a], inverses[b]), multiply(a, b))
           for a in range(order) for b in range(order)},
        multiply,
    )
    elementary_center = [a for a in range(order) if multiply(a, a) == 0
                         and all(multiply(a, b) == multiply(b, a) for b in range(order))]
    chars = []
    for bits in product((0, 1), repeat=order - 1):
        values = (0, *bits)
        if all(values[multiply(a, b)] == values[a] ^ values[b]
               for a in range(order) for b in range(order)):
            chars.append(values)

    checks = 0
    masks = {frozenset(closure((a for i, a in enumerate(elementary_center)
                               if (mask >> i) & 1), multiply))
             for mask in range(1 << len(elementary_center))}
    for subgroup in masks:
        elements = sorted(subgroup)
        lookup = {a: i for i, a in enumerate(elements)}
        observed = {tuple(char[a] for a in elements) for char in chars}
        for values in product((0, 1), repeat=len(elements)):
            if any(values[lookup[multiply(a, b)]] != values[lookup[a]] ^ values[lookup[b]]
                   for a in elements for b in elements):
                continue
            assert (values in observed) == all(values[lookup[a]] == 0 for a in subgroup & phi)
            checks += 1
    return checks


def abelian_eight(a, b):
    return ((a + b) & 3) | ((a ^ b) & 4)


def dihedral(a, b):
    return (((a & 3) + (-1 if a & 4 else 1) * (b & 3)) & 3) | ((a ^ b) & 4)


def quaternion(a, b):
    i, j = a & 3, b & 3
    flipped = i == j != 0 or (i, j) in ((2, 1), (3, 2), (1, 3))
    return (i ^ j) | (((a ^ b) & 4) ^ (4 if flipped else 0))


def binary_rank(columns):
    basis = {}
    for column in columns:
        while column:
            pivot = column.bit_length()
            if pivot not in basis:
                basis[pivot] = column
                break
            column ^= basis[pivot]
    return len(basis)


def syndrome_count(left, right):
    size = len(left)
    if all(v == 0 for v in left) or all(v == 0 for v in right):
        return factorial(size)
    count = 0
    width = max(right).bit_length()
    for target_order in permutations(right):
        syndrome = 0
        for source, target in zip(left, target_order):
            for i in range(source.bit_length()):
                if (source >> i) & 1:
                    syndrome ^= target << (width * i)
        count += syndrome == 0
    return count


def rectangle_count(left_parts, right_parts):
    left_degree, right_degree = len(left_parts), len(right_parts)
    left_splits = product(*(tuple(product(range(right_degree), repeat=len(part)))
                           for part in left_parts))
    right_splits = tuple(product(*(tuple(product(range(left_degree), repeat=len(part)))
                                   for part in right_parts)))
    count = 0
    for left_colors in left_splits:
        for right_colors in right_splits:
            weight = 1
            for i, left in enumerate(left_parts):
                for j, right in enumerate(right_parts):
                    local_left = [v for v, c in zip(left, left_colors[i]) if c == j]
                    local_right = [v for v, c in zip(right, right_colors[j]) if c == i]
                    if (len(local_left) != len(local_right)
                        or binary_rank(local_left) + binary_rank(local_right) > len(local_left)):
                        weight = 0
                        break
                    weight *= syndrome_count(local_left, local_right)
                if weight == 0:
                    break
            count += weight
    return count


def random_rectangles():
    rng = Random(5678)
    for _ in range(200):
        n = rng.randrange(1, 7)

        def split_blocks():
            cut = rng.randrange(n + 1)
            return ([rng.randrange(4) for _ in range(cut)],
                    [rng.randrange(4) << 2 for _ in range(n - cut)])

        left = split_blocks()
        right = split_blocks()
        assert rectangle_count(left, right) == syndrome_count(sum(left, []), sum(right, []))


def complete_bipartite_example():
    incidence = [(1 << i) ^ (1 << j) for i in range(3) for j in range(3, 6)]
    zeros = [0] * 9
    single_check = [64] * 6 + [0] * 3
    for mask in range(1, 1 << 9):
        subset = [v for i, v in enumerate(incidence) if (mask >> i) & 1]
        assert 2 * binary_rank(subset) > len(subset)
    assert syndrome_count(incidence, zeros) == factorial(9)
    # The six-edge even subsets are the complements of the six perfect matchings.
    assert syndrome_count(incidence, single_check) == 6 * factorial(6) * factorial(3)


def count_lift_labels(edges, target_size, prime, dimension):
    zero = (0,) * dimension
    full = (1 << target_size) - 1
    states = {(0, zero): 1}
    for options in edges:
        following = states.copy()
        for (used, total), weight in states.items():
            for j, labels in enumerate(options):
                if (used >> j) & 1:
                    continue
                for label in labels:
                    new_total = tuple((s + t) % prime for s, t in zip(total, label))
                    key = used | (1 << j), new_total
                    following[key] = following.get(key, 0) + weight
        states = following
    return states.get((full, zero), 0)


def lift_label_control():
    rng = Random(616)
    for _ in range(150):
        prime = rng.choice((2, 3, 5))
        source_size = rng.randrange(6)
        target_size = rng.randrange(5)
        dimension = rng.randrange(4)
        edges = [[tuple(tuple(rng.randrange(prime) for _ in range(dimension))
                        for _ in range(rng.randrange(4))) for _ in range(target_size)]
                 for _ in range(source_size)]
        expected = 0
        for injection in permutations(range(source_size), target_size):
            for chosen in product(*(edges[i][j] for j, i in enumerate(injection))):
                total = [sum(part[c] for part in chosen) % prime for c in range(dimension)]
                expected += not any(total)
        assert count_lift_labels(edges, target_size, prime, dimension) == expected


if __name__ == "__main__":
    checks = sum(character_control(8, operation)
                 for operation in (abelian_eight, dihedral, quaternion))
    random_rectangles()
    complete_bipartite_example()
    lift_label_control()
    print(f"{checks} central character restriction checks, 200 rectangle count comparisons, "
          "the complete bipartite cubic example, and 150 lift-label comparisons passed.")
