"""Exact small-instance checks for WholePathTSP.md."""

from itertools import permutations, product
from random import Random


def simple_paths(vertices, arcs, start, end):
    if start == end:
        return {frozenset()}
    middle = sorted(set(vertices) - {start, end})
    results = set()
    for length in range(len(middle) + 1):
        for order in permutations(middle, length):
            path = (start,) + order + (end,)
            incidence = frozenset(zip(path, path[1:]))
            if incidence <= arcs:
                results.add(incidence)
    return results


def matchings(support):
    arcs = sorted(support)
    for flags in product((False, True), repeat=len(arcs)):
        matching = frozenset(arc for arc, keep in zip(arcs, flags) if keep)
        if len({u for u, v in matching}) == len(matching) == len(
            {v for u, v in matching}
        ):
            yield matching


def topological_order(vertices, arcs):
    remaining = set(vertices)
    order = []
    while remaining:
        heads = {v for u, v in arcs if u in remaining and v in remaining}
        available = remaining - heads
        if not available:
            return None
        vertex = min(available)
        order.append(vertex)
        remaining.remove(vertex)
    return tuple(order)


def scan_paths(vertices, arcs, start, end, feedback):
    if start == end:
        return {frozenset()}
    marked = set(feedback) - {start, end}
    free = set(vertices) - marked - {start, end}
    order = topological_order(free, arcs)
    assert order is not None
    results = set()
    for length in range(len(marked) + 1):
        for hits in permutations(sorted(marked), length):
            terminals = (start,) + hits + (end,)
            frontier = {(terminals[:-1], frozenset())}
            for vertex in order:
                following = set(frontier)
                for heads, used_arcs in frontier:
                    for segment, head in enumerate(heads):
                        arc = (head, vertex)
                        if arc in arcs:
                            new_heads = heads[:segment] + (vertex,) + heads[segment + 1 :]
                            following.add((new_heads, used_arcs | {arc}))
                frontier = following
            for heads, used_arcs in frontier:
                closing_arcs = frozenset(zip(heads, terminals[1:]))
                if closing_arcs <= arcs:
                    results.add(used_arcs | closing_arcs)
    return results


def check_all_supports():
    interior = tuple(range(4))
    active = tuple(permutations(interior, 2))
    complete = frozenset(permutations(range(6), 2))
    paths = simple_paths(range(6), complete, 4, 5)
    acyclic_count = cyclic_count = 0
    for flags in product((False, True), repeat=len(active)):
        support = frozenset(arc for arc, keep in zip(active, flags) if keep)
        expected = set(matchings(support))
        actual = {path & support for path in paths}
        assert actual <= expected
        acyclic = topological_order(interior, support) is not None
        assert (actual == expected) == acyclic
        acyclic_count += acyclic
        cyclic_count += not acyclic
    return acyclic_count, cyclic_count


def check_topological_scan():
    trials = 0
    vertices = tuple(range(4))
    active = tuple(permutations(vertices, 2))
    for flags in product((False, True), repeat=len(active)):
        arcs = frozenset(arc for arc, keep in zip(active, flags) if keep)
        for feedback in ({1}, {1, 2}):
            free = set(vertices) - feedback - {0, 3}
            assert topological_order(free, arcs) is not None
            assert scan_paths(vertices, arcs, 0, 3, feedback) == simple_paths(
                vertices, arcs, 0, 3
            )
            trials += 1
    generator = Random(724381)
    vertices = tuple(range(9))
    for _ in range(160):
        order = generator.sample(list(vertices), len(vertices))
        index = {v: i for i, v in enumerate(order)}
        start, end = order[:2]
        feedback = set(order[2:5])
        free = set(vertices) - feedback - {start, end}
        arcs = frozenset(
            (u, v)
            for u, v in permutations(vertices, 2)
            if (u not in free or v not in free or index[u] < index[v])
            and generator.randrange(3) != 0
        )
        assert scan_paths(vertices, arcs, start, end, feedback) == simple_paths(
            vertices, arcs, start, end
        )
        trials += 1
    return trials


if __name__ == "__main__":
    acyclic, cyclic = check_all_supports()
    print(f"Matching equality: {acyclic} acyclic and {cyclic} cyclic supports.")
    print(f"Topological scan: {check_topological_scan()} exact incidence comparisons.")
