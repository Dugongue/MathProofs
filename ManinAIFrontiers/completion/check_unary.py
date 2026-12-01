import sys
from functools import cmp_to_key
from itertools import combinations, product
from math import gcd
from random import Random

sys.dont_write_bytecode = True

from check import (
    bezout,
    determinant,
    dot,
    edge,
    fibonacci,
    inverse,
    multiply,
    realize_directions,
    unipotent,
    verify_labels,
)


def apply(matrix, v):
    return tuple(dot(row, v) for row in matrix)


def signed_primitive_patch(u, v):
    d = determinant(u, v)
    assert d
    sign = 1 if d > 0 else -1
    m = abs(d)
    s, t = bezout(*u)
    frame = ((u[0], -t), (u[1], s))
    translated, denominator = apply(inverse(frame), (sign * v[0], sign * v[1]))
    assert denominator == m
    a = translated % m
    inverse_transform = multiply(frame, unipotent((translated - a) // m))

    left, right = (1, 0), (0, 1)
    steps = []
    if a == 0:
        assert m == 1
        target = right
    else:
        t, s = a, m
        while True:
            inserted = left[0] + right[0], left[1] + right[1]
            steps.append((left, right, inserted))
            if t == s:
                assert t == 1
                target = inserted
                break
            if t > s:
                right = inserted
                t -= s
            else:
                left = inserted
                s -= t
    assert len(steps) <= max(0, a + m - 1)
    initial = apply(inverse_transform, (1, 0)), apply(inverse_transform, (0, 1))
    assert initial[0] == u
    assert apply(inverse_transform, target) == (sign * v[0], sign * v[1])
    assert target == (a, m)
    signed_steps = [tuple(apply(inverse_transform, x) for x in step) for step in steps]
    return initial, signed_steps


def canonical(v):
    x, y = v
    sign = 1 if y > 0 or (y == 0 and x > 0) else -1
    return (sign * x, sign * y), sign


def compress_witness(data, rows, columns, preserve_exact_rank=False):
    vectors = rows + [(-y, x) for x, y in columns]
    observations = [
        (i, len(rows) + j, value)
        for i, row in enumerate(data)
        for j, value in enumerate(row)
        if value is not None
    ]
    active = {vertex for a, b, value in observations if value for vertex in (a, b)}
    retained = set(active)
    if preserve_exact_rank:
        retained.update(i for i, v in enumerate(vectors) if v != (0, 0))

    contents = {i: gcd(*vectors[i]) for i in retained}
    primitive = {i: tuple(x // contents[i] for x in vectors[i]) for i in retained}
    signed_edges = set()
    patches = []
    primitive_label_sum = 0
    for a, b, value in observations:
        if not value:
            continue
        u, v = primitive[a], primitive[b]
        primitive_label_sum += abs(determinant(u, v))
        base, steps = signed_primitive_patch(u, v)
        patches.append((base, steps))
        signed_edges.add(base)
        for left, right, inserted in steps:
            signed_edges.update(((left, right), (left, inserted), (inserted, right)))
    assert all(determinant(a, b) == 1 for a, b in signed_edges)

    all_vectors = set(primitive.values()) | {v for e in signed_edges for v in e}
    canonical_vectors = {canonical(v)[0] for v in all_vectors}
    order = sorted(canonical_vectors, key=cmp_to_key(lambda a, b: -determinant(a, b)))
    assert len(order) <= len(retained) + 2 * primitive_label_sum
    indices = {v: i for i, v in enumerate(order)}
    mark = {edge(indices[canonical(a)[0]], indices[canonical(b)[0]]) for a, b in signed_edges}
    realization = realize_directions(len(order), mark)

    def remap(v):
        direction, sign = canonical(v)
        return tuple(sign * x for x in realization[indices[direction]])

    for _, steps in patches:
        for left, right, inserted in steps:
            assert remap(inserted) == tuple(a + b for a, b in zip(remap(left), remap(right)))

    def final_factor(i):
        if i not in retained:
            return 0, 0
        content = contents[i] if i in active else 1
        return tuple(content * x for x in remap(primitive[i]))

    row_factors = [final_factor(i) for i in range(len(rows))]
    rotated_columns = [final_factor(len(rows) + j) for j in range(len(columns))]
    column_factors = [(y, -x) for x, y in rotated_columns]
    assert verify_labels(data, row_factors, column_factors)
    if preserve_exact_rank:
        assert any(determinant(u, v) for u, v in combinations(row_factors, 2))
        assert any(determinant(u, v) for u, v in combinations(column_factors, 2))
    absolute_labels = [abs(value) for _, _, value in observations]
    bound = max([1] + absolute_labels) * fibonacci(max(1, len(retained) + 2 * sum(absolute_labels) - 1))
    assert all(abs(x) <= bound for v in row_factors + column_factors for x in v)


def main():
    patches = 0
    for d in range(1, 46):
        for a in range(d):
            if gcd(a, d) != 1:
                continue
            for sign in (-1, 1):
                transform = ((7, 2), (3, 1))
                u = apply(transform, (1, 0))
                v = apply(transform, (sign * a, sign * d))
                signed_primitive_patch(u, v)
                patches += 1

    for value in (-128, 128):
        compress_witness([[value]], [(1, 0)], [(value, -1)])
    compress_witness([[None, 0], [0, None]], [(6, 0), (0, 9)], [(10, 0), (0, 5)], True)

    rng = Random(92147)
    samples = list(product(range(-4, 5), repeat=2))
    for _ in range(100):
        rows = rng.choices(samples, k=rng.randint(2, 6))
        columns = rng.choices(samples, k=rng.randint(2, 6))
        data = [
            [dot(row, column) if rng.randrange(3) == 0 else None for column in columns]
            for row in rows
        ]
        compress_witness(data, rows, columns)

    print(f"Verified {patches} signed primitive patches through absolute determinant 45.")
    print("Compressed both signed determinant 128 controls and the exact-rank all-zero-label control.")
    print("Reconstructed 100 arbitrary integer-label partial matrices from bounded primitive patches.")


if __name__ == "__main__":
    main()
