# PathPrefilter.py

<!-- proof-file: PathPrefilter.py -->
<!-- proof-sha256: 9610c676e481f12f925d5f5de129fecab903c8ed808d4ce637f219da48af9908 -->

~~~~python
"""Necessary constraints on shortest paths attaining the 2n-2 axis bound."""
import argparse
from functools import cache
from pathlib import Path
import json
from time import monotonic


@cache
def topology(n):
    axes = tuple(1 << i for i in range(n))
    point_count = 1 << n
    neighbors = [[v ^ a for a in axes] for v in range(point_count)]
    return axes, neighbors


def candidates(path, n):
    axes, neighbors = topology(n)
    expected = path[0] ^ path[-1]
    first = path[0] ^ path[1]
    last = path[-2] ^ path[-1]
    if first == last or (first | last) & expected:
        return None
    forced_true = set(path)
    forced_false = set()
    forbids = set()
    for i, x in enumerate(path):
        for j in range(i + 4, len(path), 2):
            y = path[j]
            diff = x ^ y
            if diff.bit_count() != 2:
                continue
            for a in axes:
                if a & diff:
                    forced_false.add(x ^ a)
                elif j - i >= 6:
                    forbids.add(tuple(sorted((x ^ a, y ^ a))))
    while True:
        count = len(forced_false)
        for h in forced_false:
            forced_true.update(neighbors[h])
        if forced_false & forced_true:
            return None
        for a, b in forbids:
            if a in forced_true:
                forced_false.add(b)
            if b in forced_true:
                forced_false.add(a)
        if len(forced_false) == count:
            break
    for k in axes:
        if k & expected:
            continue
        component = {path[0]}
        pending = [path[0]]
        for x in pending:
            for y in neighbors[x]:
                if not y & k and y in forced_true and y not in component:
                    component.add(y)
                    pending.append(y)
        if path[-1] in component:
            return None
    return {"path": path, "one": sorted(forced_true), "zero": sorted(forced_false)}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("paths", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--n", type=int, default=8)
    args = parser.parse_args()
    start = monotonic()
    found = {}
    seen = 0
    for s in args.paths.read_text(encoding="ascii").splitlines():
        path = list(map(int, s.split()))
        seen += 1
        model = candidates(path, args.n)
        if model:
            found.setdefault((tuple(model["one"]), tuple(model["zero"])), model)
    args.output.write_text(json.dumps(list(found.values()), separators=(",", ":")), encoding="ascii")
    print(seen, "paths,", len(found), "distinct surviving forced phase assignments", monotonic() - start)


if __name__ == "__main__":
    main()
~~~~
