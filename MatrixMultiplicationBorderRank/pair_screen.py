"""Rank-r Borel apolar pair-space screen for 3x3 matrix multiplication."""

from collections import defaultdict, Counter
from itertools import combinations, product
import argparse


P = 1009
ROOTS = tuple((i, j) for i in range(3) for j in range(3) if i != j)
H = ((1, -1, 0), (0, 1, -1))


def model_states(t):
    # Three special Cartan lines are simple coroots and the highest coroot.
    # Generic states use a chosen point of the projective line for this screen.
    lines = ((1, -1, 0), (0, 1, -1), (1, 0, -1),
             (1, 1, -2), (2, -1, -1), (1, -2, 1), t)
    allowed = [(), *(tuple([v]) for v in lines), H]
    states = []
    for mask in range(1 << len(ROOTS)):
        roots = frozenset(root for k, root in enumerate(ROOTS) if mask & 1 << k)
        for cartan in allowed:
            if any(h[a] != h[b] and (a, b) not in roots for h in cartan for a, b in ((0, 1), (1, 2))):
                continue
            valid = True
            for i, j in roots:
                for a, b in ((0, 1), (1, 2)):
                    if (i, j) == (b, a):
                        h = tuple(int(k == a) - int(k == b) for k in range(3))
                        valid &= len(cartan) == 2 or cartan == (h,)
                    elif i == b:
                        valid &= (a, j) in roots
                    elif j == a:
                        valid &= (i, b) in roots
            if valid:
                states.append((roots, cartan))
    return states


def contained(x, y):
    r0, h0 = x
    r1, h1 = y
    return r0 <= r1 and (not h0 or len(h1) == 2 or h0 == h1)


def models(states, target):
    dimensions = [len(roots) + len(h) for roots, h in states]
    lower = [set(j for j, y in enumerate(states) if contained(y, x)) for x in states]
    all_ids = set(range(len(states)))
    partial = []

    def go(remaining):
        if len(partial) == 9:
            if remaining == 0:
                yield tuple(partial)
            return
        i, j = divmod(len(partial), 3)
        choices = all_ids
        if i:
            choices = lower[partial[(i - 1) * 3 + j]]
        if j:
            choices = choices & lower[partial[i * 3 + j - 1]]
        for s in sorted(choices):
            if dimensions[s] <= remaining:
                partial.append(s)
                yield from go(remaining - dimensions[s])
                partial.pop()

    yield from go(target)


def space(states, grid):
    # The outer order is descending dual U and ascending W.
    for pos, s in enumerate(grid):
        i, k = divmod(pos, 3)
        i = 2 - i
        roots, cartan = states[s]
        yield tuple((3 * i + j, 3 * j + k, 1) for j in range(3))
        for j, l in sorted(roots):
            yield ((3 * i + j, 3 * l + k, 1),)
        for coeff in cartan:
            yield tuple((3 * i + j, 3 * j + k, c) for j, c in enumerate(coeff) if c)


def rank_columns(columns):
    pivot = {}
    for sparse in columns:
        vector = {i: c % P for i, c in sparse.items() if c % P}
        while vector:
            i = min(vector)
            if i not in pivot:
                q = pow(vector[i], -1, P)
                pivot[i] = {j: v * q % P for j, v in vector.items()}
                break
            q = vector[i]
            for j, v in pivot[i].items():
                w = (vector.get(j, 0) - q * v) % P
                if w:
                    vector[j] = w
                else:
                    vector.pop(j, None)
    return len(pivot)


def wedge(a, b):
    return ((a, b), 1) if a < b else ((b, a), -1)


def wedge_columns(L, modes):
    for ab in L:
        for x, y in product(range(9) if 0 in modes else (None,),
                            range(9) if 1 in modes else (None,)):
            col = {}
            for a, b, coeff in ab:
                if x == a or y == b:
                    continue
                loc0, sign0 = (a, 1) if x is None else wedge(a, x)
                loc1, sign1 = (b, 1) if y is None else wedge(b, y)
                col[loc0, loc1] = coeff * sign0 * sign1
            yield col


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--rank', type=int, default=19)
    parser.add_argument('--show', action='store_true')
    args = parser.parse_args()
    r = args.rank
    t = (3, 5, -8)
    states = model_states(t)
    screen = Counter()
    for grid in models(states, r - 9):
        parameter = any(states[x][1] == (t,) for x in grid)
        screen['total', parameter] += 1
        L = tuple(space(states, grid))
        assert len(L) == r
        pass_cubic = all(rank_columns(wedge_columns(L, modes)) <= r * 8
                         for modes in ((0,), (1,)))
        if pass_cubic:
            screen['cubic', parameter] += 1
        square_rank = rank_columns(wedge_columns(L, (0, 1)))
        square_threshold = r * 64 - r * (r - 1) // 2
        if square_rank > square_threshold:
            screen['square excluded', parameter] += 1
            if pass_cubic:
                screen['cubic survivors square excluded', parameter] += 1
        elif pass_cubic:
            screen['survivors', parameter] += 1
            if args.show:
                print('survivor', square_rank, parameter, [states[x] for x in grid], flush=True)
    print(r, sorted(screen.items()))


if __name__ == '__main__':
    main()
