"""Exact controls for ternary parity, balanced reflections, and fixed-chart distance."""

from itertools import combinations, product
from random import Random


def neg_parity(fields):
    return int(sum(value % 3 == 0 for value in fields) % 2)


def check_surrogate():
    independent = sum(neg_parity(values) for values in product(range(3), repeat=3))
    collinear = [
        sum(neg_parity((t, t + ell + q, t - ell + q))
            for t, ell in product(range(3), repeat=2))
        for q in range(3)
    ]
    assert independent == 13
    assert collinear == [7, 3, 3]


def delta(x, y):
    return tuple((a - b) % 3 for a, b in zip(x, y))


def split_norm(v):
    return sum(v[j] * v[j + 1] for j in range(0, len(v), 2)) % 3


def build_rows(vertices, norm):
    rows = []
    for x in vertices:
        bits = bytearray((len(vertices) + 7) // 8)
        for j, y in enumerate(vertices):
            if norm(delta(x, y)) == 0:
                bits[j // 8] |= 1 << (j % 8)
        rows.append(int.from_bytes(bits, "little"))
    return rows


def check_parity(d, num_samples=None):
    vertices = list(product(range(3), repeat=d))
    rows = build_rows(vertices, split_norm)
    total = len(vertices)
    if num_samples is None:
        triples = combinations(range(total), 3)
    else:
        rng = Random(7390 + d)
        index = {x: i for i, x in enumerate(vertices)}
        sample = [tuple(rng.sample(range(total), 3)) for _ in range(num_samples)]
        for a, b in (tuple(rng.sample(range(total), 2)) for _ in range(num_samples)):
            c = tuple((-x - y) % 3 for x, y in zip(vertices[a], vertices[b]))
            sample.append((a, b, index[c]))
        triples = sample
    checked = 0
    types = set()
    for a, b, c in triples:
        x, y, z = vertices[a], vertices[b], vertices[c]
        collinear = all((i + j + k) % 3 == 0 for i, j, k in zip(x, y, z))
        numerator = 13
        if collinear:
            numerator = 21 if split_norm(delta(x, y)) == 0 else 9
        types.add(numerator)
        observed = (rows[a] ^ rows[b] ^ rows[c]).bit_count()
        assert (27 * observed - numerator * total) ** 2 <= 42**2 * total
        checked += 1
    assert types == {9, 13, 21}
    return checked


def diagonal_norm(v):
    return (v[0] ** 2 - v[1] ** 2 + split_norm(v[2:])) % 3


def check_reflection(d):
    vertices = list(product(range(3), repeat=d))
    index = {x: i for i, x in enumerate(vertices)}
    rows = build_rows(vertices, diagonal_norm)
    k = 2 * ((d - 2) // 4)
    r = d - k - 1
    fibers = list(product(range(3), repeat=k))
    moved = set(fibers[:len(fibers) // 2])
    is_moved = [v[2:2 + k] in moved for v in vertices]
    placement = [
        index[((-v[0]) % 3, *v[1:])] if is_moved[j] else j
        for j, v in enumerate(vertices)
    ]
    assert sorted(placement) == list(range(len(vertices)))
    maximum = 0
    # Compute the contribution of each residual norm exactly, independently
    # of the direct comparison of the two labeled adjacency matrices.
    histogram = [0, 0, 0]
    for v in product(range(3), repeat=r):
        norm = (-v[0] ** 2 + split_norm(v[1:])) % 3
        histogram[norm] += 1
    for i, x in enumerate(vertices):
        expected = 0
        if x[0] != 0:
            for a in fibers:
                if (a in moved) == is_moved[i]:
                    continue
                correction = split_norm(delta(x[2:2 + k], a))
                for t in (1, 2):
                    expected += histogram[-((x[0] - t) ** 2 + correction) % 3]
                    expected += histogram[-((x[0] + t) ** 2 + correction) % 3]
        actual = 0
        for j, y in enumerate(vertices):
            first = (rows[i] >> j) & 1
            second = (rows[placement[i]] >> placement[j]) & 1
            if first != second:
                assert x[0] and y[0] and is_moved[i] != is_moved[j]
                actual += 1
        assert expected == actual
        maximum = max(maximum, actual)
    assert maximum > 0
    return maximum


def check_fixed_chart():
    for d in (4, 6, 8):
        changed = 0
        for v in product(range(3), repeat=d):
            q = split_norm(v)
            q_prime = (q + v[0] * v[2]) % 3
            changed += ((q == 0) != (q_prime == 0))
        assert 27 * changed == 8 * 3 ** d


if __name__ == "__main__":
    check_surrogate()
    count = check_parity(4) + check_parity(6, 2500)
    maximum = check_reflection(6)
    check_fixed_chart()
    print(f"{count} ternary neighborhood parity checks and three fixed-chart distances passed.")
    print(f"Balanced reflection in dimension 6 has maximum incident disagreement {maximum}.")
