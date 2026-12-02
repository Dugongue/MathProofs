"""Exact small-instance controls for the single-bidegree biclique construction."""

from collections import Counter
from itertools import product
from math import comb, factorial


def satisfying(values, clause):
    return any(v == int(literal > 0) for v, literal in zip(values, clause))


def model_count(formula):
    n, clauses = formula
    return sum(
        all(satisfying(tuple(values[abs(lit) - 1] for lit in c), c) for c in clauses)
        for values in product((0, 1), repeat=n)
    )


def skeleton(formulas):
    nodes = []
    edges = {}

    def vertex(side, owner, arity, states):
        nodes.append((side, owner, arity, tuple(states)))
        return len(nodes) - 1

    def edge(u, v, i=None, j=None):
        assert nodes[u][0] == 0 and nodes[v][0] == 1
        assert (u, v) not in edges
        edges[u, v] = (i, j)

    for owner, (n, clauses) in enumerate(formulas):
        occurrences = {i: [] for i in range(1, n + 1)}
        for clause in clauses:
            states = (x for x in product((0, 1), repeat=len(clause)) if satisfying(x, clause))
            right = vertex(1, owner, len(clause), states)
            for j, literal in enumerate(clause):
                left = vertex(0, owner, 1, ((0,), (1,)))
                occurrences[abs(literal)].append(left)
                edge(left, right, 0, j)
        for seq in occurrences.values():
            if not seq:
                left = vertex(0, owner, 1, ((0,), (1,)))
                right = vertex(1, owner, 1, ((0,), (1,)))
                edge(left, right, 0, 0)
            for x, y in zip(seq, seq[1:]):
                right = vertex(1, owner, 2, ((0, 0), (1, 1)))
                edge(x, right, 0, 0)
                edge(y, right, 0, 1)

    neighbors = [[] for _ in nodes]
    for u, v in edges:
        neighbors[u].append(v)
        neighbors[v].append(u)
    remaining = set(range(len(nodes)))
    representatives = []
    while remaining:
        start = min(remaining)
        representatives.append(start)
        remaining.remove(start)
        queue = [start]
        while queue:
            for v in neighbors[queue.pop()]:
                if v in remaining:
                    remaining.remove(v)
                    queue.append(v)

    prior = None
    for i in range(max(2, len(representatives))):
        left = vertex(0, None, 0, ((),))
        right = vertex(1, None, 0, ((),))
        edge(left, right)
        if prior is not None:
            edge(left, prior)
        prior = right
        if i < len(representatives):
            v = representatives[i]
            if nodes[v][0] == 0:
                edge(v, right)
            else:
                edge(left, v)
    return nodes, edges


def lift(nodes, edges, active, twist, hub=0):
    incident = [[] for _ in nodes]
    for e, (u, v) in enumerate(edges):
        incident[u].append(e)
        incident[v].append(e)
    constraints = {(u, v): (e, i, j) for e, ((u, v), (i, j)) in enumerate(edges.items())}
    sides = [[], []]
    for v, (side, owner, arity, states) in enumerate(nodes):
        assert 1 <= len(incident[v]) <= 4
        if owner not in (None, active):
            states = ((0,) * arity,)
        for a in states:
            for bits in product((0, 1), repeat=len(incident[v])):
                if sum(bits) % 2 == (twist and v == hub):
                    sides[side].append((v, a, dict(zip(incident[v], bits))))

    def adjacent(left, right):
        u, a, bits_u = left
        v, b, bits_v = right
        if (u, v) not in constraints:
            return True
        e, i, j = constraints[u, v]
        return bits_u[e] == bits_v[e] and (i is None or a[i] == b[j])

    rows = [sum(1 << j for j, right in enumerate(sides[1]) if adjacent(left, right)) for left in sides[0]]
    return rows, len(sides[1])


