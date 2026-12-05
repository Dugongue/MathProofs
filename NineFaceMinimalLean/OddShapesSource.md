# OddShapes.py

Save as OddShapes.py.

~~~~python
"""Geometric quotient and direct checking of every red-parent star choice."""

from argparse import ArgumentParser
from collections import Counter
from itertools import permutations
from pathlib import Path
from time import monotonic

import OddDirect as direct
import OddGeodesicReplay as geometric


def transforms():
    for low in permutations(range(4)):
        for high in permutations(range(4, 8)):
            perm = low + high
            yield tuple(sum(1 << perm[i] for i in range(8) if x >> i & 1)
                        for x in range(256))


def quotient(paths):
    tables = tuple(transforms())
    shapes = set()
    for path, _, _ in paths:
        translated = tuple(v ^ direct.P for v in path)
        reverse = tuple(v ^ 15 for v in reversed(translated))
        shape = min(tuple(t[v] for v in p) for t in tables for p in (translated, reverse))
        shapes.add(shape)
    return tuple(sorted(shapes, key=lambda seq: (len(seq), seq)))


def normalize(shape, first, second):
    """Put the failed even pair at 0,3 and its odd parents at 4,11."""
    other = [i for i in range(4) if i not in (first, second)]
    low = {first: 2, second: 3, other[0]: 0, other[1]: 1}
    axes = tuple(low[i] if i < 4 else i for i in range(8))

    def convert(x):
        base = x ^ (1 << first)
        return sum(1 << axes[i] for i in range(8) if base >> i & 1)

    return tuple(convert(v) for v in shape)


def forced(path):
    """Red and absent literals propagated along the normalized geodesic."""
    steps = [x ^ y for x, y in zip(path, path[1:])]
    red, absent = {4, 11}, {1, 2, 7, 8}
    for step in range(1, len(path)):
        red.add(path[step])
        if not geometric.maintain_labels(path[:step + 1], steps[:step], red, absent):
            return None
        distances = geometric.distances(red)
        if distances[path[step]] != step or distances.get(11, 21) < len(path) - 1:
            return None
        if any(11 in geometric.distances(red, a) for a in geometric.AXES[4:]):
            return None
    return sum(direct.BITS[v] for v in red), sum(direct.BITS[v] for v in absent)


def run(args):
    start = monotonic()
    paths = geometric.read_skeletons(args.skeletons)
    shapes = quotient(paths)
    assert len(shapes) == 32
    print("geometric shapes", dict(Counter(len(q) - 1 for q in shapes)), flush=True)
    tables = direct.Tables()
    total = Counter()
    proof_sizes = []
    for index, shape in enumerate(shapes):
        local = Counter()
        for i in range(4):
            for j in range(4):
                if i == j:
                    continue
                path = normalize(shape, i, j)
                assert path[0] == 4 and path[-1] == 11
                status = forced(path)
                if status is None:
                    local["immediate"] += 1
                    continue
                assert direct.branch(*status, len(path) - 1, tables, local, limit=10), (shape, i, j)
                local["proved"] += 1
        total.update(local)
        proof_sizes.append(local["branches"])
        print(index + 1, shape, local["immediate"], local["proved"],
              local["branches"], max((k[1] for k in local if isinstance(k, tuple) and k[0] == "depth"),
                                     default=0), flush=True)
    print("totals", dict(total), "largest shape proof", max(proof_sizes),
          "seconds", round(monotonic() - start, 3))


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("skeletons", type=Path)
    run(parser.parse_args())
~~~~
