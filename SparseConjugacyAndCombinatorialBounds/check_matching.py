"""Exact finite checks of the affine-readout gadgets and odd Hall certificates."""

from collections import Counter
from itertools import combinations, product


def build(n):
    labels = tuple(combinations(range(n), 2))
    start = tuple(range(n))
    root = {start: 0}
    outgoing = {}
    arcs = []
    vertices = 1

    def edge(tail, head, label=None):
        index = len(arcs)
        arcs.append((tail, head, label))
        return index

    pending = [start]
    while pending:
        state = pending.pop()
        if not state:
            continue
        choices = outgoing.setdefault(state, [])
        first = state[0]
        for second in state[1:]:
            label = (first, second)
            child = tuple(vertex for vertex in state if vertex not in label)
            if child not in root:
                root[child] = vertices
                vertices += 1
                pending.append(child)
            c, a, b = range(vertices, vertices + 3)
            vertices += 3
            entry = edge(root[state], c)
            first_copy = edge(c, a, label)
            bridge = edge(a, b)
            second_copy = edge(b, root[child], label)
            routes = [((entry, first_copy, bridge, second_copy), None)]
            for extra in labels:
                if extra != label and extra[0] in label:
                    finish_shortcut = edge(a, root[child], extra)
                    begin_shortcut = edge(c, b, extra)
                    routes.append(((entry, first_copy, finish_shortcut), extra))
                    routes.append(((entry, begin_shortcut, second_copy), extra))
            choices.append((child, label, entry, routes))
    reset = edge(root[()], root[start])
    loops = {vertex: edge(vertex, vertex) for vertex in range(1, vertices)}
    return labels, start, outgoing, arcs, vertices, reset, loops


def paths(state, outgoing):
    if not state:
        yield ()
        return
    for step in outgoing[state]:
        for tail in paths(step[0], outgoing):
            yield (step,) + tail


def exact_supports(instance):
    labels, start, outgoing, arcs, vertices, reset, loops = instance
    assert tuple(sorted(labels)) == labels
    singleton_edges = set()
    collision_triples = set()
    pure_witnesses = []
    tested = 0
    for path in paths(start, outgoing):
        base = {step[1] for step in path}
        assert len(base) * 2 == len(start)
        for routes in product(*(step[3] for step in path)):
            selected = [reset]
            selected.extend(edge for route, _ in routes for edge in route)
            used = {arcs[edge][0] for edge in selected}
            selected.extend(loops[v] for v in range(vertices) if v not in used)
            assert sorted(arcs[e][0] for e in selected) == list(range(vertices))
            assert sorted(arcs[e][1] for e in selected) == list(range(vertices))
            label_copies = {e: arcs[e][2] for e in selected if arcs[e][2] is not None}
            counts = Counter(label_copies.values())
            actual = set(counts)
            assert base <= actual
            readout = Counter(step[1] for step in path)
            readout.update(extra for _, extra in routes if extra is not None)
            assert readout == Counter({label: 1 for label in actual})
            for edge, label in label_copies.items():
                if counts[label] == 1:
                    singleton_edges.add(edge)
            for first, second in combinations(actual, 2):
                triple = set(first) | set(second)
                if len(triple) == 3:
                    collision_triples.add(tuple(sorted(triple)))
            if actual == base:
                pure_witnesses.append(label_copies)
            tested += 1
    assert collision_triples == set(combinations(start, 3))
    for label_copies in pure_witnesses:
        weights_at_least_one = Counter(
            label for edge, label in label_copies.items() if edge in singleton_edges)
        assert sum(count >= 2 for count in weights_at_least_one.values()) >= len(start)//2-1
    return tested, len(pure_witnesses)


def source_matching(instance, allowed):
    _, _, _, arcs, n, _, _ = instance
    choices = [[] for _ in range(n)]
    for i, j, label in arcs:
        if label is None or label in allowed:
            choices[i].append(j)
    mate = [None] * n

    def augment(i, seen):
        for j in choices[i]:
            if j not in seen:
                seen.add(j)
                if mate[j] is None or augment(mate[j], seen):
                    mate[j] = i
                    return True
        return False

    for i in range(n):
        augment(i, set())
    if None not in mate:
        return True, set()
    left = set(range(n)) - set(mate)
    right = set()
    todo = list(left)
    while todo:
        i = todo.pop()
        for j in choices[i]:
            if j not in right:
                right.add(j)
                assert mate[j] is not None
                if mate[j] not in left:
                    todo.append(mate[j])
                    left.add(mate[j])
    assert len(right) < len(left)
    for j in range(n):
        if len(right) == len(left)-1:
            break
        right.add(j)
    rectangle = {label for i, j, label in arcs if i in left and j not in right}
    assert rectangle.isdisjoint(allowed | {None})
    return False, rectangle


def odd_certificates(instance):
    labels, start, *_ = instance
    labels = set(labels)
    checked = 0
    for bitmask in range(1, 1 << len(start), 2):
        side = {v for v in start if bitmask & (1 << v)}
        if len(side) % 2 == 0:
            continue
        cut = {(i, j) for i, j in labels if (i in side) != (j in side)}
        accepted, hall_labels = source_matching(instance, labels-cut)
        assert not accepted and hall_labels == cut
        checked += 1
    assert checked == 2**(len(start)-2)
    return checked


if __name__ == "__main__":
    for n in (4, 6):
        instance = build(n)
        assignments, pure = exact_supports(instance)
        halls = odd_certificates(instance)
        print(f"n={n}: {assignments} exact source covers, {pure} pure witnesses, "
              f"all {halls} odd Hall certificates.")
        if n == 4:
            labels, start, outgoing, *_ = instance
            pure_supports = [{step[1] for step in path} for path in paths(start, outgoing)]
            for bits in product((0, 1), repeat=len(labels)):
                allowed = {label for label, bit in zip(labels, bits) if bit}
                accepted, _ = source_matching(instance, allowed)
                assert accepted == any(support <= allowed for support in pure_supports)
            print("All 64 Boolean inputs checked at n=4.")
