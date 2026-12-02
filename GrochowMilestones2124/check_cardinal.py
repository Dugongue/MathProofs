"""Exact finite checks for the cycle layouts and cancellation proof."""

from itertools import permutations


def cycle_arc(order, start, end):
    size = len(order)
    first = order.index(start)
    last = order.index(end)
    forward = (last - first) % size
    backward = (first - last) % size
    if forward == 0:
        return ()
    if forward == backward:
        return None
    if forward < backward:
        return tuple(((first + step) % size, 1) for step in range(forward))
    return tuple(((first - step - 1) % size, -1) for step in range(backward))


def cut_neighbor(order, start, distance):
    return frozenset(
        order[(order.index(start) + offset) % len(order)]
        for offset in range(-distance, distance + 1)
    )


def crossing_sign(order, arc, cut):
    start, end = cut
    first = order.index(start)
    last = order.index(end)
    if (first + 1) % len(order) == last:
        return sum(sign for index, sign in arc if index == first)
    assert (last + 1) % len(order) == first
    return -sum(sign for index, sign in arc if index == last)


def crossing_pairs(order, distance, cut):
    starts = set().union(*(cut_neighbor(order, v, distance) for v in cut))
    crossings = {}
    for start in starts:
        for end in cut_neighbor(order, start, distance):
            arc = cycle_arc(order, start, end)
            sign = crossing_sign(order, arc, cut)
            if sign:
                crossings[start, end] = sign
    return crossings


def check_layouts():
    for clock in range(1, 25):
        width = 8 * clock + 2
        first = tuple(range(width))
        second = tuple(range(width, 2 * width))
        spacers = (2 * width, 2 * width + 1)
        layouts = (
            first + spacers + second,
            first + spacers[:1] + second[::-1] + spacers[1:],
        )
        for order in layouts:
            assert len(order) == 16 * clock + 6
            assert len(set(order)) == len(order)
            assert all(v % 2 == i % 2 for i, v in enumerate(order))
        for path in (first, second):
            cut = (path[4 * clock], path[4 * clock + 1])
            assert cut[0] % 2 == 0 and cut[1] % 2 == 1
            possible_starts = set().union(
                *(cut_neighbor(layouts[0], v, clock) for v in cut)
            )
            assert possible_starts == set().union(
                *(cut_neighbor(layouts[1], v, clock) for v in cut)
            )
            for vertex in possible_starts:
                left = cut_neighbor(layouts[0], vertex, clock)
                right = cut_neighbor(layouts[1], vertex, clock)
                assert left == right and left <= set(path[1:-1])
            assert crossing_pairs(layouts[0], clock, cut) == crossing_pairs(
                layouts[1], clock, cut
            )


def check_flows():
    checked = 0
    for size in range(4, 14, 2):
        order = tuple(range(size))
        for source_parity in (0, 1):
            sources = order[source_parity::2]
            targets = order[1 - source_parity::2]
            for assignment in permutations(targets):
                arcs = [
                    cycle_arc(order, x, y) for x, y in zip(sources, assignment)
                ]
                if None in arcs:
                    continue
                net = [0] * size
                for arc in arcs:
                    for index, sign in arc:
                        net[index] += sign
                for vertex in order:
                    expected = 1 if vertex % 2 == source_parity else -1
                    assert net[vertex] - net[vertex - 1] == expected
                assert len(set(net[::2])) == len(set(net[1::2])) == 1
                checked += 1
    for flow in range(-20, 21):
        assert 2 * flow not in (-1, 1)
    return checked


def block_matching(size, cuts):
    incident = [[] for _ in range(size)]
    for edge in range(size):
        if edge in cuts:
            continue
        opposite = (edge + 1) % size
        incident[edge].append((opposite, edge))
        incident[opposite].append((edge, edge))

    def pair_from(vertex):
        piece = {vertex}
        frontier = [vertex]
        while frontier:
            for neighbor, _ in incident[frontier.pop()]:
                if neighbor not in piece:
                    piece.add(neighbor)
                    frontier.append(neighbor)
        ends = [point for point in piece if len(incident[point]) <= 1]
        first = min(ends or list(piece))
        order = [first]
        previous_edge = None
        while len(order) < len(piece):
            neighbor, used_edge = next(
                port for port in incident[order[-1]] if port[1] != previous_edge
            )
            order.append(neighbor)
            previous_edge = used_edge
        if len(order) % 2:
            if vertex == first:
                return None
            order = order[1:]
        return order[order.index(vertex) ^ 1]

    partners = [pair_from(vertex) for vertex in range(size)]
    for vertex, mate in enumerate(partners):
        if mate is not None:
            assert mate % 2 != vertex % 2
            assert partners[mate] == vertex
    representatives = [v for v in range(size) if partners[v] is None]
    assert sum(v % 2 == 0 for v in representatives) * 2 == len(representatives)


def check_cuts():
    checked = 0
    for size in range(2, 14, 2):
        for mask in range(1 << size):
            block_matching(size, {edge for edge in range(size) if mask >> edge & 1})
            checked += 1
    return checked


if __name__ == "__main__":
    check_layouts()
    print(f"Checked 24 paired layouts, {check_flows()} routed bijections, and "
          f"{check_cuts()} cut patterns.")
