"""Exhaustive small controls for the matching and signed subdivision results."""

from fractions import Fraction
from functools import cache
from itertools import combinations, product
from math import comb
from random import Random


def adjacency(n, edges):
    out = [0] * n
    for i, j in edges:
        out[i] |= 1 << j
        out[j] |= 1 << i
    return out


def matching_counts(adj, available=None):
    @cache
    def visit(vertices):
        if not vertices:
            return (1,)
        v = vertices & -vertices
        left = vertices ^ v
        answer = list(visit(left))
        answer += [0] * (vertices.bit_count() // 2 + 1 - len(answer))
        neighbors = adj[v.bit_length() - 1] & left
        while neighbors:
            u = neighbors & -neighbors
            neighbors ^= u
            for k, count in enumerate(visit(left ^ u), 1):
                answer[k] += count
        return tuple(answer)

    return visit((1 << len(adj)) - 1 if available is None else available)


def fractional_perfect(adj):
    # Check independent feasibility using an integral matching between two
    # copies of the vertex set. Its permutation matrix symmetrizes to a
    # fractional perfect matching. Conversely Hall follows from the weights.
    right = [-1] * len(adj)

    def augment(v, seen):
        for w in range(len(adj)):
            if adj[v] >> w & 1 and w not in seen:
                seen.add(w)
                if right[w] < 0 or augment(right[w], seen):
                    right[w] = v
                    return True
        return False

    return all(augment(v, set()) for v in range(len(adj)))


def components(adj):
    left = set(range(len(adj)))
    result = []
    while left:
        block = [left.pop()]
        for v in block:
            for w in tuple(left):
                if adj[v] >> w & 1:
                    left.remove(w)
                    block.append(w)
        result.append(block)
    return result


def expected_coefficients(n, d):
    p = n - 3*d
    return [
        sum(comb(p, k-j) * comb(2*d, j) * 3**j
            for j in range(2*d+1) if 0 <= k-j <= p)
        for k in range(n+1)
    ]


def exhaust_graphs():
    tested = 0
    for n in range(1, 4):
        universe = list(combinations(range(2*n), 2))
        for mask in range(1 << len(universe)):
            adj = adjacency(2*n, [e for i, e in enumerate(universe)
                                   if mask >> i & 1])
            if not fractional_perfect(adj):
                continue
            tested += 1
            counts = matching_counts(adj)
            nu = max(k for k, count in enumerate(counts) if count)
            d = n-nu
            assert 0 <= 3*d <= n
            predicted = expected_coefficients(n, d)
            assert all(actual >= bound for actual, bound in zip(counts, predicted))
            blocks = components(adj)
            triangles = [block for block in blocks if len(block) == 3
                         and all(adj[v].bit_count() == 2 for v in block)]
            extremal = len(triangles) == 2*d and all(
                len(block) == 2 or block in triangles for block in blocks)
            for k in range(1, nu):
                assert (counts[k] == predicted[k]) == extremal
            remaining = ((1 << (2*n)) - 1) ^ sum(
                1 << v for block in triangles for v in block)
            top_equal = len(triangles) == 2*d and matching_counts(adj, remaining)[-1] == 1
            assert (counts[nu] == predicted[nu]) == top_equal
    return tested


def determinant_mod_two(rows):
    rows = list(rows)
    for j in range(len(rows)):
        pivot = next((i for i in range(j, len(rows)) if rows[i] >> j & 1), None)
        if pivot is None:
            return 0
        rows[j], rows[pivot] = rows[pivot], rows[j]
        for i in range(j+1, len(rows)):
            if rows[i] >> j & 1:
                rows[i] ^= rows[j]
    return 1


def random_minor_controls():
    rng = Random(30123)
    n = 3
    examples = 0
    for d, base in (
        (0, [(0, 1), (2, 3), (4, 5)]),
        (1, [(0, 1), (1, 2), (0, 2), (3, 4), (4, 5), (3, 5)]),
    ):
        extra = [e for e in combinations(range(2*n), 2) if e not in base]
        for t in range(13):
            edges = base + rng.sample(extra, t % 3)
            half = adjacency(2*n, edges)
            counts = matching_counts(half)
            deficiency = n - max(k for k, count in enumerate(counts) if count)
            predicted = expected_coefficients(n, deficiency)
            observed = [0] * (n+1)
            for mask in range(1 << len(edges)):
                adj = adjacency(2*n, [e for j, e in enumerate(edges) if mask >> j & 1])
                for k in range(n+1):
                    for block in combinations(range(2*n), 2*k):
                        rows = [sum((adj[i] >> j & 1) << s for s, j in enumerate(block))
                                for i in block]
                        observed[k] += determinant_mod_two(rows)
            means = [Fraction(c, 1 << len(edges)) for c in observed]
            lower = [Fraction(p, 1 << k) for k, p in enumerate(predicted)]
            assert all(x >= y for x, y in zip(means, lower))
            if edges == base:
                assert deficiency == d and means == lower
            examples += 1
    return examples


def det(a):
    if not a:
        return 1
    return sum((-1)**j * x * det([row[:j] + row[j+1:] for row in a[1:]])
               for j, x in enumerate(a[0]) if x)


def psd_at(gram, bound):
    for k in range(2, len(gram)+1):
        for a in combinations(range(len(gram)), k):
            if det([[(bound if i == j else 0) - gram[i][j] for j in a]
                    for i in a]) < 0:
                return False
    return all(row[i] <= bound for i, row in enumerate(gram))


def signing_controls():
    cases = 0
    table = {2: (0, 1, 0, 1), 3: (0, 2, 2, 1), 4: (0, 3, 2, 1)}
    for a in range(2, 5):
        for b in range(a, 6):
            expected = b + table[a][b % 4]
            attained = False
            # Row/column switches put the first row and column in +1.
            for rest in product((-1, 1), repeat=(a-1)*(b-1)):
                matrix = [(1,) * b] + [
                    (1,) + rest[i*(b-1):(i+1)*(b-1)] for i in range(a-1)
                ]
                gram = [[sum(x*y for x, y in zip(r, s)) for s in matrix]
                        for r in matrix]
                assert not psd_at(gram, expected-1)
                attained |= psd_at(gram, expected)
                if b % 2:
                    completion = any(all(gram[i][j] + v[i]*v[j] == 0
                                         for i, j in combinations(range(a), 2))
                                     for v in product((-1, 1), repeat=a))
                    assert psd_at(gram, b+1) == completion
                cases += 1
            assert attained
    return cases


if __name__ == "__main__":
    print(f"{exhaust_graphs()} fractional-perfect graphs through six vertices")
    print(f"{random_minor_controls()} exact F2 principal-minor expectation checks")
    print(f"{signing_controls()} sign matrices checked by exact Gram minors")
