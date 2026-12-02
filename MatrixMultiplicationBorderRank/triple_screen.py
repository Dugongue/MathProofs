"""Cyclic (111) compatibility screen for Borel apolar pair candidates."""

import argparse
from collections import Counter
from itertools import product

from pair_screen import P, models, model_states, rank_columns, space, wedge, wedge_columns
from mixed_square import columns_left, columns_right, group_columns, screen
from tangent_screen import eliminate, tangent_dimension_bound


def build(states, grid, perm):
    mask = 0
    equal = []
    linear = []
    for pos, s in enumerate(grid):
        i, k = divmod(pos, 3)
        i = 2 - i
        roots, cartan = states[s]
        for c in range(9):
            def at(j, l):
                idx = (3 * i + j, 3 * l + k, c)
                return sum(9 ** (2 - v) * idx[(v - perm) % 3] for v in range(3))
            for j, l in roots:
                mask |= 1 << at(j, l)
            diagonal = tuple(at(j, j) for j in range(3))
            for point in diagonal:
                mask |= 1 << point
            if not cartan:
                equal.append(diagonal)
            elif len(cartan) == 1:
                h0, h1, h2 = cartan[0]
                linear.append(tuple(zip(diagonal, (h1 - h2, h2 - h0, h0 - h1))))
    return mask, equal, linear


def nonzero_bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask -= bit


def intersection(items, threshold=0, basis=False):
    mask = items[0][0]
    for other in items[1:]:
        mask &= other[0]
    d = mask.bit_count()
    if d < threshold:
        return (d, []) if basis else d
    zero = 729
    parent = {i: i for i in nonzero_bits(mask)}
    parent[zero] = zero

    def top(i):
        j = parent.get(i, zero)
        while i != j and j != zero:
            i = j
            j = parent[i]
        return j

    for _, equal, _ in items:
        for x, y, z in equal:
            p, q, s = top(x), top(y), top(z)
            lo, hi = min(p, q, s), max(p, q, s)
            mid = p + q + s - lo - hi
            if hi != lo:
                parent[lo] = hi
                d -= 1
                if mid != lo and mid != hi:
                    parent[mid] = hi
                    d -= 1
                if d < threshold:
                    return (d, []) if basis else d
    equations = []
    for _, _, linear in items:
        for equation in linear:
            row = {}
            for i, coefficient in equation:
                j = top(i)
                if j != zero:
                    row[j] = row.get(j, 0) + coefficient
            if any(row.values()):
                equations.append(row)
    if not basis:
        return d - rank_columns(equations)

    classes = {}
    for i in parent:
        j = top(i)
        if j != zero:
            classes.setdefault(j, []).append(i)
    pivots = {}
    for equation in equations:
        row = {j: v % P for j, v in equation.items() if v % P}
        while row:
            j = min(row)
            if j not in pivots:
                inv = pow(row.pop(j), -1, P)
                pivots[j] = {k: v * inv % P for k, v in row.items()}
                break
            shift = row.pop(j)
            for k, v in pivots[j].items():
                value = (row.get(k, 0) - v * shift) % P
                if value:
                    row[k] = value
                else:
                    row.pop(k, None)
    vectors = []
    for j in classes.keys() - pivots.keys():
        vector = {j: 1}
        for k in sorted(pivots, reverse=True):
            v = -sum(c * vector.get(l, 0) for l, c in pivots[k].items()) % P
            if v:
                vector[k] = v
        vectors.append({k: v for l, v in vector.items() for k in classes[l]})
    assert len(vectors) == d - len(pivots)
    return len(vectors), vectors


