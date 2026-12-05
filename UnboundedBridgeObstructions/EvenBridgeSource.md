# Ten-dimensional verifier

Save the source as UnboundedBridge.py and run python UnboundedBridge.py.

```python
"""Check the first member of the unbounded bridge-obstruction family."""

from collections import defaultdict
from itertools import combinations
from math import comb

V_BITS = 4
N = V_BITS + 6
FULL = (1 << N) - 1
AXES = tuple(1 << i for i in range(N))
V_MASK = (1 << V_BITS) - 1


def red(x):
    if x.bit_count() % 2 == 0:
        return False
    low = x & 15
    first = (x >> 4) & 1
    last = (x >> 5) & 1
    middle = x >> 6
    return (
        (low == 4 and last == 0 and (middle == 0 or first == 1))
        or middle == V_MASK
        or (low == 11 and first == 0 and (middle == 0 or last == 1))
    )


def check_exchange(colors):
    for a, b, c in combinations(AXES, 3):
        diff = a | b | c
        for x, flag in enumerate(colors):
            if flag != colors[x ^ diff]:
                continue
            for i, j, k in ((a, b, c), (b, a, c), (c, a, b)):
                if flag not in (colors[x ^ i], colors[x ^ i ^ j], colors[x ^ i ^ k]):
                    raise AssertionError((x, x ^ diff, i))


def red_components(centers, neighbors):
    pending = set(centers)
    while pending:
        component = [pending.pop()]
        for x in component:
            reached = neighbors[x] & pending
            pending.difference_update(reached)
            component.extend(reached)
        yield component


def failed_bridges(centers, free_axes, neighbors, colors):
    failed = set()
    for component in red_components(centers, neighbors):
        even = {x ^ i for x in component for i in free_axes}
        for x in even:
            cut_directions = [i for i in free_axes if colors[x ^ i]]
            for a, b in combinations(free_axes, 2):
                y = x ^ a ^ b
                if y <= x or y not in even:
                    continue
                if a in cut_directions or b in cut_directions:
                    continue
                if not any(colors[y ^ i] for i in cut_directions):
                    failed.add((x, y))
    return failed


def main():
    colors = tuple(red(x) for x in range(1 << N))
    support = [x for x, is_red in enumerate(colors) if is_red]
    if len(support) != 50:
        raise AssertionError(len(support))
    check_exchange(colors)
    neighbors = {
        x: {y for y in support if (x ^ y).bit_count() == 2}
        for x in support
    }

    face_counts = defaultdict(int)
    tested_counts = defaultdict(int)
    failure_counts = defaultdict(int)
    for free in range(1 << N):
        dimension = free.bit_count()
        if dimension < 4:
            continue
        free_axes = [a for a in AXES if free & a]
        pinned = FULL ^ free
        buckets = defaultdict(list)
        for x in support:
            buckets[x & pinned].append(x)
        face_counts[dimension] += 1 << pinned.bit_count()
        tested_counts[dimension] += len(buckets)
        for base, centers in buckets.items():
            failures = failed_bridges(centers, free_axes, neighbors, colors)
            if failures and free != FULL:
                raise AssertionError((free, base, failures))
            failure_counts[dimension] += len(failures)
            if free == FULL and ((0, 3) not in failures or len(failures) != 12):
                raise AssertionError(failures)

    for d in range(4, N + 1):
        if face_counts[d] != comb(N, d) * (1 << (N - d)):
            raise AssertionError((d, face_counts[d]))
    print(f"Dimension {N}, red support {len(support)}, both distance-three axioms checked")
    print("dimension | faces | faces containing red | failed bridge pairs")
    for d in range(4, N + 1):
        print(d, face_counts[d], tested_counts[d], failure_counts[d], sep=" | ")


if __name__ == "__main__":
    main()
```