def disjoint_sum(g, h):
    g_rows, g_right = g
    h_rows, h_right = h
    return g_rows + [row << g_right for row in h_rows], g_right + h_right


def attach_hub(graph):
    original, right_count = graph
    rows = list(original)
    hub = len(rows)
    rows.append(0)
    n_right = right_count
    for i in range(len(original)):
        near, far = 1 << n_right, 1 << (n_right + 1)
        n_right += 2
        rows[i] |= near
        rows.append(near | far)
        rows[hub] |= far
    for j in range(right_count):
        far = 1 << n_right
        n_right += 1
        rows.append((1 << j) | far)
        rows[hub] |= far
    return rows, n_right


def add_universal_pair(graph):
    rows, n_right = graph
    return [row | (1 << n_right) for row in rows] + [(2 << n_right) - 1], n_right + 1


def biclique_counts(graph):
    rows, n_right = graph
    partial = {(1 << n_right) - 1: Counter({0: 1})}
    for neighborhood in rows:
        following = {mask: sizes.copy() for mask, sizes in partial.items()}
        for mask, sizes in partial.items():
            new_mask = mask & neighborhood
            target = following.setdefault(new_mask, Counter())
            for left_size, count in sizes.items():
                target[left_size + 1] += count
        partial = following
    counts = Counter()
    for mask, sizes in partial.items():
        common = mask.bit_count()
        for i, count in sizes.items():
            for j in range(common + 1):
                counts[i, j] += count * comb(common, j)
    return counts


def gap_counts(g, h):
    gap = biclique_counts(g)
    gap.subtract(biclique_counts(h))
    return {bidegree: value for bidegree, value in gap.items() if value}


def independent_hom_count(source_left, source_right, graph):
    rows, n_right = graph

    def oriented(a, b):
        total = 0
        for images in product(rows, repeat=a):
            mask = (1 << n_right) - 1
            for neighbors in images:
                mask &= neighbors
            total += mask.bit_count() ** b
        return total

    return oriented(source_left, source_right) + oriented(source_right, source_left)


def run_check(phi, psi, direct_moments=False):
    nodes, edges = skeleton((phi, psi))
    left = sum(side == 0 for side, *_ in nodes)
    right = len(nodes) - left
    factor = 2 ** (len(edges) - len(nodes) + 1)
    lp, lm = (lift(nodes, edges, 0, twist) for twist in (False, True))
    rp, rm = (lift(nodes, edges, 1, twist) for twist in (False, True))
    for formula, even, odd in ((phi, lp, lm), (psi, rp, rm)):
        count = model_count(formula)
        assert gap_counts(even, odd) == ({(left, right): factor * count} if count else {})
    plus = disjoint_sum(lp, rm)
    minus = disjoint_sum(lm, rp)
    gap = factor * (model_count(phi) - model_count(psi))
    expected = {(left, right): gap} if gap else {}
    assert gap_counts(plus, minus) == expected
    assert gap_counts(attach_hub(plus), attach_hub(minus)) == expected
    shifted = {
        (left + i, right + j): gap for i, j in product((0, 1), repeat=2) if gap
    }
    assert gap_counts(add_universal_pair(plus), add_universal_pair(minus)) == shifted
    if direct_moments:
        a = independent_hom_count(left, right, plus)
        b = independent_hom_count(left, right, minus)
        assert a - b == gap * factorial(left) * factorial(right) * (1 + (left == right))
    return left, right, factor, gap


if __name__ == '__main__':
    examples = (
        ((0, ()), (0, ()), True),
        ((0, ()), (1, ()), True),
        ((2, ((1, 2),)), (0, ()), True),
        ((1, ((1,),)), (1, ((-1,),)), False),
        ((1, ((1,), (-1,))), (1, ((1,),)), False),
        ((1, ((1, 1),)), (2, ((1,),)), False),
    )
    results = [run_check(*example) for example in examples]
    print('Exact biclique replays (left, right, lift factor, gap):', results)
