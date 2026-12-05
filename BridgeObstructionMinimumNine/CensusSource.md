# Census.py

<!-- proof-file: Census.py -->
<!-- proof-sha256: a74b18046584929977120baceea7156b35561fc0a22c74b92d243d133b0f696f -->

~~~~python
"""Exact four-cube census with two exchange and connectivity implementations."""

from collections import Counter, defaultdict
from itertools import permutations

N = 4
VERTICES = tuple(range(1 << N))
AXES = tuple(1 << j for j in range(N))
FULL_CUBE = (1 << N) - 1
FULL_TABLE = (1 << len(VERTICES)) - 1
BITS = tuple(1 << vertex for vertex in VERTICES)


def axes_in(direction_mask):
    return tuple(axis for axis in AXES if axis & direction_mask)


def exchange_trials():
    """Distances below three always pass: the candidate that reaches y works."""
    return tuple(
        (distance, x, y, first, (x ^ first,) + tuple(
            x ^ first ^ second for second in axes_in(x ^ y) if second != first
        ))
        for distance in (3, 4)
        for x in VERTICES
        for y in VERTICES
        if (x ^ y).bit_count() == distance
        for first in axes_in(x ^ y)
    )


def mask_rules(trials):
    """Both orientations of each forbidden local color pattern."""
    rules = {3: set(), 4: set()}
    for distance, x, y, _, candidates in trials:
        endpoints = BITS[x] | BITS[y]
        steps = sum(BITS[step] for step in candidates)
        rules[distance].add((endpoints, steps))
        rules[distance].add((steps, endpoints))
    return rules


def exchange_by_masks(table, rules):
    return not any(table & red == red and table & blue == 0 for red, blue in rules)


def exchange_direct(colors, trials):
    for _, x, y, _, candidates in trials:
        if colors[x] == colors[y] and all(colors[v] != colors[x] for v in candidates):
            return False
    return True


def cut_reachable(colors, start):
    """Reach via cube edges whose endpoint colors differ."""
    reached = {start}
    pending = [start]
    while pending:
        x = pending.pop()
        for axis in AXES:
            y = x ^ axis
            if colors[y] != colors[x] and y not in reached:
                reached.add(y)
                pending.append(y)
    return reached


def short_word(colors, x, y):
    """Two flips in the base square or four flips using a third coordinate."""
    a, b = axes_in(x ^ y)
    color = colors[x]
    if colors[x ^ a] != color or colors[x ^ b] != color:
        return True
    return any(
        colors[x ^ d] != color and colors[y ^ d] != color and
        (colors[x ^ a ^ d] == color or colors[x ^ b ^ d] == color)
        for d in AXES if d != a and d != b
    )


def cut_properties(colors):
    """First witnesses of failed even exchange and of a failed short bridge."""
    even = None
    bridge = None
    for x in VERTICES:
        component = {y for y in cut_reachable(colors, x) if colors[x] == colors[y]}
        for y in sorted(component):
            delta = x ^ y
            if even is None and delta == FULL_CUBE:
                for a in AXES:
                    if all(x ^ a ^ b not in component for b in AXES if b != a):
                        even = (x, y, a)
                        break
            if bridge is None and x < y and delta.bit_count() == 2:
                if not short_word(colors, x, y):
                    bridge = (x, y)
    return even, bridge


def even_neighbor_graph(colors, vertices):
    """Build the even-neighbor graph induced by the chosen coordinate face."""
    graph = {x: set() for x in vertices}
    for x in vertices:
        for y in vertices:
            if y <= x or colors[x] != colors[y] or (x ^ y).bit_count() != 2:
                continue
            if any(colors[x ^ axis] != colors[x] for axis in axes_in(x ^ y)):
                graph[x].add(y)
                graph[y].add(x)
    return graph


def closures(graph):
    """Independent graph calculation by transitive closure."""
    reachable = {x: {x} | adjacent for x, adjacent in graph.items()}
    for u in graph:
        for x in graph:
            if u in reachable[x]:
                reachable[x].update(reachable[u])
    return reachable


