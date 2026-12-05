# NineWitness.py

<!-- proof-file: NineWitness.py -->
<!-- proof-sha256: 51dccad2d42173dfdc1d9dc8ff1a74908282c1c236372ca7bebe48bcc39b815b -->

~~~~python
"""Direct verification of the nine-axis face-minimal bridge obstruction."""

from collections import Counter
from itertools import combinations
from math import comb

N = 9
AXES = tuple(1 << i for i in range(N))
FULL = (1 << N) - 1
LOW_P = 4
LOW_Q = 11
CLOCK_AXES = (16, 32, 64, 128)
CLOCK_TOP = sum(CLOCK_AXES)
SWITCH = 256
RED = frozenset(
    {LOW_P}
    | {SWITCH | h | LOW_P for h in range(0, CLOCK_TOP + 1, 16) if h.bit_count() % 2}
    | {h | LOW_Q for h in range(0, CLOCK_TOP + 1, 16) if not h.bit_count() % 2}
    | {CLOCK_TOP | w for w in range(FULL + 1) if w & CLOCK_TOP == 0 and w.bit_count() % 2}
    | {(CLOCK_TOP | LOW_Q) ^ i ^ j for i in CLOCK_AXES for j in (1, 2, 4, 8)}
)
CUT_PATH = (0, 4, 20, 276, 308, 372, 373, 501, 503, 499, 507, 251, 235, 203, 139, 11, 3)


def submasks(mask):
    value = mask
    while True:
        yield value
        if value == 0:
            return
        value = (value - 1) & mask


def directions(mask):
    return tuple(axis for axis in AXES if axis & mask)


def exchange_check():
    for x in range(FULL + 1):
        for distance in range(1, 4):
            for axes in combinations(AXES, distance):
                if ((x ^ sum(axes)) in RED) != (x in RED):
                    continue
                for i in axes:
                    assert any(((x ^ i ^ j) in RED) == (x in RED)
                               for j in (0, *axes) if j != i), (x, i, axes)


def cut_component(x, free):
    reached = {x}
    pending = [x]
    axes = directions(free)
    while pending:
        u = pending.pop()
        for axis in axes:
            v = u ^ axis
            if v not in reached and (v in RED) != (u in RED):
                reached.add(v)
                pending.append(v)
    return reached


def small_witnesses():
    # A crossing component contains a red vertex. All its blue vertices
    # neighbor a red vertex since no cut edge joins two blue vertices.
    active = RED | {x ^ axis for x in RED for axis in AXES}
    short = {}
    for x in active:
        for i, j in combinations(AXES, 2):
            diff = i | j
            y = x ^ diff
            if x >= y or y not in active or (x in RED) != (y in RED):
                continue
            short[x, y] = tuple(
                free for free in (diff, *(diff | k for k in AXES if not k & diff))
                if y in cut_component(x, free)
            )
    return short


def count_failures():
    short = small_witnesses()
    red_in_face = {}
    for x in RED:
        for free in range(FULL + 1):
            if free.bit_count() >= 4:
                red_in_face.setdefault((free, x & ~free), []).append(x)

    failures = Counter()
    failures_by_face = Counter()
    full_bad = set()
    for (free, _), red in red_in_face.items():
        dim = free.bit_count()
        unseen = set(red)
        pairs = tuple(a | b for a, b in combinations(directions(free), 2))
        while unseen:
            component = cut_component(next(iter(unseen)), free)
            unseen.difference_update(component)
            bad_face = False
            for x in component:
                for delta in pairs:
                    y = x ^ delta
                    if x >= y or y not in component or (x in RED) != (y in RED):
                        continue
                    if any(axes & free == axes for axes in short[x, y]):
                        continue
                    bad_face = True
                    failures[dim] += 1
                    if free == FULL:
                        full_bad.add((x, y))
            if bad_face:
                failures_by_face[dim] += 1
    return failures, failures_by_face, full_bad


def main():
    assert len(RED) == 48 and all(x.bit_count() % 2 for x in RED)
    exchange_check()
    assert CUT_PATH[0] == 0 and CUT_PATH[-1] == 3
    assert all((x ^ y).bit_count() == 1 and (x in RED) != (y in RED)
               for x, y in zip(CUT_PATH, CUT_PATH[1:]))
    failures, fails_faces, full_pairs = count_failures()
    assert (0, 3) in full_pairs and len(full_pairs) == 12
    assert all(failures[d] == 0 for d in range(4, N))
    print("Checked ordinary exchange for both colors through distance three.")
    print("Cut path:", *CUT_PATH)
    for d in range(4, N + 1):
        print(d, "faces", comb(N, d) * (1 << (N-d)), "bad component-face incidences",
              fails_faces[d], "bad bridge pairs", failures[d])
    print("Full-cube bad pairs:", *sorted(full_pairs))


if __name__ == "__main__":
    main()
~~~~
