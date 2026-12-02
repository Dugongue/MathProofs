"""Exact finite controls for the mixed-generation proof."""

from itertools import permutations, product


def closure(identity, multiply, generators):
    reached = {identity}
    todo = [identity]
    for current in todo:
        for generator in generators:
            nxt = multiply(current, generator)
            if nxt not in reached:
                reached.add(nxt)
                todo.append(nxt)
    return reached


def permutations_on_five():
    elements = list(permutations(range(5)))
    index = {element: i for i, element in enumerate(elements)}
    table = [
        [index[tuple(a[b[i]] for i in range(5))] for b in elements]
        for a in elements
    ]
    parity = [
        sum(a[i] > a[j] for i in range(5) for j in range(i + 1, 5)) % 2
        for a in elements
    ]
    a = index[(1, 2, 0, 3, 4)]
    b = index[(1, 2, 3, 4, 0)]
    return table, parity, a, b


def maps_from_simple_generators(table, source, target, domain):
    a, b = source
    x, y = target
    images = {0: 0}
    todo = [0]
    for current in todo:
        for g, image in ((a, x), (b, y)):
            nxt = table[current][g]
            value = table[images[current]][image]
            if nxt in images:
                if images[nxt] != value:
                    return None
            else:
                images[nxt] = value
                todo.append(nxt)
    if set(images) != domain or len(set(images.values())) != len(domain):
        return None
    if any(images[table[u][v]] != table[images[u]][images[v]]
           for u, v in product(domain, repeat=2)):
        return None
    return images


def check_graph_profiles(table, parity, a, b):
    def multiply(x, y):
        return table[x][y]

    def multiply_pairs(x, y):
        return multiply(x[0], y[0]), multiply(x[1], y[1])

    even = {x for x, sign in enumerate(parity) if sign == 0}
    assert closure(0, multiply, [a, b]) == even
    forbidden = set()
    good = []
    for x, y in product(sorted(even), repeat=2):
        if x == 0 or len(closure(0, multiply, [x, y])) != 60:
            continue
        if maps_from_simple_generators(table, (a, b), (x, y), even) is not None:
            forbidden.add((x, y))
        elif len(good) < 12:
            good.append((x, y))
    assert len(forbidden) == 120
    assert len(good) == 12
    for x, y in forbidden:
        assert len(closure((0, 0), multiply_pairs, [(a, x), (b, y)])) == 60
    for x, y in good:
        assert len(closure((0, 0), multiply_pairs, [(a, x), (b, y)])) == 3600


def check_cyclic_cosets(table, parity, a, b):
    def multiply(x, y):
        return table[x][y]

    assert closure(0, multiply, [a, b]) == {x for x, s in enumerate(parity) if not s}
    for x in range(1, 120):
        for sign in (0, 1):
            if parity[x] == sign == 0:
                continue
            assert any(parity[y] == sign and len(closure(0, multiply, [x, y])) == 120
                       for y in range(120))
    def multiply_wreath(x, y):
        a0, a1, p = x
        b0, b1, q = y
        if p:
            b0, b1 = b1, b0
        return multiply(a0, b0), multiply(a1, b1), p ^ q

    assert len(closure((0, 0, 0), multiply_wreath, [(a, 0, 0), (b, 0, 1)])) == 7200


def check_outer_monodromies():
    identity = tuple(range(7))

    def multiply(x, y):
        return tuple(x[i] for i in y)

    def parity(x):
        return sum(x[i] > x[j] for i in range(7) for j in range(i + 1, 7)) % 2

    anchors = [(1, 2, 3, 0, 5, 4, 6), (1, 2, 3, 0, 4, 5, 6)]
    for anchor, sign in product(anchors, (0, 1)):
        square = multiply(anchor, anchor)
        assert square != identity and multiply(square, square) == identity
        target = 2520 if parity(anchor) == sign == 0 else 5040
        assert any(parity(b) == sign and len(closure(identity, multiply, [anchor, b])) == target
                   for b in permutations(identity))


def check_cost():
    for c in range(2, 12):
        for a in range(c, 18):
            for true_free in range(12):
                optimum = max(a, c - 1 + true_free)
                capped = max(a, c - 1 + max(2, true_free))
                assert optimum <= capped <= optimum + 1
                assert 2 * capped <= 3 * optimum
                if a > c:
                    assert capped == optimum
                for cutoff in range(2, 12):
                    approximate = optimum if c <= cutoff else capped
                    assert (cutoff + 1) * approximate <= (cutoff + 2) * optimum


if __name__ == '__main__':
    table, parity, a, b = permutations_on_five()
    check_graph_profiles(table, parity, a, b)
    check_cyclic_cosets(table, parity, a, b)
    check_outer_monodromies()
    check_cost()
    print('PASS: 120 diagonal and 12 full-product profiles, cyclic cosets, two-parity monodromies, and approximation costs.')
