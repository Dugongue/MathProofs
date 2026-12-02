"""Exact small controls for the anchored-flag calculation."""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, permutations, product
from math import prod


def relabel(edges, image):
    return tuple(sorted(tuple(sorted((image[i], image[j]))) for i, j in edges))


def edge_sets(n, d):
    pairs = tuple(combinations(range(n), 2))
    return tuple(e for size in range(d + 1) for e in combinations(pairs, size))


def graph_orbit(edges, n):
    return sorted({relabel(edges, p) for p in permutations(range(n))})


def evaluate(monomials, graphs):
    monomials = list(map(frozenset, monomials))
    return [[int(m <= g) for m in monomials] for g in map(frozenset, graphs)]


def rank(rows):
    pivots = {}
    for row in rows:
        row = list(map(Fraction, row))
        for j, pivot in sorted(pivots.items()):
            if row[j]:
                scale = row[j]
                row = [x - scale * y for x, y in zip(row, pivot)]
        first_nonzero = next((j for j, value in enumerate(row) if value), None)
        if first_nonzero is not None:
            scale = row[first_nonzero]
            pivots[first_nonzero] = [x / scale for x in row]
    return len(pivots)


@lru_cache
def anchored_family(edge_pair, anchors):
    free = sorted({i for edges in edge_pair for e in edges for i in e if i >= anchors})
    patterns = []
    for p in permutations(range(anchors, anchors + len(free))):
        image = dict(zip(free, p))
        image.update((i, i) for i in range(anchors))
        patterns.append(tuple(relabel(edges, image) for edges in edge_pair))
    minimum = min(patterns)
    return minimum, len(free), patterns.count(minimum)


def anchored_states(monomials, anchors):
    return sorted({anchored_family((e,), anchors)[0][0] for e in monomials})


def anchored_eval(monomials, anchor_count, graphs):
    states = anchored_states(monomials, anchor_count)
    positions = {
        e: states.index(anchored_family((e,), anchor_count)[0][0]) for e in monomials
    }
    rows = []
    for graph in map(frozenset, graphs):
        row = [0] * len(states)
        for e in monomials:
            if set(e) <= graph:
                row[positions[e]] += 1
        rows.append(row)
    return rows


def falling(n, i):
    return prod(range(n - i + 1, n + 1))


def injection_ratio(pattern, graph, n):
    support = sorted({i for e in pattern for i in e})
    graph = set(graph)
    total = 0
    for p in permutations(range(n), len(support)):
        if set(relabel(pattern, dict(zip(support, p)))) <= graph:
            total += 1
    return Fraction(total, falling(n, len(support)))


def compare_compressed_gram(n, d, graph):
    monomials = edge_sets(n, d)
    anchor_count = min(n, 2 * d)
    states = anchored_states(monomials, anchor_count)
    positions = {state: i for i, state in enumerate(states)}
    graphs = graph_orbit(graph, n)
    rows = anchored_eval(monomials, anchor_count, graphs)
    direct = [
        [Fraction(sum(row[i] * row[j] for row in rows), len(rows)) for j in positions.values()]
        for i in positions.values()
    ]
    pairs = {}
    for e in monomials:
        for f in monomials:
            key, free, automorphisms = anchored_family((e, f), anchor_count)
            if key not in pairs:
                pairs[key] = [free, automorphisms, 0]
            pairs[key][2] += 1
    arranged = [[Fraction(0) for _ in states] for _ in states]
    for (e, f), (free, automorphisms, actual) in pairs.items():
        size = Fraction(falling(n - anchor_count, free), automorphisms)
        assert size == actual
        i = positions[anchored_family((e,), anchor_count)[0][0]]
        j = positions[anchored_family((f,), anchor_count)[0][0]]
        arranged[i][j] += size * injection_ratio(tuple(sorted(set(e + f))), graph, n)
    assert arranged == direct


def same_kernels(rows_g, rows_h):
    return rank(rows_g) == rank(rows_h) == rank(rows_g + rows_h)


def partitions(n, maximum=None):
    if n == 0:
        yield ()
        return
    for size in range(min(n, maximum or n), 0, -1):
        for tail in partitions(n - size, size):
            yield (size,) + tail


def kostka(shape, weight):
    boxes = tuple((i, j) for i, row in enumerate(shape) for j in range(row))
    count = 0
    for values in set(permutations(tuple(v for v, size in enumerate(weight) for _ in range(size)))):
        fill = dict(zip(boxes, values))
        if any(j and fill[i, j - 1] > v for (i, j), v in fill.items()):
            continue
        if any(i and fill[i - 1, j] >= v for (i, j), v in fill.items()):
            continue
        count += 1
    return count


def young_rank(graphs, monomials, shape):
    blocks = []
    cursor = 0
    for size in shape:
        blocks.append(tuple(range(cursor, cursor + size)))
        cursor += size
    perms = [sum(block_perms, ()) for block_perms in product(*(list(permutations(b)) for b in blocks))]
    orbit_assignment = {e: min(relabel(e, p) for p in perms) for e in monomials}
    orbit_names = sorted(set(orbit_assignment.values()))
    rows = []
    for g in map(frozenset, graphs):
        row = [0] * len(orbit_names)
        for e in monomials:
            if set(e) <= g:
                row[orbit_names.index(orbit_assignment[e])] += 1
        rows.append(row)
    return rank(rows)


def compare_degree_one(n, graph):
    candidates = [lam for lam in partitions(n) if lam[0] >= n - 2]
    monomials = edge_sets(n, 1)
    graphs = graph_orbit(graph, n)
    multiplicities = {}
    for weight in candidates:
        multiplicities[weight] = young_rank(graphs, monomials, weight) - sum(
            m * kostka(shape, weight) for shape, m in multiplicities.items()
        )
    edges = list(combinations(range(n), 2))
    incidence = [[int(i in e) for i in range(n)] for e in edges]
    extended = [row + [int(e in graph)] for row, e in zip(incidence, edges)]
    degrees = [sum(i in e for e in graph) for i in range(n)]
    expected = {
        (n,): 1,
        (n - 1, 1): int(len(set(degrees)) > 1),
        (n - 2, 2): int(rank(incidence) < rank(extended)),
        (n - 2, 1, 1): 0,
    }
    assert multiplicities == expected


def main():
    for graph in edge_sets(4, 6):
        compare_compressed_gram(4, 1, graph)
        compare_degree_one(4, graph)
    cycle = ((0, 1), (0, 5), (1, 2), (2, 3), (3, 4), (4, 5))
    triangles = ((0, 1), (0, 2), (1, 2), (3, 4), (3, 5), (4, 5))
    for d in (1, 2):
        monomials = edge_sets(6, d)
        graphs_g = graph_orbit(cycle, 6)
        graphs_h = graph_orbit(triangles, 6)
        full = same_kernels(evaluate(monomials, graphs_g), evaluate(monomials, graphs_h))
        compressed = same_kernels(
            anchored_eval(monomials, 2 * d, graphs_g),
            anchored_eval(monomials, 2 * d, graphs_h),
        )
        assert full == compressed
        print("cycle-vs-triangles degree", d, ": equal evaluation kernels =", full)
    print("checked 64 anchored Gram and Specht multiplicity instances, plus 2 kernel comparisons")


if __name__ == "__main__":
    main()
