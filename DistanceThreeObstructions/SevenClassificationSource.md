# Seven-cube enumeration source

Save the code as SevenClassification.py next to Census.py and install python-sat. Run `python SevenClassification.py --certificate seven` to emit the formula and trace. [Four-cube census source](CensusSource.md)

```python
"""Exact seven-cube classification under paired distance-three exchange."""

import argparse
from collections import deque
from itertools import combinations, permutations, product
from pathlib import Path

from pysat.solvers import Solver

import Census


def coords(n):
    return tuple(1 << i for i in range(n))


def term(v, is_one):
    return (v + 1) if is_one else -(v + 1)


def translated(base, word):
    return [base ^ row for row in word]


def local_delta_three(n):
    # A singleton phase in a square must be isolated in its own phase.
    for x in range(1 << n):
        for i, j, k in combinations(coords(n), 3):
            for a, b, c in ((i, j, k), (i, k, j), (j, k, i)):
                candidates = (x ^ a, x ^ b, x ^ a ^ b)
                clause = [-(x + 1), *(z + 1 for z in candidates), -((x ^ c) + 1)]
                yield clause
                yield [-v for v in clause]


def full_four_face_condition():
    # A bad pair is 0, a^b after translating the face.  The two helpers
    # use different endpoints.
    clauses = set()
    for a, b in combinations(coords(4), 2):
        d = a ^ b
        rest = [k for k in coords(4) if not k & d]
        for e, f in (rest, rest[::-1]):
            for x in range(16):
                y = x ^ d
                if x > y:
                    continue
                ones = (x, y, x ^ e, y ^ f)
                zeros = (x ^ a, x ^ b, y ^ e, x ^ f)
                for corner in (x ^ a ^ e ^ f, x ^ b ^ e ^ f):
                    clause = tuple(sorted(
                        [-(z + 1) for z in (*ones, corner)] + [z + 1 for z in zeros]
                    ))
                    clauses.add(clause)
                    clauses.add(tuple(sorted(-v for v in clause)))
    return sorted(clauses)


def four_face_clauses(n):
    template = full_four_face_condition()
    for axes in combinations(coords(n), 4):
        outside = [b for b in coords(n) if b not in axes]
        projection = [sum(b for i, b in enumerate(axes) if 1 << i & x) for x in range(16)]
        for choice in product((0, 1), repeat=len(outside)):
            base = sum(b for b, bit in zip(outside, choice, strict=True) if bit)
            mapping = [None, *[v + 1 for v in translated(base, projection)]]
            for c in template:
                yield [mapping[v] if v > 0 else -mapping[-v] for v in c]


def distinguished_pair(n):
    for x in (0, 3, 4, 11):
        yield [x + 1]
    for x in (1, 2, 7, 8):
        yield [-x - 1]
    for helper in coords(n)[2:]:
        # Distinguished points 1 and 2 are active-axis holes and thus isolated.
        yield [(1 ^ helper) + 1]
        yield [(2 ^ helper) + 1]
        # No common helper for the two endpoints.
        yield [-helper - 1, -(3 ^ helper) - 1]


def component(n, color, x, face=None):
    seen = {x}
    predecessor = {}
    stack = deque([x])
    while stack:
        v = stack.popleft()
        for k in coords(n):
            u = v ^ k
            if u in color and u not in seen and (face is None or u in face):
                predecessor[u] = v
                seen.add(u)
                stack.append(u)
    return seen, predecessor


def check_four_face_encoding():
    """Cross-check every four-cube against the direct exchange and bridge tests."""
    local = tuple(local_delta_three(4))
    bridge = tuple(full_four_face_condition())
    rules = Census.mask_rules(Census.exchange_trials())[3]

    def clause_masks(clauses):
        return [(sum(1 << (v - 1) for v in c if v > 0),
                 sum(1 << (-v - 1) for v in c if v < 0)) for c in clauses]

    def matches(table, masks):
        return all(table & pos or table & neg != neg for pos, neg in masks)

    local_masks = clause_masks(local)
    bridge_masks = clause_masks(bridge)
    parity = sum(1 << x for x in range(16) if x.bit_count() % 2)
    qualified = 0
    for table in range(1 << 16):
        ordinary = Census.exchange_by_masks(table ^ parity, rules)
        assert matches(table, local_masks) == ordinary
        if ordinary:
            qualified += 1
            colors = [bool((table ^ parity) & (1 << x)) for x in range(16)]
            assert matches(table, bridge_masks) == (Census.graph_properties(colors)[1] is None)
    assert qualified == 1816


def orbit(n, phase):
    """Cube symmetries preserving the four distinguished directions as a set."""
    for flip in (0, 1):
        for swap in (0, 1):
            for order in permutations(range(4, n)):
                perm = (flip, 1 - flip, 2 + swap, 3 - swap, *order)
                yield frozenset(
                    sum(((x >> i) & 1) << perm[i] for i in range(n)) ^ (3 if swap else 0)
                    for x in phase
                )


def check_seven_support(support):
    """Test an explicit original coloring on every proper face by graph search."""
    n = 7
    axes = coords(n)
    all_rows = set(range(1 << n))
    red = set(support)
    phase = red ^ {x for x in all_rows if x.bit_count() % 2}
    for x in all_rows:
        for difference in combinations(axes, 3):
            y = x ^ difference[0] ^ difference[1] ^ difference[2]
            if (x in red) != (y in red):
                continue
            for first in difference:
                ends = (x ^ first, *(x ^ first ^ j for j in difference if j != first))
                assert any((z in red) == (x in red) for z in ends)

    for fixed in range(1 << n):
        if fixed.bit_count() > 3:
            continue
        for base in sorted({x & fixed for x in all_rows}):
            remaining = {x for x in all_rows if x & fixed == base}
            face = remaining.copy()
            failures = 0
            while remaining:
                root = min(remaining)
                color = phase if root in phase else all_rows - phase
                reach, _ = component(n, color, root, face)
                remaining -= reach
                for x, y in combinations(sorted(reach), 2):
                    diff = x ^ y
                    if diff.bit_count() != 2:
                        continue
                    for helper in axes:
                        if helper & (fixed | diff):
                            continue
                        candidate_face = {z for z in face if (z ^ x) & ~(diff | helper) == 0}
                        if y in component(n, color, x, candidate_face)[0]:
                            break
                    else:
                        failures += 1
            assert failures == (0 if fixed else 12)


def classify_seven(certificate):
    n = 7
    size = 1 << n
    clauses = [clause for family in (local_delta_three(n), four_face_clauses(n),
                                     distinguished_pair(n)) for clause in family]
    representatives = []
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        def add(clause):
            clauses.append(clause)
            solver.add_clause(clause)

        while solver.solve():
            phase = {literal - 1 for literal in solver.get_model() if literal > 0}
            left, _ = component(n, phase, 0)
            if 3 not in left:
                right, _ = component(n, phase, 3)
                for side in (left, right):
                    boundary = {x ^ k for x in side for k in coords(n)} - side
                    add([x + 1 for x in sorted(boundary)])
                continue
            representatives.append(phase)
            for table in sorted({tuple(sorted(t)) for t in orbit(n, phase)}):
                selected = set(table)
                add([term(x, x not in selected) for x in range(size)])

    if certificate:
        dimacs = certificate.with_suffix(".cnf")
        trace = certificate.with_suffix(".drup")
        with Solver(name="g4", bootstrap_with=clauses, with_proof=True) as solver:
            assert solver.solve() is False
            proof = solver.get_proof()
            assert proof and proof[-1] == "0"
        dimacs.write_text(f"p cnf {size} {len(clauses)}\n" +
                          "".join(" ".join(map(str, c)) + " 0\n" for c in clauses),
                          encoding="ascii")
        trace.write_text("\n".join(proof) + "\n", encoding="ascii")
        print(f"Unsatisfiability trace: {len(proof)} lines")

    odd = {x for x in range(size) if x.bit_count() % 2}
    supports = []
    for phase in representatives:
        minority = phase ^ odd
        if len(minority) > size // 2:
            minority = set(range(size)) - minority
        supports.append(tuple(sorted(minority)))
    return sorted(supports, key=len)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--certificate", type=Path, help="optional basename for DIMACS and DRUP files")
    args = parser.parse_args()
    check_four_face_encoding()
    base = {4, 11, 52, 59, 84, 91, 100, 107, 112, 115, 117, 118, 121, 122, 124, 127}
    expected = [tuple(sorted(base | extra)) for extra in (set(), {123}, {116, 123})]
    supports = classify_seven(args.certificate)
    # The solver may choose another equivalent representative. The support sizes
    # distinguish the classes and the explicit examples have independent checks.
    assert list(map(len, supports)) == list(map(len, expected)) == [16, 17, 18], supports
    for support in expected:
        check_seven_support(support)
        print(len(support), *support)


if __name__ == "__main__":
    main()
```
