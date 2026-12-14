"""Finite sanity checks for the two integral routing arguments.
Python 3 standard library. No test here proves the asymptotic bound.
"""
from collections import Counter
from itertools import product


def divergence(f):
    # Oriented triangle, incidence convention outgoing minus incoming.
    return tuple(f[i]-f[i-1] for i in range(3))


def transpose(a):
    return tuple(zip(*a))


def rectangle_checks():
    # Compare the explicit triangle routing with its full image by enumeration.
    # Capacity D=1, incidence U=V=oriented triangle incidence.
    flows = {}
    for f in product(range(-1, 2), repeat=3):
        flows[divergence(f)] = f
    cols = [v for v in flows if max(map(abs, v)) <= 1]
    count = 0
    for columns in product(cols, repeat=3):
        b = transpose(columns)
        if any(map(sum, b)):
            continue
        x = transpose(tuple(flows[v] for v in columns))
        s = tuple(map(sum, x))
        assert divergence(s) == (0, 0, 0)
        # On a triangle each integral circulation is constant.
        q, r = divmod(s[0], 3)
        circs = [q + int(j < r) for j in range(3)]
        assert max(map(abs, circs)) <= 1
        x0 = tuple(tuple(a-c for a, c in zip(row, circs)) for row in x)
        assert not any(map(sum, x0))
        y = tuple(flows[row] for row in x0)
        rhs = tuple(divergence(row) for row in y)
        assert transpose(tuple(divergence(row) for row in transpose(rhs))) == b
        count += 1
    assert count == 31
    print(count, "balanced ternary 3 by 3 cell-error matrices routed exactly.")


def matchings(graph):
    # Keys are colours, values are lists of right neighbours.
    while graph[0]:
        inv = {}

        def assign(left, tried):
            for t in graph[left]:
                if t in tried:
                    continue
                tried.add(t)
                if t not in inv or assign(inv[t], tried):
                    inv[t] = left
                    return True
            return False

        for j in range(len(graph)):
            assert assign(j, set())
        assert sorted(inv) == sorted(inv.values()) == list(range(len(graph)))
        for t, i in inv.items():
            graph[i].remove(t)
        yield inv


def lifted(n, b):
    r = n - 3
    # Original internal type list from the construction, repeated b times.
    internal = [1 + i % r for i in range(r*b)]
    graph = []
    p = 0
    for i in range(n-2):
        length = b - (i < b)
        graph.append(internal[p:p+length] + ([0] if i < b else []))
        assert len(graph[-1]) == len(set(graph[-1])) == b
        p += length
    assert p == len(internal)
    graph_edges = Counter((i, t) for i, row in enumerate(graph) for t in row)
    patterns = list(matchings(graph)) * 2
    assert len(patterns) == 2*b
    # Label each group by the endpoint of its spoke, group 2 is split.
    # The label b-1 denotes the triangle edge, the other labels individual spokes.
    stars = [0] * (2*b-3) + [1, 2, 3]
    spoke_counts = Counter()
    used = Counter()
    ext = Counter()
    for center in stars:
        labels = {}
        for g in (1, 2, 3):
            if center in (0, g):
                labels[g] = spoke_counts[g] // 2
                spoke_counts[g] += 1
            else:
                labels[g] = b-1
            ext[g, labels[g]] += 1
        pattern = next(m for m in patterns if m[0] == labels[2])
        patterns.remove(pattern)
        used.update((i, t) for t, i in pattern.items())
    assert not patterns
    assert all(ext[g, label] == 2 for g in (1, 2, 3) for label in range(b))
    assert used == graph_edges + graph_edges


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    rectangle_checks()
    trials = 0
    for n in range(4, 35):
        for b in range(2, n-1):
            lifted(n, b)
            trials += 1
    print(trials, "graphic examples checked at multiplicity two.")


def subset_tests():
    """Half-sums of four rainbow bases on minimum faces in binary rank three."""
    from itertools import combinations, combinations_with_replacement
    bases = [v for v in combinations(range(1, 8), 3) if v[0] ^ v[1] ^ v[2]]
    flats = [{a} for a in range(1, 8)] + [{a, b, a ^ b}
                                        for a, b in combinations(range(1, 8), 2)]
    configs = cases = holes = 0
    for rows in combinations_with_replacement(bases, 2):
        v = (1, 2, 4) + rows[0] + rows[1]
        tight = []
        for flat in flats:
            rank = 1 if len(flat) == 1 else 2
            if sum(x in flat for x in v) == 3*rank:
                tight.append((flat, rank))
        rb = []
        for i, j, k in product(range(3), range(3, 6), range(6, 9)):
            a, b, c = v[i], v[j], v[k]
            if len({a, b, c}) < 3 or not (a ^ b ^ c):
                continue
            if all(sum(x in f for x in (a, b, c)) == r for f, r in tight):
                # Use digits in base 16, so integer addition has no carries.
                rb.append(sum(16**t for t in (i, j, k)))
        w = sum(16**t for t in range(9))
        groups = {}
        sums = {a+b for a, b in combinations_with_replacement(rb, 2)}
        assert any(w-a in sums for a in rb)
        for s in sums:
            groups.setdefault(s & w, []).append(s)
        targets = {(s+t)//2 for g in groups.values()
                   for s, t in combinations_with_replacement(g, 2)}
        for target in targets - sums:
            holes += 1
            assert any(w+target-a-b in sums for a in rb for b in sums)
        cases += len(targets)
        configs += 1
    print(configs, "binary configurations checked,", cases,
          "half-sums tested,", holes, "holes repaired by one uniform layer.")


def parity_test():
    # Stars, indexed by center, are the only connected quotient choices.
    centers = []
    for mask in product((0, 1), repeat=3):
        edges = [({1, 2, 3} - {i} if mask[i-1] else {0, i}) for i in (1, 2, 3)]
        found = {0}
        for _ in range(3):
            for e in edges:
                if found & e:
                    found.update(e)
        if len(found) == 4:
            assert sum(mask) % 2 == 0
            centers.append(set.intersection(*edges).pop())
    assert sorted(centers) == [0, 1, 2, 3]
    print("All eight quotient choices verified for the parity obstruction.")


if __name__ == "__main__":
    subset_tests()
    parity_test()
