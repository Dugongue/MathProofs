# ReachabilitySearch.py

<!-- proof-file: ReachabilitySearch.py -->
<!-- proof-sha256: a3c357f6ad4176ab2affd0d3c4c3ebf6a8c0b51525cf3757cd228ca455f5b440 -->

~~~~python
"""SAT search for face-minimal three-face bridge obstructions."""

import argparse
from collections import deque
from functools import cache
from itertools import combinations
from pathlib import Path
import json
import sys
from threading import Timer
from time import monotonic


from SevenClassification import (Census, Solver, coords, distinguished_pair, full_four_face_condition,
                                 local_delta_three, term)


@cache
def small_four_template(parity_support):
    parity = sum(1 << x for x in range(16) if x.bit_count() % 2)
    rules = Census.mask_rules(Census.exchange_trials())[3]
    if parity_support:
        # Work with each possible parity of the fixed coordinates.
        templates = []
        for root_parity in (0, 1):
            variable = [x for x in range(16) if x.bit_count() % 2 != root_parity]
            bad = []
            for mask in range(256):
                red = {x for j, x in enumerate(variable) if mask & 1 << j}
                if Census.cut_properties([x in red for x in range(16)])[1] is None:
                    continue
                # Each variable row has odd global parity. Its phase-one bit
                # is the red membership bit because all even rows have phase one.
                bad.append([term(x, x not in red) for x in variable])
            templates.append(bad)
        return templates

    cases = []
    for phase in range(1 << 16):
        original = phase ^ parity
        if not Census.exchange_by_masks(original, rules):
            continue
        if Census.cut_properties([bool(original & (1 << x)) for x in range(16)])[1] is not None:
            cases.append(phase)
    cover = []
    for clause in full_four_face_condition():
        pos = sum(1 << (v - 1) for v in clause if v > 0)
        neg = sum(1 << (-v - 1) for v in clause if v < 0)
        hits = sum(1 << j for j, model in enumerate(cases) if not model & pos and model & neg == neg)
        if hits:
            cover.append((hits, clause))
    remaining = (1 << len(cases)) - 1
    clauses = []
    while remaining:
        hits, clause = max(cover, key=lambda p: (p[0] & remaining).bit_count())
        assert hits & remaining
        remaining &= ~hits
        clauses.append(clause)
    return [clauses, clauses]


def four_face_constraints(n, parity_support):
    all_bits = (1 << n) - 1
    templates = small_four_template(parity_support)
    for axes in combinations(coords(n), 4):
        free = sum(axes)
        outside = all_bits ^ free
        row = [sum(a for i, a in enumerate(axes) if x & 1 << i) for x in range(16)]
        base = outside
        while True:
            for clause in templates[base.bit_count() % 2]:
                yield [term(base ^ row[abs(v) - 1], v > 0) for v in clause]
            if not base:
                break
            base = (base - 1) & outside