def graph_properties(colors):
    """Test arbitrary exchange pairs and compute each short-face closure directly."""
    reachable = closures(even_neighbor_graph(colors, VERTICES))
    short_pairs = set()
    # Every face of dimension two extends to a face of dimension three.
    for fixed_axis in AXES:
        for value in (0, fixed_axis):
            face = tuple(x for x in VERTICES if (x & fixed_axis) == value)
            face_reach = closures(even_neighbor_graph(colors, face))
            short_pairs.update((x, y) for x in face for y in face_reach[x])

    even = None
    bridge = None
    for x in VERTICES:
        for y in sorted(reachable[x]):
            assert x.bit_count() % 2 == y.bit_count() % 2
            acoords = axes_in(x ^ y)
            if even is None:
                for a in acoords:
                    if not any(x ^ a ^ b in reachable[x] for b in acoords if b != a):
                        even = (x, y, a)
                        break
            if bridge is None and x < y and len(acoords) == 2:
                if (x, y) not in short_pairs:
                    bridge = (x, y)
    return even, bridge


def transformations():
    for perm in permutations(AXES):
        transformed = tuple(sum(perm[j] for j, axis in enumerate(AXES) if x & axis)
                            for x in VERTICES)
        for offset in VERTICES:
            yield tuple(BITS[y ^ offset] for y in transformed)


def transform(table, mapping):
    return sum(mapping[x] for x in VERTICES if table & BITS[x])


def orbit(table, group):
    images = {transform(table, mapping) for mapping in group}
    return images | {FULL_TABLE ^ image for image in images}


def occupancy(table):
    size = table.bit_count()
    return min(size, len(VERTICES) - size)


def classify(full_exchange, witnesses):
    even, bridge = witnesses
    return full_exchange, even is not None, bridge is not None


def burnside(qualified, group):
    """Independently count orbits by summing fixed-point counts by class."""
    fixed = Counter()
    for mapping in group:
        for table, properties in qualified.items():
            image = transform(table, mapping)
            if image == table or FULL_TABLE ^ image == table:
                fixed[properties] += 1
    assert all(total % (2 * len(group)) == 0 for total in fixed.values())
    return {properties: total // (2 * len(group)) for properties, total in fixed.items()}


def show_vertices(table):
    return ",".join(str(x) for x in VERTICES if table & BITS[x])


def main():
    trials = exchange_trials()
    by_distance = {d: tuple(trial for trial in trials if trial[0] == d) for d in (3, 4)}
    rules = mask_rules(trials)
    qualified = {}
    witnesses = {}
    for table in range(FULL_TABLE + 1):
        colors = tuple(bool(table & bit) for bit in BITS)
        through_three = exchange_by_masks(table, rules[3])
        assert through_three == exchange_direct(colors, by_distance[3])
        if not through_three:
            continue
        through_four = exchange_by_masks(table, rules[4])
        assert through_four == exchange_direct(colors, by_distance[4])
        example = cut_properties(colors)
        assert example == graph_properties(colors), (table, example)
        qualified[table] = classify(through_four, example)
        witnesses[table] = example

    group = tuple(transformations())
    assert len(group) == len(set(group)) == 384
    labeled = Counter(qualified.values())
    orbit_counts = Counter()
    by_support = defaultdict(lambda: [0, 0])
    representatives = []
    visited = set()
    for table in sorted(qualified, key=lambda t: (t.bit_count(), t)):
        if table in visited:
            continue
        images = orbit(table, group)
        assert min(images, key=lambda t: (t.bit_count(), t)) == table
        assert all(qualified[image] == qualified[table] for image in images)
        assert not visited.intersection(images)
        visited.update(images)

        entry = table, len(images), qualified[table]
        representatives.append(entry)
        orbit_counts[qualified[table]] += 1
        bucket = by_support[(occupancy(table), qualified[table])]
        bucket[0] += len(images)
        bucket[1] += 1

    assert visited == qualified.keys()
    assert orbit_counts == burnside(qualified, group)
    print("Three-local tables:", len(qualified))
    print("Orbits (coordinate permutations, axis flips, output complement):", len(representatives))
    print("Class key: (full exchange, even-exchange failure, bridge failure)")
    print("class  labeled orbits")
    for properties in sorted(labeled):
        print(properties, labeled[properties], orbit_counts[properties])

    print("support class  labeled orbits")
    for (support, properties), (count, orbits) in sorted(by_support.items()):
        print(support, properties, count, orbits)

    print("support red vertices orbit class even witness (x,y,axis mask) bridge witness (x,y)")
    for table, count, properties in representatives:
        if True not in properties[1:]:
            continue
        even, bridge = witnesses[table]
        print(occupancy(table), "{" + show_vertices(table) + "}", count, properties, even, bridge)

    print("Independent exchange, graph, and Burnside checks passed.")


if __name__ == "__main__":
    main()
~~~~
