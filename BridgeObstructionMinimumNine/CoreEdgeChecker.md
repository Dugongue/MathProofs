# CoreEdgeCheckQW.py

<!-- proof-file: CoreEdgeCheckQW.py -->
<!-- proof-sha256: dcbb873681ae427ce6206e2778eb1a579a95a65d2c2c8c16063429d72f9abf35 -->

~~~~python
"""Replay the compact eight-cube core-edge certificates with Python stdlib."""

from __future__ import annotations

import argparse
from itertools import combinations, permutations
from pathlib import Path

AXES = (1, 2, 4, 8, 16, 32, 64, 128)
LOW, HIGH = AXES[:4], AXES[4:]
P, Q = 4, 11
U = tuple(P ^ axis for axis in LOW)
V = tuple(Q ^ axis for axis in LOW)
CORE = frozenset((P, Q, *U, *V))
OPPOSITE = (
    (49, 113), (116, 244), (112, 240), (113, 241),
    (116, 112), (112, 113), (244, 240), (240, 241),
)
ROWS = tuple(range(256))
RADIAL_CASES = frozenset((0, 3, 5))


def submasks(mask):
    current = mask
    while True:
        yield current
        if not current:
            return
        current = (current - 1) & mask


def allowed_centers():
    return tuple(x for x in ROWS if x in (P, Q) or
                 (x >> 4).bit_count() >= 2 or
                 ((x >> 4).bit_count() == 1 and (x & 15).bit_count() % 2))


def edge_radius(edge):
    return {v for v in ROWS if min((v ^ end).bit_count() for end in edge) <= 2}


def local_four_patterns():
    out = set()
    for a, b in combinations(LOW, 2):
        e, f = (i for i in LOW if i not in (a, b))
        for e, f in ((e, f), (f, e)):
            for x in range(16):
                y = x ^ a ^ b
                if x > y:
                    continue
                positive = (x ^ a, x ^ b, y ^ e, x ^ f)
                start = (x, y, x ^ e, y ^ f)
                for corner in (x ^ a ^ e ^ f, x ^ b ^ e ^ f):
                    clause = tuple(sorted([
                        *[v + 1 for v in positive],
                        *[-v - 1 for v in (*start, corner)],
                    ]))
                    out.add(clause)
    return sorted(out)


class Formula:
    def __init__(self):
        self.num_vars = 256
        self.clauses = []

    def var(self):
        self.num_vars += 1
        return self.num_vars

    def add(self, *lits):
        self.clauses.append(tuple(sorted(lits)))

    def boundary(self):
        boundary = {u: self.var() for u in ROWS}
        for u, marked in boundary.items():
            self.add(-marked, -u - 1)
            for axis in AXES:
                v = u ^ axis
                self.add(-v - 1, u + 1, marked)
                if u < v:
                    self.add(-marked, -boundary[v])

    def proper_four(self):
        template = local_four_patterns()
        for free in combinations(AXES, 4):
            moves = [sum(a for i, a in enumerate(free) if word & (1 << i))
                     for word in range(16)]
            for base in submasks(255 ^ sum(free)):
                renamed = [None] + [base + move + 1 for move in moves]
                for clause in template:
                    self.add(*(renamed[v] if v > 0 else -renamed[-v] for v in clause))

    def separation(self, axis, bit, source, target):
        side = {u: self.var() for u in ROWS if u & axis == bit}
        self.add(side[source])
        self.add(-side[target])
        for u, src in side.items():
            for k in AXES:
                if k == axis or u & k:
                    continue
                v = u ^ k
                dst = side[v]
                self.add(-u - 1, -v - 1, -src, dst)
                self.add(-u - 1, -v - 1, src, -dst)

    def core(self):
        for x in range(16):
            self.add(x + 1 if x in CORE else -x - 1)
        for axis in HIGH:
            for i, x in enumerate(U):
                for j, y in enumerate(V):
                    if i != j:
                        self.add(-(x ^ axis) - 1, -(y ^ axis) - 1)
            self.separation(axis, 0, P, Q)
        for i, axis in enumerate(LOW):
            self.separation(axis, P & axis, P, V[i])
            self.separation(axis, Q & axis, Q, U[i])

    def center_path(self, radial):
        incident = {x: [] for x in allowed_centers()}
        for u in incident:
            for axis in AXES:
                v = u ^ axis
                if u & axis or v not in incident:
                    continue
                e = self.var()
                self.add(-e, u + 1)
                self.add(-e, v + 1)
                incident[u].append(e)
                incident[v].append(e)
        for v, edges in incident.items():
            if v in (P, Q):
                self.add(*edges)
                for pair in combinations(edges, 2):
                    self.add(*(-e for e in pair))
            else:
                for triple in combinations(edges, 3):
                    self.add(*(-e for e in triple))
                for e in edges:
                    self.add(-e, *(f for f in edges if e != f))
        if not radial:
            return
        for w, edges in incident.items():
            t = self.var()
            for e in edges:
                self.add(-e, t)
            forbidden = set()
            for center, star in ((P, U), (Q, V)):
                distance = (center ^ w).bit_count()
                for start in star:
                    delta = start ^ w
                    if not 0 < delta.bit_count() < distance or delta.bit_count() > 4:
                        continue
                    for sequence in permutations(k for k in AXES if k & delta):
                        point = start
                        intermediate = []
                        for k in sequence[:-1]:
                            point ^= k
                            if point not in CORE:
                                intermediate.append(point)
                        forbidden.add(tuple(sorted(intermediate)))
            for positions in sorted(forbidden):
                self.add(-t, *(-v - 1 for v in positions))


