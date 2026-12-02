"""Tangent test on the pure-quadratic truncation of the rank-17 apolar ideal."""

from fractions import Fraction
from itertools import product

from pair_screen import P, ROOTS, rank_columns, space


def constraints(states, grid):
    for pos, slot in enumerate(grid):
        i, k = divmod(pos, 3)
        i = 2 - i
        roots, h = states[slot]

        def at(j, l):
            return (3 * i + j) * 9 + 3 * l + k

        for j, l in ROOTS:
            if (j, l) not in roots:
                yield {at(j, l): 1}
        if not h:
            yield {at(0, 0): 1, at(2, 2): -1}
            yield {at(1, 1): 1, at(2, 2): -1}
        elif len(h) == 1:
            a, b, c = h[0]
            yield {at(j, j): x for j, x in enumerate((b - c, c - a, a - b)) if x}


def coordinate(pair, extra, mode):
    a, b = divmod(pair, 9)
    if mode == 0:
        return 81 * a + 9 * b + extra
    if mode == 1:
        return 81 * extra + 9 * a + b
    return 81 * b + 9 * extra + a


def expand(qs):
    rows = []
    label = []
    for mode, pair in enumerate(qs):
        for h, q in enumerate(pair):
            for extra in range(9):
                rows.append({coordinate(i, extra, mode): c for i, c in q.items()})
                label.append((mode, h, extra))
    return rows, label


def add_scaled(row, vector, factor, modulus):
    for i, v in vector.items():
        value = row.get(i, 0) + v * factor
        if modulus:
            value %= modulus
        if value:
            row[i] = value
        else:
            row.pop(i, None)


def eliminate(rows, *, modulus, track_relations=False):
    pivot = {}
    operations = {}
    relations = []
    for key, original in enumerate(rows):
        row = ({i: c % modulus for i, c in original.items() if c % modulus} if modulus
               else {i: Fraction(c) for i, c in original.items() if c})
        history = {key: 1} if track_relations else None
        new_pivot = False
        while row:
            j = min(row)
            c = row.pop(j)
            if j not in pivot:
                inv = pow(c, -1, modulus) if modulus else 1 / c
                pivot[j] = {i: x * inv % modulus if modulus else x * inv for i, x in row.items()}
                if track_relations:
                    operations[j] = {i: x * inv % modulus if modulus else x * inv for i, x in history.items()}
                new_pivot = True
                break
            add_scaled(row, pivot[j], -c, modulus)
            if track_relations:
                add_scaled(history, operations[j], -c, modulus)
        if track_relations and not new_pivot:
            relations.append(history)
    return pivot, relations


def coordinates_from_pivots(pivots, width):
    vectors = []
    ordered = sorted(pivots, reverse=True)
    for free in sorted(set(range(width)) - pivots.keys()):
        vector = {free: 1}
        for i in ordered:
            c = -sum(x * vector.get(j, 0) for j, x in pivots[i].items()) % P
            if c:
                vector[i] = c
        vectors.append(vector)
    return vectors


def coordinate_map(L):
    # Echelon vectors and the matching changes of coefficient coordinates.
    pivot = {}
    for key, basis in enumerate(L):
        row = {a * 9 + b: c % P for a, b, c in basis}
        old = {key: 1}
        while row:
            i = min(row)
            c = row.pop(i)
            if i not in pivot:
                inv = pow(c, -1, P)
                pivot[i] = ({j: x * inv % P for j, x in row.items()},
                            {j: x * inv % P for j, x in old.items()})
                break
            direction, change = pivot[i]
            add_scaled(row, direction, -c, P)
            add_scaled(old, change, -c, P)
    assert len(pivot) == len(L)

    def read(vector):
        vector = dict(vector)
        out = {}
        while vector:
            i = min(vector)
            c = vector.pop(i)
            direction, change = pivot[i]
            add_scaled(vector, direction, -c, P)
            add_scaled(out, change, c, P)
        return out

    return read


def slices(vector, mode, read):
    split = [{} for _ in range(9)]
    for i, c in vector.items():
        a, rem = divmod(i, 81)
        b, d = divmod(rem, 9)
        cyclic = (a, b, d)
        pair = cyclic[mode] * 9 + cyclic[(mode + 1) % 3]
        extra = cyclic[(mode + 2) % 3]
        split[extra][pair] = c
    return tuple(map(read, split))


def tangent_dimension_bound(states, grids, *, check_box=False):
    Ls = [tuple(space(states, grid)) for grid in grids]
    qs = [tuple(constraints(states, grid)) for grid in grids]
    r = len(Ls[0])
    assert all(len(q) == 81 - r for q in qs)
    rows, labels = expand(qs)
    modp_pivots, relations = eliminate(rows, modulus=P, track_relations=True)
    assert len(modp_pivots) == 729 - r
    rational_pivots, _ = eliminate(rows, modulus=None)
    if len(rational_pivots) > 729 - r:
        return -1
    assert rational_pivots.keys() == modp_pivots.keys()
    if check_box:
        box = {81 * a + 9 * b + c for a, b, c in product((3, 6), (3, 4, 6, 7), (6, 7))}
        multiplication = {81 * (3 * i + j) + 9 * (3 * j + k) + 3 * k + i
                          for i, j, k in product(range(3), repeat=3)}
        assert len(box) == 16 and multiplication - box
        assert all(box.isdisjoint(row) and sum(row.get(i, 0) for i in multiplication) == 0 for row in rows)
    # Select free coordinates from the same pivot positions in both fields.
    # Check that the pivot equations reduce coefficient-for-coefficient.
    for i, row in rational_pivots.items():
        modp = {j: x.numerator * pow(x.denominator, -1, P) % P for j, x in row.items()}
        assert {j: x for j, x in modp.items() if x} == modp_pivots[i]
    L111 = coordinates_from_pivots(modp_pivots, 729)
    assert len(L111) == r
    readers = tuple(map(coordinate_map, Ls))

    def compatibility():
        for w in L111:
            coordinates = [slices(w, i, readers[i]) for i in range(3)]
            for relation in relations:
                row = {}
                for j, weight in relation.items():
                    mode, h, extra = labels[j]
                    block = (mode * (81 - r) + h) * r
                    for l, c in coordinates[mode][extra].items():
                        key = block + l
                        row[key] = row.get(key, 0) + weight * c
                if row:
                    yield row

    return 3 * r * (81 - r) - rank_columns(compatibility())
