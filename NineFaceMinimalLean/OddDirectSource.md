# OddDirect.py

Save as OddDirect.py.

~~~~python
"""Direct local implications for dimension eight with odd red support."""

from collections import Counter, deque
from functools import cache
from itertools import combinations
from pathlib import Path
from time import monotonic
import argparse

AXES = tuple(1 << i for i in range(8))
FULL = 255
P, Q = 4, 11
ODD = tuple(x for x in range(256) if x.bit_count() % 2)
PAIR_FLIPS = tuple(a | b for a, b in combinations(AXES, 2))
BITS = tuple(1 << x for x in range(256))
ALL = sum(BITS[x] for x in ODD)
NEAR = {x: sum(BITS[x ^ a] for a in PAIR_FLIPS) for x in ODD}


def rows(mask):
    while mask:
        lo = mask & -mask
        yield lo.bit_length() - 1
        mask ^= lo


def submasks(bits):
    item = bits
    while True:
        yield item
        if not item:
            return
        item = (item - 1) & bits


def short_options(x, y, free):
    delta = x ^ y
    mids = [BITS[x ^ a] for a in AXES if a & delta]
    helpers = [BITS[x ^ a] | BITS[y ^ a] for a in AXES if a & free and not a & delta]
    return tuple(mids + helpers)


def graph_closure(start, eligible):
    seen = start & eligible
    pending = seen
    while pending:
        vertex = pending & -pending
        pending ^= vertex
        children = NEAR[vertex.bit_length() - 1] & eligible & ~seen
        pending |= children
        seen |= children
    return seen


def distances(start, red, first=None):
    frontier = BITS[start]
    seen = frontier
    levels = [(frontier, first or 0)]
    distance = {}
    for level in range(129):
        if not frontier:
            break
        next_layer = 0
        neighborhood = 0
        for x in rows(frontier):
            neighborhood |= NEAR[x]
            distance[x] = level
        levels.append((frontier, neighborhood))
        frontier = neighborhood & red & ~seen
        seen |= frontier
    return distance, levels[1:]


def tiny_bridge(support):
    even = tuple(x for x in range(16) if x.bit_count() % 2 == 0)
    phase = support | set(even)

    def bfs(start, span):
        reached = {start}
        todo = [start]
        for x in todo:
            for i in (1, 2, 4, 8):
                if i & span and x ^ i in phase - reached:
                    reached.add(x ^ i)
                    todo.append(x ^ i)
        return reached

    for i, x in enumerate(even):
        full_reach = bfs(x, 15)
        for y in even[i + 1:]:
            delta = x ^ y
            if delta.bit_count() != 2 or y not in full_reach:
                continue
            if not any(y in bfs(x, delta | a) for a in (1, 2, 4, 8) if not a & delta):
                return False
    return True


class Tables:
    def __init__(self):
        self.face_rows = []
        self.occurrences = {v: [] for v in ODD}
        self.full_masks = {}
        self.options = {}
        for free in (sum(a) for a in combinations(AXES, 4)):
            for base in submasks(FULL ^ free):
                positions = tuple(BITS[base | span] for span in sorted(submasks(free))
                                  if (base | span).bit_count() % 2)
                index = len(self.face_rows)
                self.face_rows.append(positions)
                for row in positions:
                    self.occurrences[row.bit_length() - 1].append(index)

        odd_four = tuple(x for x in range(16) if x.bit_count() % 2)
        good = []
        for mask in range(256):
            support = {v for j, v in enumerate(odd_four) if mask >> j & 1}
            antipodal = sum(x ^ 15 in support for x in support)
            pattern = not (len(support) in (3, 4) and antipodal == 2)
            assert pattern == tiny_bridge(support)
            if pattern:
                good.append(mask)
        self.good = tuple(good)

    @cache
    def face_approval(self, has, lacks):
        admitted = [mask for mask in self.good if mask & has == has and mask & lacks == 0]
        if not admitted:
            return None
        common = 255
        possible = 0
        for mask in admitted:
            common &= mask
            possible |= mask
        return common, 255 ^ possible

    def face_mask(self, free, start):
        key = free, start & ~free
        if key not in self.full_masks:
            base = key[1]
            self.full_masks[key] = sum(BITS[base ^ v] for v in submasks(free)
                                       if (base ^ v).bit_count() % 2)
        return self.full_masks[key]

    def bridge_families(self, start, end, free):
        key = start, end, free
        if key not in self.options:
            a = tuple(axis for axis in AXES if axis & (start ^ end))
            self.options[key] = tuple(short_options(start ^ x, end ^ y, free)
                                      for x in a for y in a if x != y)
        return self.options[key]