def degree_four_rank(L, mode):
    def columns():
        for vector, x in product(L, range(9)):
            out = {}
            for at, c in vector.items():
                a, rem = divmod(at, 81)
                b, z = divmod(rem, 9)
                pos = [a, b, z]
                if pos[mode] != x:
                    pos[mode], sign = wedge(pos[mode], x)
                    out[tuple(pos)] = c * sign
            yield out
    return rank_columns(columns())


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--rank', type=int, default=17)
    parser.add_argument('--sample', action='store_true')
    parser.add_argument('--mixed-square', action='store_true')
    parser.add_argument('--degree-four', action='store_true')
    parser.add_argument('--tangent', action='store_true')
    parser.add_argument('--exact-pairs', action='store_true')
    args = parser.parse_args()
    r = args.rank
    t = (3, 5, -8)
    states = model_states(t)
    survivors = []
    for grid in models(states, r - 9):
        if any(states[x][1] == (t,) for x in grid):
            continue
        L = tuple(space(states, grid))
        if any(rank_columns(wedge_columns(L, modes)) > r * 8 for modes in ((0,), (1,))):
            continue
        if rank_columns(wedge_columns(L, (0, 1))) > r * 64 - r * (r - 1) // 2:
            continue
        if args.exact_pairs:
            for modes, bound in (((0,), r * 8), ((1,), r * 8),
                                 ((0, 1), r * 64 - r * (r - 1) // 2)):
                pivots, _ = eliminate(wedge_columns(L, modes), modulus=None)
                assert len(pivots) <= bound, (grid, modes, len(pivots), bound)
        survivors.append(grid)
    print('fixed pair candidates', len(survivors), flush=True)
    model0, model1, model2 = ([build(states, g, perm) for g in survivors] for perm in range(3))
    pair_ok = [[j for j, y in enumerate(model1) if intersection((x, y), r) >= r] for x in model0]
    pair_ok = [set(js) for js in pair_ok]
    print('compatible adjacent pairs', sum(map(len, pair_ok)), flush=True)
    if args.mixed_square:
        spaces = [tuple(space(states, grid)) for grid in survivors]
        columns0 = [group_columns(columns_left(L)) for L in spaces]
        columns1 = [group_columns(columns_right(L)) for L in spaces]
        for i, js in enumerate(pair_ok):
            pair_ok[i] = {j for j in js if screen(columns0[i], columns1[j], r * (137 - r))}
        print('compatible adjacent pairs after mixed square test', sum(map(len, pair_ok)), flush=True)
    passed = Counter()
    passed_four = Counter()
    passed_shapes = set()
    tangents = Counter()
    orbits = []
    for i, js in enumerate(pair_ok):
        for j in sorted(js):
            for k in sorted(pair_ok[j]):
                if i not in pair_ok[k]:
                    continue
                triple = model0[i], model1[j], model2[k]
                d = intersection(triple, r)
                if d >= r:
                    passed[d] += 1
                    passed_shapes.update((i, j, k))
                    if (i, j, k) == min((i, j, k), (j, k, i), (k, i, j)):
                        orbits.append((i, j, k))
                        if args.tangent:
                            bound = tangent_dimension_bound(states, tuple(survivors[v] for v in (i, j, k)),
                                                            check_box=r == 17 and (i, j) == (0, 8))
                            tangents[bound] += 1
                            print('tangent', (i, j, k), bound, flush=True)
                    if args.degree_four:
                        _, L = intersection(triple, r, basis=True)
                        ds = tuple(9 * d - degree_four_rank(L, mode) for mode in range(3))
                        if min(ds) >= r:
                            passed_four[ds] += 1
                            if args.sample and sum(passed_four.values()) <= 5:
                                print('degree four example', ds, (i, j, k), flush=True)
                    if args.sample and sum(passed.values()) <= 5:
                        print('example', d, (i, j, k), flush=True)
                        for q in (i, j, k):
                            print([states[x] for x in survivors[q]], flush=True)
    print('triple intersection dimensions at least r', dict(sorted(passed.items())), len(passed_shapes))
    print('cyclic orbit representatives', orbits)
    if r == 17 and not args.mixed_square:
        assert len(survivors) == 55
        assert passed == {17: 87}
        assert orbits == [(0, 8, k) for k in range(26, 55)]
    if args.degree_four:
        print('degree four survivors', sum(passed_four.values()), dict(sorted(passed_four.items())))
    if args.tangent:
        print('tangent upper bounds by cyclic orbit', dict(sorted(tangents.items())))


if __name__ == '__main__':
    main()
