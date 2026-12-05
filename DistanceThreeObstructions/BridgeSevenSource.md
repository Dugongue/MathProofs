# Sixteen-point bridge obstruction verifier

Save the code as BridgeSeven.py and run `python BridgeSeven.py`.

```python
"""Verify the seven-coordinate face-minimal bridge obstruction."""

from collections import Counter
from itertools import combinations

ARITY = 7
AXES = tuple(1 << i for i in range(ARITY))
POINTS = tuple(range(1 << ARITY))
FULL_FACE = (1 << ARITY) - 1
CUT_PATH = (0, 4, 20, 52, 53, 117, 119, 115, 123, 107, 75, 11, 3)


def red(x):
    low = x & 15
    high = x >> 4
    first_part = high.bit_count() % 2 == 0 and low in (4, 11)
    second_part = high == 7 and low.bit_count() % 2 == 0
    return first_part or second_part


def phase(x):
    # This is the xor of tuple parity with the label 0 for red and 1 for blue.
    return red(x) == bool(x.bit_count() % 2)


def directions(mask):
    return tuple(axis for axis in AXES if axis & mask)


def submasks(mask):
    part = mask
    while True:
        yield part
        if not part:
            return
        part = (part - 1) & mask


def check_ordinary_exchange():
    for x in POINTS:
        for y in POINTS:
            delta = directions(x ^ y)
            if red(x) != red(y) or (red(x) and len(delta) > 3):
                continue
            for i in delta:
                assert red(x ^ i) == red(x) or any(
                    j != i and red(x ^ i ^ j) == red(x) for j in delta
                ), (x, y, i)


def phase_components(free, base):
    axes = directions(free)
    unseen = {base | part for part in submasks(free)}
    while unseen:
        x = unseen.pop()
        component = {x}
        pending = [x]
        while pending:
            current = pending.pop()
            for k in axes:
                other = current ^ k
                if other in unseen and phase(other) == phase(current):
                    unseen.remove(other)
                    component.add(other)
                    pending.append(other)
        yield component


def short_witness(x, y, free):
    a, b = directions(x ^ y)
    current_phase = phase(x)
    if any(phase(x ^ i) == current_phase for i in (a, b)):
        return True
    for k in directions(free ^ (a | b)):
        if phase(x ^ k) != current_phase or phase(y ^ k) != current_phase:
            continue
        if any(phase(x ^ i ^ k) == current_phase for i in (a, b)):
            return True
    return False


def face_report(free, base):
    failed_bridges = set()
    failed_even_colors = set()
    for component in phase_components(free, base):
        for x, y in combinations(sorted(component), 2):
            delta = directions(x ^ y)
            if len(delta) == 2 and not short_witness(x, y, free):
                failed_bridges.add((x, y))
            if len(delta) < 4 or len(delta) % 2:
                continue
            for start in (x, y):
                if any(
                    all(j == i or start ^ i ^ j not in component for j in delta)
                    for i in delta
                ):
                    failed_even_colors.add("red" if red(start) else "blue")
    return failed_bridges, failed_even_colors


def main():
    support = tuple(x for x in POINTS if red(x))
    assert len(support) == 16 and all(x.bit_count() % 2 for x in support)
    check_ordinary_exchange()

    assert CUT_PATH[0] == 0 and CUT_PATH[-1] == 3
    assert all(phase(x) for x in CUT_PATH)
    assert all((x ^ y).bit_count() == 1 for x, y in zip(CUT_PATH, CUT_PATH[1:]))
    assert not short_witness(0, 3, FULL_FACE)

    face_count = Counter()
    bridge_count = Counter()
    red_even_count = Counter()
    blue_even_count = Counter()
    either_even_count = Counter()
    for free in submasks(FULL_FACE):
        dim = free.bit_count()
        if dim < 4:
            # The entire face itself is a short witness.
            continue
        for base in submasks(FULL_FACE ^ free):
            face_count[dim] += 1
            bridges, even = face_report(free, base)
            bridge_count[dim] += len(bridges)
            red_even_count[dim] += "red" in even
            blue_even_count[dim] += "blue" in even
            either_even_count[dim] += bool(even)

    assert [face_count[k] for k in range(4, 8)] == [280, 84, 14, 1]
    assert [bridge_count[k] for k in range(4, 8)] == [0, 0, 0, 12]
    assert [red_even_count[k] for k in range(4, 8)] == [32, 39, 11, 1]
    assert [blue_even_count[k] for k in range(4, 8)] == [0, 36, 11, 1]
    assert [either_even_count[k] for k in range(4, 8)] == [32, 39, 11, 1]

    print("Red support:", *support)
    print("Ordinary exchange checked through distance three in red and at all distances in blue.")
    print("Cut path:", *CUT_PATH)
    print("Dimension | faces | failed bridge pairs | red even | blue even | either even")
    for dim in range(4, 8):
        print(dim, face_count[dim], bridge_count[dim], red_even_count[dim],
              blue_even_count[dim], either_even_count[dim], sep=" | ")


if __name__ == "__main__":
    main()
```