def geodesic_rule(red, absent, length, tables):
    banned = 0
    dp, levels_p = distances(P, red)
    if dp[Q] < length:
        return None
    _, levels_q = distances(Q, red)
    # An unassigned red row can be forbidden when it would be the only
    # missing vertex of a route shorter than the geodesic.
    for i, (_, start_neighbors) in enumerate(levels_p):
        for j, (_, end_neighbors) in enumerate(levels_q):
            if i + j + 2 >= length:
                break
            banned |= start_neighbors & end_neighbors
    # The same implication applies to a route inside a facet, with no
    # length restriction. Forced rows are checked separately.
    for a in AXES[4:]:
        eligible = tables.face_mask(FULL ^ a, P)
        left = graph_closure(BITS[P], red & eligible)
        if left & BITS[Q]:
            return None
        right = graph_closure(BITS[Q], red & eligible)
        boundary_left = 0
        boundary_right = 0
        for v in rows(left):
            boundary_left |= NEAR[v]
        for v in rows(right):
            boundary_right |= NEAR[v]
        banned |= boundary_left & boundary_right & eligible
    return banned & ~red & ~absent


def forbidden_pairs(red, absent, length, tables):
    unknown = ALL & ~(red | absent)
    _, levels_p = distances(P, red)
    _, levels_q = distances(Q, red)
    pinned = []
    for a in AXES[4:]:
        face = tables.face_mask(FULL ^ a, P)
        left = graph_closure(BITS[P], red & face)
        right = graph_closure(BITS[Q], red & face)
        near_p = 0
        near_q = 0
        for x in rows(left):
            near_p |= NEAR[x]
        for y in rows(right):
            near_q |= NEAR[y]
        pinned.append((near_p & face, near_q & face))
    distances_p = {}
    distances_q = {}
    for d, (_, near) in enumerate(levels_p):
        for x in rows(near & unknown):
            distances_p.setdefault(x, d + 1)
    for d, (_, near) in enumerate(levels_q):
        for x in rows(near & unknown):
            distances_q.setdefault(x, d + 1)
    pairs = {BITS[a] | BITS[a ^ 3] for a in AXES[4:]}
    for x in rows(unknown):
        for y in rows(NEAR[x] & unknown & ~((1 << (x + 1)) - 1)):
            if (distances_p.get(x, 128) + 1 + distances_q.get(y, 128) < length
                or distances_p.get(y, 128) + 1 + distances_q.get(x, 128) < length
                or any((p & BITS[x] and q & BITS[y]) or (p & BITS[y] and q & BITS[x])
                       for p, q in pinned)):
                pairs.add(BITS[x] | BITS[y])
    return pairs


def bridge_rule(red, absent, tables, mode, banned_pairs=(), include_fours=False):
    added = 0
    choice = None
    reds = tuple(rows(red))
    for x, y in combinations(reds, 2):
        delta = x ^ y
        if delta.bit_count() != 4:
            continue
        remainder = FULL ^ delta
        faces = tuple(delta | e for e in submasks(remainder) if e != remainder and (e or include_fours))
        if mode == "facets":
            faces = tuple(free for free in faces if free.bit_count() == 7)
        # Small faces have fewer possible local helpers. Try them first.
        connected_in = []
        for free in reversed(faces):
            if any(span & free == span for span in connected_in):
                continue
            if not graph_closure(BITS[x], red & tables.face_mask(free, x)) & BITS[y]:
                continue
            connected_in.append(free)
            for index, options in enumerate(tables.bridge_families(x, y, free)):
                req = ALL
                alternatives = []
                for option in options:
                    if option & absent or option in banned_pairs:
                        continue
                    needed = option & ~red
                    if not needed:
                        req = 0
                        alternatives.clear()
                        break
                    req &= needed
                    alternatives.append(needed)
                if req == ALL:
                    return None, (x, y, free, index, ())
                added |= req
                if alternatives and not req:
                    action = (x, y, free, index, tuple(alternatives))
                    if choice is None or (len(alternatives), sum(m.bit_count() for m in alternatives),
                                           sum(m for m in alternatives)) < (
                                               len(choice[-1]), sum(m.bit_count() for m in choice[-1]),
                                               sum(choice[-1])):
                        choice = action
    return added, choice