class Search:
    def __init__(self, n, solver):
        self.n = n
        self.size = 1 << n
        self.axes = coords(n)
        self.adj = [[x ^ k for k in self.axes] for x in range(self.size)]
        self.solver = solver
        self.next_var = self.size + 1
        self.clauses = []
        self.learned = set()

    def var(self):
        v = self.next_var
        self.next_var += 1
        return v

    def add(self, clause):
        self.clauses.append(tuple(clause))
        self.solver.add_clause(clause)

    def encode_base(self, odd_support):
        exchange = () if odd_support else local_delta_three(self.n)
        for clauses in (exchange, four_face_constraints(self.n, odd_support), distinguished_pair(self.n)):
            for clause in clauses:
                self.add(clause)
        # Under permutations of the other helper axes, their three available
        # categories can be ordered: neighbor of 0, neighbor of 3, neither.
        for a, b in zip(self.axes[4:], self.axes[5:]):
            self.add([term(a, True), term(b, False)])
            self.add([term(a, True), term(a ^ 3, True), term(b ^ 3, False)])

    def side_labels(self, face, x, y, phase, bridges=()):
        """If x,y have this phase and no short bridge, separate them in face."""
        side = {v: self.var() for v in face}
        for u in face:
            for v in self.adj[u]:
                if v <= u or v not in side:
                    continue
                bad_phase = [-term(u, phase), -term(v, phase)]
                self.add([*bad_phase, -side[u], side[v]])
                self.add([*bad_phase, side[u], -side[v]])
        escapes = [-term(x, phase), -term(y, phase), *bridges]
        self.add([*escapes, side[x]])
        self.add([*escapes, -side[y]])

    def encode_proper_target_disconnection(self):
        for a in self.axes[2:]:
            self.side_labels([x for x in range(self.size) if not x & a], 0, 3, True)

    def encode_bounded_path(self, length):
        """Path of at most length, allowing padding by stationary steps."""
        previous = {0: self.var()}
        self.add([previous[0]])
        for t in range(1, length + 1):
            current = {}
            for x in range(self.size):
                if x.bit_count() > t or (x ^ 3).bit_count() > length - t:
                    continue
                preceding = [previous[y] for y in [x, *self.adj[x]] if y in previous]
                if preceding:
                    lit = self.var()
                    current[x] = lit
                    self.add([-lit, x + 1])
                    self.add([-lit, *preceding])
            previous = current
        self.add([previous[3]])

    def encode_rank_path(self):
        """Unbounded connectivity with a descending rank to vertex zero."""
        selected = [self.var() for _ in range(self.size)]
        rank = [[self.var() for _ in self.axes] for _ in range(self.size)]
        self.add([selected[0]])
        self.add([selected[3]])
        for x in range(self.size):
            self.add([-selected[x], x + 1])
            if x == 0:
                continue
            parents = []
            for y in self.adj[x]:
                # Pick a bit where rank[y] is lower, and require all higher bits equal.
                edge = self.var()
                parents.append(edge)
                self.add([-edge, selected[y]])
                pivot = [self.var() for _ in self.axes]
                self.add([-edge, *pivot])
                equal_above = None
                for k in reversed(range(self.n)):
                    rk, sk = rank[x][k], rank[y][k]
                    self.add([-pivot[k], rk])
                    self.add([-pivot[k], -sk])
                    if equal_above is not None:
                        self.add([-pivot[k], equal_above])
                    if k == 0:
                        break
                    new = self.var()
                    self.add([-new, -rk, sk])
                    self.add([-new, rk, -sk])
                    if equal_above is not None:
                        self.add([-new, equal_above])
                    equal_above = new
            self.add([-selected[x], *parents])

    def encode_edge_path(self):
        """Select a graph with endpoints of degree one and all other degrees 0 or 2."""
        incidence = [[] for _ in range(self.size)]
        for x in range(self.size):
            for y in self.adj[x]:
                if x < y:
                    edge = self.var()
                    incidence[x].append(edge)
                    incidence[y].append(edge)
                    self.add([-edge, x + 1])
                    self.add([-edge, y + 1])
        for x, edges in enumerate(incidence):
            if x in (0, 3):
                self.add(edges)
                for pair in combinations(edges, 2):
                    self.add([-e for e in pair])
            else:
                for edge in edges:
                    self.add([-edge, *[e for e in edges if e != edge]])
                for triple in combinations(edges, 3):
                    self.add([-e for e in triple])

    def facet_bridge_escape(self, face, x, y, phase):
        diff = x ^ y
        middle = [term(x ^ k, phase) for k in self.axes if k & diff]
        bridges = []
        for k in self.axes:
            if k & diff or (x ^ k) not in face:
                continue
            shortcut = self.var()
            a, b = term(x ^ k, phase), term(y ^ k, phase)
            self.add([-shortcut, a])
            self.add([-shortcut, b])
            self.add([shortcut, -a, -b])
            # Any connected diagonal has active holes, so common helpers suffice.
            bridges.append(shortcut)
        return [*middle, *bridges]

    def learn_facet(self, fixed, base, x, y, phase, path, full_pair):
        key = (fixed, base, x, y, phase)
        face = {v for v in range(self.size) if v & fixed == base}
        if full_pair:
            assert key not in self.learned
            self.learned.add(key)
            self.side_labels(face, x, y, phase, self.facet_bridge_escape(face, x, y, phase))
        else:
            escapes = self.facet_bridge_escape(face, x, y, phase)
            self.add([*[ -term(v, phase) for v in path], *escapes])

    def reachable(self, table, start, rows):
        seen = {start: None}
        pending = deque([start])
        while pending:
            x = pending.popleft()
            for y in self.adj[x]:
                if y in rows and y not in seen and table[y] == table[start]:
                    pending.append(y)
                    seen[y] = x
        return seen

    @staticmethod
    def path(seen, y):
        result = [y]
        while seen[result[-1]] is not None:
            result.append(seen[result[-1]])
        return result[::-1]

    def find_bad(self, table, fixed, base, skip=()):
        face = {x for x in range(self.size) if x & fixed == base}
        remain = face.copy()
        free_axes = [a for a in self.axes if not a & fixed]
        diagonals = [(a, b, a ^ b) for a, b in combinations(free_axes, 2)]
        while remain:
            root = min(remain)
            seen = self.reachable(table, root, face)
            remain.difference_update(seen)
            for x in seen:
                phase = table[x]
                for a, b, diff in diagonals:
                    y = x ^ diff
                    if y <= x or y not in seen or (x, y) in skip:
                        continue
                    if table[x ^ a] == phase or table[x ^ b] == phase:
                        continue
                    if any(table[x ^ k] == phase and table[y ^ k] == phase
                           for k in free_axes if k != a and k != b):
                        continue
                    return x, y, phase, self.path(self.reachable(table, x, face), y)
        return None

    def solve(self, args):
        self.encode_base(args.odd_support)
        if args.independent:
            for x in range(self.size):
                for y in self.adj[x]:
                    if x < y:
                        self.add([x + 1, y + 1])
        if args.odd_support:
            for x in range(self.size):
                if x.bit_count() % 2 == 0:
                    self.add([x + 1])
        self.encode_proper_target_disconnection()
        if args.length:
            self.encode_bounded_path(args.length)
        elif args.rank:
            self.encode_rank_path()
        elif args.edge:
            self.encode_edge_path()
        start = monotonic()
        iteration = 0
        cuts = 0
        facets = 0
        all_rows = set(range(self.size))
        next_report = start + 5
        print("initial formula", len(self.clauses), self.next_var - 1, flush=True)
        while True:
            if args.conflicts is not None:
                self.solver.conf_budget(args.conflicts)
            result = self.solver.solve_limited(expect_interrupt=args.wall_interrupt)
            if result is not True:
                print("result", result, "models", iteration, "disconnection", cuts,
                      "facet", facets, "seconds", round(monotonic() - start, 2), flush=True)
                return result
            model = self.solver.get_model()
            table = [v > 0 for v in model[:self.size]]
            iteration += 1
            if monotonic() >= next_report:
                print("models", iteration, "cuts", cuts, "facet", facets, "seconds",
                      round(monotonic() - start, 2), flush=True)
                next_report = monotonic() + 5
            left = self.reachable(table, 0, all_rows)
            if 3 not in left:
                assert not args.length and not args.rank and not args.edge
                right = self.reachable(table, 3, all_rows)
                for side in (left, right):
                    boundary = {y for x in side for y in self.adj[x]} - side.keys()
                    self.add([x + 1 for x in sorted(boundary)])
                cuts += 2
                continue
            path = self.path(left, 3)
            failures = 0
            for axis in self.axes:
                for base in (0, axis):
                    report = self.find_bad(table, axis, base)
                    if report is None:
                        continue
                    self.learn_facet(axis, base, *report, args.full_pair)
                    failures += 1
            facets += failures
            if failures:
                continue
            result = {"n": self.n, "phase": [x for x in all_rows if table[x]], "path": path}
            args.output.write_text(json.dumps(result, indent=2), encoding="utf-8")
            print("WITNESS", result, flush=True)
            return True


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("n", type=int)
    parser.add_argument("--solver", default="g4")
    parser.add_argument("--seconds", type=float, default=120)
    parser.add_argument("--conflicts", type=int)
    parser.add_argument("--length", type=int)
    parser.add_argument("--rank", action="store_true")
    parser.add_argument("--edge", action="store_true")
    parser.add_argument("--independent", action="store_true")
    parser.add_argument("--odd-support", action="store_true")
    parser.add_argument("--full-pair", action="store_true")
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--certificate", type=Path)
    args = parser.parse_args()
    args.wall_interrupt = args.solver not in {"cd195", "cd300", "ks"}
    if not args.wall_interrupt and args.conflicts is None:
        parser.error("select an interruptible solver or supply --conflicts")
    with Solver(name=args.solver) as solver:
        search = Search(args.n, solver)
        timer = Timer(args.seconds, solver.interrupt) if args.wall_interrupt else None
        if timer:
            timer.start()
        try:
            result = search.solve(args)
        finally:
            if timer:
                timer.cancel()
        if result is False and args.certificate is not None:
            args.certificate.write_text(f"p cnf {search.next_var - 1} {len(search.clauses)}\n" +
                                        "".join(" ".join(map(str, c)) + " 0\n" for c in search.clauses),
                                        encoding="ascii")


if __name__ == "__main__":
    main()
~~~~
