"""Exact rank search for the binary product of length 3 and length n.

For each slice support profile, enumerate subspaces of possible output vectors.
The search is standalone and uses only the Python standard library.
"""

from itertools import combinations, combinations_with_replacement
from sys import argv


def parity(number):
    return number.bit_count() % 2


def polynomial_product(left, right):
    output = 0
    while left:
        bit = left & -left
        output ^= right << (bit.bit_length() - 1)
        left ^= bit
    return output


def span_basis(vectors):
    basis = {}
    for vector in vectors:
        while vector:
            pivot = vector.bit_length() - 1
            if pivot not in basis:
                basis[pivot] = vector
                break
            vector ^= basis[pivot]
    return basis


def contained(vector, basis):
    while vector:
        pivot = vector.bit_length() - 1
        if pivot not in basis:
            return False
        vector ^= basis[pivot]
    return True


def subspace_bases(allowed, dimension):
    """Dimension-at-most suffices: unused gates can have zero right factors."""
    dimension = min(dimension, len(allowed).bit_length() - 1)
    seen = set()
    for generators in combinations(sorted(allowed - {0}), dimension):
        space = {0}
        for generator in generators:
            if generator in space:
                break
            space.update({vector ^ generator for vector in space})
        else:
            frozen = frozenset(space)
            if frozen not in seen:
                seen.add(frozen)
                yield generators


def pack(first_factor, output, output_size):
    return sum(output << (index * output_size)
               for index in range(3) if (first_factor >> index) & 1)


def right_factors(length, terms):
    output_size = length + 2
    system = {0: 0}
    for index, (u, c) in enumerate(terms):
        packed = pack(u, c, output_size)
        system.update({vector ^ packed: solution ^ (1 << index)
                       for vector, solution in system.items()})
    masks = [0] * len(terms)
    for b in range(length):
        target = sum(1 << (i * output_size + i + b) for i in range(3))
        relation = system[target]
        for j in range(len(terms)):
            masks[j] |= ((relation >> j) & 1) << b
    return [(u, v, c) for (u, c), v in zip(terms, masks)]


def search(length, rank):
    excess = 4 * rank - 7 * length
    if excess < 0:
        return None, 0, 0
    directions = range(1, 8)
    output_size = length + 2
    image = {a: {polynomial_product(a, b) for b in range(1 << length)}
             for a in directions}
    targets = [sum(1 << (index * output_size + index + b) for index in range(3))
               for b in range(length)]
    profiles = leaves = 0
    for extra in combinations_with_replacement(directions, excess):
        weights = {a: length + extra.count(a) for a in directions}
        counts = {}
        for u in directions:
            numerator = sum((2 * parity(a & u) - 1) * weights[a] for a in directions)
            if numerator < 0 or numerator % 4:
                break
            counts[u] = numerator // 4
        if len(counts) != 7:
            continue
        assert sum(counts.values()) == rank
        profiles += 1
        groups = []
        for u in directions:
            saturated = [a for a in directions if weights[a] == length and parity(a & u)]
            choices = set.intersection(*(image[a] for a in saturated)) if saturated else set(range(1 << output_size))
            if len(choices) < (1 << counts[u]) and saturated:
                break
            groups.append(list(subspace_bases(choices, counts[u])))
        if len(groups) != 7:
            continue
        order = sorted(directions, key=lambda u: len(groups[u - 1]))

        def go(terms, depth, slice_bases):
            nonlocal leaves
            if depth == len(order):
                leaves += 1
                span = span_basis(pack(u, c, output_size) for u, c in terms)
                if all(contained(target, span) for target in targets):
                    return terms
                return None
            u = order[depth]
            for vectors in groups[u - 1]:
                next_bases = slice_bases.copy()
                for a, basis in slice_bases.items():
                    if parity(a & u):
                        extended = span_basis([*basis.values(), *vectors])
                        if len(extended) != len(basis) + len(vectors):
                            break
                        next_bases[a] = extended
                else:
                    result = go(terms + [(u, c) for c in vectors], depth + 1, next_bases)
                    if result is not None:
                        return result
            return None

        found = go([], 0, {a: {} for a in directions if weights[a] == length})
        if found is not None:
            return found, profiles, leaves
    return None, profiles, leaves


if __name__ == "__main__":
    n, r = map(int, argv[1:])
    result, profiles_tested, subspaces_tested = search(n, r)
    print(f"length={n} rank={r} profiles={profiles_tested} combinations={subspaces_tested}")
    print(right_factors(n, result) if result is not None else "no decomposition")