def necessary_formula(radial):
    formula = Formula()
    formula.boundary()
    formula.proper_four()
    formula.core()
    formula.center_path(radial)
    return set(formula.clauses)


def geometric(case):
    possible = set(allowed_centers()) - edge_radius(OPPOSITE[case])
    reached = {P}
    queue = [P]
    for x in queue:
        for k in AXES:
            y = x ^ k
            if y in possible and y not in reached:
                reached.add(y)
                queue.append(y)
    return reached


def dimacs_clauses(path):
    data = []
    for raw in path.read_text(encoding="ascii").splitlines():
        row = raw.split()
        if not row or row[0] in ("p", "c"):
            continue
        words = tuple(map(int, row))
        assert words[-1] == 0 and 0 not in words[:-1]
        data.append(tuple(sorted(words[:-1])))
    return data


def mask(clause):
    positive = negative = 0
    for v in clause:
        if v > 0:
            positive |= 1 << (v - 1)
        else:
            negative |= 1 << (-v - 1)
    return positive, negative


def contradiction(clauses, positive, negative):
    if positive & negative:
        return True
    pending = clauses
    while True:
        old = positive | negative
        keep = []
        for a, b in pending:
            if a & b or a & positive or b & negative:
                continue
            a &= ~negative
            b &= ~positive
            candidates = a | b
            if not candidates:
                return True
            if not (candidates & (candidates - 1)):
                positive |= a
                negative |= b
            else:
                keep.append((a, b))
        if old == positive | negative:
            return False
        pending = keep


def check_proof(core, trace):
    clauses = list(map(mask, core))
    steps = 0
    for raw in trace.read_text(encoding="ascii").splitlines():
        row = raw.split()
        if not row or row[0] in ("c", "d"):
            continue
        literals = tuple(map(int, row))
        assert literals[-1] == 0 and 0 not in literals[:-1]
        p, n = mask(literals[:-1])
        if not contradiction(clauses, n, p):
            raise RuntimeError(f"Unjustified addition at step {steps + 1} in {trace.name}")
        steps += 1
        if not (p | n):
            return steps
        clauses.append((p, n))
    raise RuntimeError(f"Missing empty clause in {trace.name}")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--directory", type=Path,
                        default=Path(__file__).resolve().parent / "core-edge-qw-evidence")
    args = parser.parse_args()
    assert geometric(1) == {4, 132}
    assert geometric(6) == {4, 20, 36, 68, 132}
    print("Geometric disconnection: cases 1 and 6.")
    for radial, cases in ((False, (2, 4, 7)), (True, (0, 3, 5))):
        required = necessary_formula(radial)
        for i in cases:
            core_name = args.directory / f"edge-{i}.core.cnf"
            proof_name = args.directory / f"edge-{i}.trimmed.drat"
            core = dimacs_clauses(core_name)
            radius = edge_radius(OPPOSITE[i])
            for clause in core:
                if clause not in required:
                    if len(clause) != 1 or -clause[0] - 1 not in radius:
                        raise RuntimeError(f"Clause outside encoding in {core_name.name}: {clause}")
            steps = check_proof(core, proof_name)
            print(f"Case {i}: {len(core)} generated clauses, {steps} verified RUP additions.")
    print("All eight opposite-edge cases verified.")


if __name__ == "__main__":
    main()
~~~~
