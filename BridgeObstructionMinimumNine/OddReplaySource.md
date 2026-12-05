# OddGeodesicReplay.py

<!-- proof-file: OddGeodesicReplay.py -->
<!-- proof-sha256: a186d8784a9949d0cfd6f3743bb08755aef5f29e07f8f0d4d369d3b71b8fafcb -->

~~~~python
"""Independent Python replay of the odd-red geodesic enumeration."""

from argparse import ArgumentParser
from collections import Counter, deque
from functools import cache
from itertools import combinations
from pathlib import Path

AXES = tuple(1 << i for i in range(8))
PAIRS = tuple(a | b for a, b in combinations(AXES, 2))
ODD = tuple(x for x in range(256) if x.bit_count() % 2)
NEAR = {x: frozenset(x ^ d for d in PAIRS) for x in ODD}
START, END = 4, 11
MAX_EDGES = 20


def distances(vertices, omitted=0):
    pending = deque([START])
    known = {START: 0}
    while pending:
        x = pending.popleft()
        for y in NEAR[x] & vertices:
            if y not in known and y & omitted == 0:
                known[y] = known[x] + 1
                pending.append(y)
    return known


def is_first_use(seen, step):
    for group in ((1, 2), (16, 32, 64, 128)):
        unused = [a for a in group if not a & seen]
        used_now = [a for a in unused if a & step]
        if used_now != unused[:len(used_now)]:
            return False
    return True


@cache
def necessary_middles(allowed, delta):
    if len(allowed) <= 1:
        return None
    options = [set(subset) for size in range(2, len(allowed) + 1)
               for subset in combinations(sorted(allowed), size)
               if size >= 3 or any(v ^ delta in subset for v in subset)]
    return set.intersection(*options) if options else None


def maintain_labels(path, steps, red, absent):
    y = path[-1]
    span = 0
    for i in range(len(path) - 2, -1, -1):
        span |= steps[i]
        x = path[i]
        delta = x ^ y
        gap = len(path) - 1 - i
        if gap >= 2 and delta.bit_count() < 4:
            return False
        if gap < 3 or delta.bit_count() != 4:
            continue
        absent.update(NEAR[x] & NEAR[y])
        if gap == 3:
            ext = span & ~delta
            if ext.bit_count() != 1:
                return False
            red.update(v ^ a ^ ext for v in (x, y) for a in AXES if a & delta)
        elif span != 255:
            return False

    while True:
        before = frozenset(red)
        for a in AXES[4:]:
            if a in red:
                absent.add(a ^ 3)
            if a ^ 3 in red:
                absent.add(a)
        if red & absent:
            return False
        for x, y in zip(path, path[2:]):
            possibles = (NEAR[x] & NEAR[y]) - absent
            required = necessary_middles(possibles, x ^ y)
            if required is None:
                return False
            red.update(required)
        if red == before:
            return True


def paths(lower):
    visits = Counter()
    end_rows = set()

    def search(path, steps, active, red, absent, limit):
        depth = len(steps)
        visits[depth] += 1
        x = path[-1]
        if x == END:
            if active == 255 and depth >= lower:
                end_rows.add((tuple(path), tuple(sorted(red)), tuple(sorted(absent))))
            return
        # Every coordinate not yet used and currently equal to the final
        # coordinate needs at least two flips before the process can finish.
        needed = (x ^ END).bit_count() + 2 * ((255 ^ active) & ~(x ^ END)).bit_count()
        if depth >= limit or needed > 2 * (limit - depth):
            return
        options = NEAR[x] if END not in NEAR[x] else (END,)
        for y in options:
            if y in absent or not is_first_use(active, x ^ y):
                continue
            q = path + [y]
            s = steps + [x ^ y]
            new_red = red | {y}
            new_absent = set(absent)
            if not maintain_labels(q, s, new_red, new_absent):
                continue
            force_dist = distances(new_red)
            if force_dist[y] != depth + 1:
                continue
            end_dist = force_dist.get(END, MAX_EDGES + 1)
            if end_dist <= MAX_EDGES:
                if end_dist < lower or any(END in distances(new_red, a) for a in AXES[4:]):
                    continue
            search(q, s, active | (x ^ y), new_red, new_absent, min(limit, end_dist))

    search([START], [], 0, {START, END}, {1, 2, 7, 8}, MAX_EDGES)
    return visits, end_rows


def read_skeletons(file):
    return {tuple(tuple(map(int, data.split())) for data in row.split("|"))
            for row in file.read_text(encoding="ascii").splitlines()}


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("skeletons", type=Path)
    parser.add_argument("--lower", type=int, default=6)
    args = parser.parse_args()
    visited, result = paths(args.lower)
    assert result == read_skeletons(args.skeletons)
    print("visited", sum(visited.values()), "highest depth", max(visited))
    print("terminal lengths", sorted(Counter(len(path)-1 for path, _, _ in result).items()))
    print("C++ and Python agree on every terminal path and forced literal.")
~~~~
