from itertools import combinations, permutations, product
from random import Random


def quadratic(x, d, minus):
    standard = sum((x >> i & 3) == 3 for i in range(0, d, 2))
    anisotropic_pair = (x & 3).bit_count() if minus else 0
    return (standard + anisotropic_pair) % 2


def affine_reconstruct(rows):
    n = len(rows)
    mask = (1 << n) - 1
    d = (n - 1).bit_length()
    distance = n - (1 << (d - 1))
    components = {}
    slope_representatives = {}
    for i, j in combinations(range(n), 2):
        word = rows[i] ^ rows[j]
        for representative, values in components.items():
            hamming = (word ^ representative).bit_count()
            if 2 * min(hamming, n - hamming) <= distance:
                values.append(word if 2 * hamming < n else word ^ mask)
                break
        else:
            representative = word
            components[representative] = [word]
        if i == 0:
            slope_representatives[j] = representative

    code = {}
    for representative, values in components.items():
        word = 0
        for column in range(n):
            twice_ones = 2 * sum(word_value >> column & 1 for word_value in values)
            assert twice_ones != len(values)
            word |= (twice_ones > len(values)) << column
        code[representative] = word ^ (mask if word & 1 else 0)
    labels = [0] + [code[slope_representatives[j]] for j in range(1, n)]
    norms = []
    for row, label in zip(rows, labels):
        twice_ones = 2 * (row ^ rows[0] ^ label).bit_count()
        assert twice_ones != n
        norms.append(twice_ones > n)
    return set(code.values()) | {0}, labels, norms


def affine_controls():
    rng = Random(458021)
    checked = 0
    for d, minus in product((4, 6, 8), (False, True)):
        order = 1 << d
        for r in (0, order // 4, order // 2 - 1):
            survivors = rng.sample(range(order), order - r)
            n = len(survivors)
            e = (order // 2 - r - 1) // 8
            rows = [sum(quadratic(x ^ y, d, minus) << j for j, y in enumerate(survivors))
                    for x in survivors]
            observed = rows.copy()
            used = set()
            for _ in range(e):
                indices = rng.sample(range(n), n)
                for i, j in zip(indices[::2], indices[1::2]):
                    edge = tuple(sorted((i, j)))
                    if edge not in used:
                        used.add(edge)
                        observed[i] ^= 1 << j
                        observed[j] ^= 1 << i
            assert all((a ^ b).bit_count() <= e for a, b in zip(rows, observed))
            code, labels, norms = affine_reconstruct(observed)
            expected = rows[0]
            assert set(labels) <= code and len(code) == order and len(set(labels)) == n
            assert [int(norm) for norm in norms] == [expected >> j & 1 for j in range(n)]
            assert [label ^ expected ^ ((1 << n) - 1 if norm else 0)
                    for label, norm in zip(labels, norms)] == rows
            checked += 1
        v = next(x for x in range(order) if quadratic(x, d, minus))
        q = [quadratic(x, d, minus) for x in range(order)]
        linear = [q[x ^ v] ^ q[x] ^ q[v] for x in range(order)]
        assert sum(q[x] ^ linear[x] for x in range(order)) == order - sum(q)
        assert sum(value == 0 for value in linear) == order // 2
    print(f"affine reconstruction: {checked} promised cases, 6 sharp half-erasure witnesses")


def role_maps(k, bags):
    for roles in product((-1,) + tuple(bags), repeat=k):
        if set(roles) - {-1} == set(bags):
            yield roles


def resulting_components(bags, pair_colors):
    remaining = set(bags)
    parts = []
    while remaining:
        first = remaining.pop()
        part = {first}
        frontier = [first]
        while frontier:
            u = frontier.pop()
            for v in list(remaining):
                if pair_colors[frozenset((u, v))] == 2:
                    frontier.append(v)
                    part.add(v)
                    remaining.remove(v)
        parts.append(part)
    return parts


def bag_colors(bags, host_edges):
    result = {}
    for (i, left), (j, right) in combinations(bags.items(), 2):
        values = {frozenset((a, b)) in host_edges for a in left for b in right}
        result[frozenset((i, j))] = int(next(iter(values))) if len(values) == 1 else 2
    return result


def dp_count(n, edges, k, pattern, merges, induced):
    active = {i: {i} for i in range(n)}
    first_colors = bag_colors(active, edges)
    counts = {}
    for i in active:
        for role in range(k):
            placement = tuple(i if j == role else -1 for j in range(k))
            counts[placement] = 1
    for c, (a, b) in enumerate(merges, start=n):
        active[c] = active.pop(a) | active.pop(b)
        current = bag_colors(active, edges)
        for size in range(min(k, len(active))):
            for others in combinations(set(active) - {c}, size):
                bags = set(others) | {c}
                if len(resulting_components(bags, current)) != 1:
                    continue
                for roles in role_maps(k, sorted(bags)):
                    affected = [i for i, bag in enumerate(roles) if bag == c]
                    total = 0
                    for split in product((a, b), repeat=len(affected)):
                        old = list(roles)
                        for index, target in zip(affected, split):
                            old[index] = target
                        components = resulting_components(set(old) - {-1}, first_colors)
                        component = {u: i for i, part in enumerate(components) for u in part}
                        bad = False
                        for u, v in combinations((i for i in range(k) if old[i] != -1), 2):
                            x, y = old[u], old[v]
                            if component[x] == component[y]:
                                continue
                            edge = (u, v) in pattern
                            color = first_colors[frozenset((x, y))]
                            if (edge and color != 1) or (induced and not edge and color != 0):
                                bad = True
                                break
                        if bad:
                            continue
                        count = 1
                        for part in components:
                            count *= counts.get(tuple(u if u in part else -1 for u in old), 0)
                        total += count
                    counts[roles] = total
        first_colors = current
    (last,) = active
    return counts.get((last,) * k, 0)


def twin_width_controls():
    rng = Random(672303)
    n = 4
    possible_host_edges = [frozenset(pair) for pair in combinations(range(n), 2)]
    patterns = (
        (1, set()), (2, set()), (2, {(0, 1)}), (3, {(0, 1), (1, 2)}),
        (3, set(combinations(range(3), 2))), (4, {(0, 1), (1, 2), (2, 3), (0, 3)}),
    )
    checked = 0
    for flags in product((False, True), repeat=len(possible_host_edges)):
        edges = {edge for edge, flag in zip(possible_host_edges, flags) if flag}
        active = list(range(n))
        merges = []
        for new in range(n, 2 * n - 1):
            a, b = rng.sample(active, 2)
            active = [i for i in active if i not in (a, b)] + [new]
            merges.append((a, b))
        for (k, pattern), induced in product(patterns, (False, True)):
            expected = 0
            for images in permutations(range(n), k):
                present = {(i, j) for i, j in combinations(range(k), 2)
                           if frozenset((images[i], images[j])) in edges}
                expected += present == pattern if induced else pattern <= present
            assert dp_count(n, edges, k, pattern, merges, induced) == expected
            checked += 1
    print(f"twin-width exact counting: {checked} instances compared with brute force")


if __name__ == '__main__':
    affine_controls()
    twin_width_controls()