def face_pattern(positions, red, absent):
    has = sum(1 << i for i, row in enumerate(positions) if row & red)
    lacks = sum(1 << i for i, row in enumerate(positions) if row & absent)
    return has, lacks


def saturate(red, absent, length, tables, mode, pairs=False):
    todo = deque()
    seen = set()

    def dirty(bits):
        for x in rows(bits):
            for face in tables.occurrences[x]:
                if face not in seen:
                    todo.append(face)
                    seen.add(face)

    def extend(more_red, more_absent):
        nonlocal red, absent
        fresh = (more_red & ~red) | (more_absent & ~absent)
        red |= more_red
        absent |= more_absent
        if red & absent:
            return False
        dirty(fresh)
        return True

    dirty(red | absent)
    times = Counter()
    while True:
        while todo:
            face = todo.popleft()
            seen.remove(face)
            positions = tables.face_rows[face]
            fit = tables.face_approval(*face_pattern(positions, red, absent))
            if fit is None:
                return red, absent, "four-face", times
            has, lacks = fit
            if not extend(sum(row for i, row in enumerate(positions) if has >> i & 1),
                          sum(row for i, row in enumerate(positions) if lacks >> i & 1)):
                return red, absent, "four-face", times
            times["four-face"] += 1

        more_absent = 0
        for a in AXES[4:]:
            if red & BITS[a]:
                more_absent |= BITS[a ^ 3]
            if red & BITS[a ^ 3]:
                more_absent |= BITS[a]
        if not extend(0, more_absent):
            return red, absent, "full short", times
        if todo:
            continue

        avoid = geodesic_rule(red, absent, length, tables)
        if avoid is None:
            return red, absent, "geodesic", times
        if avoid:
            times["geodesic"] += 1
            extend(0, avoid)
            continue

        if mode != "none":
            banned = forbidden_pairs(red, absent, length, tables) if pairs else ()
            required, _ = bridge_rule(red, absent, tables, mode, banned)
            if required is None:
                return red, absent, "proper bridge", times
            if required:
                times["proper bridge"] += 1
                extend(required, 0)
                continue
        return red, absent, None, times


def branch(red, absent, length, tables, statistics, depth=0, limit=12):
    red, absent, closure, times = saturate(red, absent, length, tables, "all", pairs=True)
    statistics["branches"] += 1
    statistics[("depth", depth)] += 1
    statistics.update(times)
    if closure:
        statistics[("close", closure)] += 1
        return True
    if depth >= limit:
        return False
    banned = forbidden_pairs(red, absent, length, tables)
    required, action = bridge_rule(red, absent, tables, "all", banned, include_fours=True)
    if required is None:
        statistics[("close", "four-face bridge")] += 1
        return True
    if required:
        return branch(red | required, absent, length, tables, statistics, depth + 1, limit)
    if action is None:
        print("WITNESS/invalid incomplete case", tuple(rows(red)), tuple(rows(absent)), flush=True)
        return False
    statistics[("arity", len(action[-1]))] += 1
    return all(branch(red | need, absent, length, tables, statistics, depth + 1, limit)
               for need in action[-1])


def data(file):
    for line in file.read_text(encoding="ascii").splitlines():
        path, red, absent = (list(map(int, item.split())) for item in line.split("|"))
        yield path, sum(BITS[x] for x in red), sum(BITS[x] for x in absent)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("skeletons", type=Path)
    parser.add_argument("--mode", choices=("none", "facets", "all"), default="all")
    parser.add_argument("--count", type=int, default=10000)
    parser.add_argument("--pairs", action="store_true")
    parser.add_argument("--branch", action="store_true")
    parser.add_argument("--depth", type=int, default=12)
    args = parser.parse_args()
    now = monotonic()
    tables = Tables()
    tally = Counter()
    operations = Counter()
    for n, (path, red, absent) in enumerate(data(args.skeletons)):
        if n == args.count:
            break
        if args.branch:
            statistics = Counter()
            closed = branch(red, absent, len(path) - 1, tables, statistics, limit=args.depth)
            tally[closed] += 1
            operations.update(statistics)
            if not closed:
                print("unclosed path", path, dict(statistics), flush=True)
        else:
            more_red, more_absent, closure, times = saturate(red, absent, len(path)-1, tables,
                                                            args.mode, args.pairs)
            tally[closure] += 1
            operations.update(times)
        if (n + 1) % 100 == 0:
            print(n + 1, dict(tally), round(monotonic()-now, 3), flush=True)
    print(dict(tally), dict(operations), round(monotonic()-now, 3))
~~~~
