# OddAllLengths.py

<!-- proof-file: OddAllLengths.py -->
<!-- proof-sha256: 1a5970430304c3ee542f2b7d2973c706af3f580dad80f673cdbae969486af076 -->

~~~~python
"""All-length eight-cube search within odd-supported complementary colorings.

The positive connectivity condition uses a degree-constrained subgraph of the
red distance-two graph. Proper-face connectivity defects are excluded by sound
clauses that either remove a red center of the path or add a short bridge.
"""

from argparse import ArgumentParser
from collections import deque
from itertools import combinations
from pathlib import Path
import json
import sys
from time import monotonic

from pysat.card import CardEnc, EncType
from pysat.formula import IDPool
from pysat.solvers import Solver

N = 8
AXES = tuple(1 << i for i in range(N))
FULL = (1 << N) - 1
X, Y = 0, 3
P, Q = 4, 11
ALL_ODD = tuple(x for x in range(FULL + 1) if x.bit_count() % 2)
ALLOWED = tuple(x for x in ALL_ODD if x not in {1, 2, 7, 8})
ALLOWED_SET = set(ALLOWED)
PAIRS = tuple((u, v) for u, v in combinations(ALLOWED, 2) if (u ^ v).bit_count() == 2)


def submasks(bits):
    mask = bits
    while True:
        yield mask
        if not mask:
            return
        mask = (mask - 1) & bits


def axes(bits):
    return tuple(a for a in AXES if a & bits)


def short_terms(x, y, face):
    diff = x ^ y
    mids = tuple(x ^ a for a in axes(diff))
    helpers = tuple((x ^ a, y ^ a) for a in axes(face ^ diff))
    return mids, helpers


def short(support, x, y, face):
    mids, helpers = short_terms(x, y, face)
    return any(u in support for u in mids) or any(u in support and v in support for u, v in helpers)


def four_face_clauses():
    # Direct forbidden pattern: distinct exclusive cut axes, no square
    # midpoint, and an extra red center connecting the antipodal parents.
    result = set()
    for free in (sum(c) for c in combinations(AXES, 4)):
        for base in submasks(FULL ^ free):
            vertices = tuple(base | m for m in submasks(free))
            for x, y in combinations((v for v in vertices if not v.bit_count() % 2), 2):
                diff = x ^ y
                if diff.bit_count() != 2:
                    continue
                h, k = axes(free ^ diff)
                for a, b in ((h, k), (k, h)):
                    red = (x ^ a, y ^ b)
                    blue = (x ^ b, y ^ a, *(x ^ d for d in axes(diff)))
                    for d in axes(diff):
                        through = x ^ a ^ b ^ d
                        ones = (*red, through)
                        if all(u in ALLOWED_SET for u in ones):
                            clause = tuple(sorted([-(u + 1) for u in ones] +
                                                  [v + 1 for v in blue if v in ALLOWED_SET]))
                            result.add(clause)
    return sorted(result)


def check_four_template():
    # Validate the clauses against red-center connectivity on every odd
    # support in a four-cube; n=8 has two placements of that local parity.
    for parity in (0, 1):
        vertices = range(16)
        red_sites = tuple(x for x in vertices if x.bit_count() % 2 == parity)
        blue_sites = tuple(x for x in vertices if x not in red_sites)
        for mask in range(256):
            red = {u for j, u in enumerate(red_sites) if mask >> j & 1}
            graph = {u: {v for v in red if (u ^ v).bit_count() == 2} for u in red}
            direct = False
            pattern = False
            for x, y in combinations(blue_sites, 2):
                diff = x ^ y
                if diff.bit_count() != 2:
                    continue
                h, k = axes(15 ^ diff)
                for a, b in ((h, k), (k, h)):
                    p, q = x ^ a, y ^ b
                    if p not in red or q not in red:
                        continue
                    if not short(red, x, y, 15):
                        connected = path(graph, p, q, 15)
                        direct |= connected is not None
                    zeros = (x ^ b, y ^ a, *(x ^ d for d in axes(diff)))
                    third = (x ^ a ^ b ^ d for d in axes(diff))
                    pattern |= not any(z in red for z in zeros) and any(z in red for z in third)
            assert direct == pattern, (parity, red)


def pinned_separators(solver, pool):
    for omit in AXES[4:]:
        side = {v: pool.id(("side", omit, v)) for v in ALLOWED if not v & omit}
        solver.add_clause([side[P]])
        solver.add_clause([-side[Q]])
        for u, v in PAIRS:
            if u in side and v in side:
                solver.add_clause([-u - 1, -v - 1, -side[u], side[v]])
                solver.add_clause([-u - 1, -v - 1, side[u], -side[v]])


def some_path(solver, pool):
    incident = {v: [] for v in ALLOWED}
    for u, v in PAIRS:
        edge = pool.id(("edge", u, v))
        solver.add_clause([-edge, u + 1])
        solver.add_clause([-edge, v + 1])
        incident[u].append(edge)
        incident[v].append(edge)
    for vertex, edges in incident.items():
        if vertex in (P, Q):
            solver.add_clause(edges)
            max_degree = 1
        else:
            for selected in edges:
                solver.add_clause([-selected, *(edge for edge in edges if edge != selected)])
            max_degree = 2
        constraint = CardEnc.atmost(edges, bound=max_degree, vpool=pool, encoding=EncType.seqcounter)
        solver.append_formula(constraint.clauses)


def path_in_layers(solver, pool, shortest, max_edges):
    """Encode a shortest red path, padding at Q with self-loops."""
    positions = []
    for level in range(max_edges + 1):
        labels = {}
        for x in ALLOWED:
            if level == 0 and x != P or level == max_edges and x != Q:
                continue
            if level and x == P or level < shortest and x == Q:
                continue
            if (x ^ P).bit_count() > 2 * level or (x ^ Q).bit_count() > 2 * (max_edges - level):
                continue
            labels[x] = pool.id(("pos", level, x))
        solver.add_clause(list(labels.values()))
        solver.append_formula(CardEnc.atmost(list(labels.values()), bound=1, vpool=pool,
                                            encoding=EncType.seqcounter).clauses)
        for x, label in labels.items():
            solver.add_clause([-label, x + 1])
        positions.append(labels)

    for index, labels in enumerate(positions[:-1]):
        following = positions[index + 1]
        for x, label in labels.items():
            next_points = [following[Q]] if x == Q else [
                v for y, v in following.items() if (x ^ y).bit_count() == 2
            ]
            solver.add_clause([-label, *next_points])

    for t, old in enumerate(positions):
        for s in range(t + 2, len(positions)):
            for x, at_x in old.items():
                if x == Q:
                    continue
                for y, at_y in positions[s].items():
                    diff = (x ^ y).bit_count()
                    if y != Q and diff <= 2:
                        solver.add_clause([-at_x, -at_y])
                    if y == Q or s - t < 3 or diff != 4:
                        continue
                    for a, b in combinations(axes(x ^ y), 2):
                        u = x ^ a ^ b
                        if u in ALLOWED_SET:
                            solver.add_clause([-at_x, -at_y, -u - 1])


def distance_floor(solver, pool, lower):
    """Distances truncated at lower solve a system of local 1-Lipschitz inequalities."""
    labels = {v: [pool.id(("dist", v, k)) for k in range(1, lower + 1)] for v in ALLOWED}
    solver.add_clause([-labels[P][0]])
    solver.add_clause([labels[Q][-1]])
    for thresholds in labels.values():
        for small, large in zip(thresholds, thresholds[1:]):
            solver.add_clause([-large, small])
    for u, v in PAIRS:
        a, b = labels[u], labels[v]
        for k in range(1, lower):
            solver.add_clause([-u - 1, -v - 1, -a[k], b[k - 1]])
            solver.add_clause([-u - 1, -v - 1, -b[k], a[k - 1]])


def path(graph, start, target, free, base=0):
    assert start & ~free == target & ~free == base
    pending = deque([start])
    prev = {start: None}
    while pending:
        x = pending.popleft()
        if x == target:
            out = [x]
            while prev[x] is not None:
                x = prev[x]
                out.append(x)
            return out[::-1]
        for v in graph[x]:
            if v not in prev and v & ~free == base:
                prev[v] = x
                pending.append(v)
    return None


def proper_defect(support, graph):
    for r, s in combinations(sorted(support), 2):
        delta = r ^ s
        if delta.bit_count() != 4:
            continue
        related = tuple((r ^ a, s ^ b) for a in axes(delta) for b in axes(delta) if a != b)
        for extra in submasks(FULL ^ delta):
            if not extra or extra == FULL ^ delta:
                continue
            free = delta | extra
            bad_pairs = ((x, y) for x, y in related if not short(support, x, y, free))
            failing_pair = next(bad_pairs, None)
            if failing_pair is None:
                continue
            red_path = path(graph, r, s, free, r & ~free)
            if red_path:
                return (*failing_pair, free, red_path)
    return None


def short_gate(solver, pool, one, two):
    if one not in ALLOWED_SET or two not in ALLOWED_SET:
        return None
    label = ("both", min(one, two), max(one, two))
    known = label in pool.obj2id
    gate = pool.id(label)
    if not known:
        solver.add_clause([-gate, one + 1])
        solver.add_clause([-gate, two + 1])
        solver.add_clause([gate, -one - 1, -two - 1])
    return gate


def add_defect(solver, pool, defect):
    x, y, free, center_path = defect
    mids, helpers = short_terms(x, y, free)
    clause = [-(v + 1) for v in center_path]
    clause.extend(v + 1 for v in mids if v in ALLOWED_SET)
    clause.extend(gate for u, v in helpers if (gate := short_gate(solver, pool, u, v)) is not None)
    solver.add_clause(clause)


def known_seven_defects():
    """Sound path/bridge clauses from each image of the 16-point seven-cube."""
    for fixed in AXES:
        full = FULL ^ fixed
        for base in (0, fixed):
            for low_axes in combinations(axes(full), 4):
                low = sum(low_axes)
                high = full ^ low
                for bottom in submasks(high):
                    for p in submasks(low):
                        q = p ^ low
                        if p > q or not (p ^ bottom ^ base).bit_count() % 2:
                            continue
                        top = bottom ^ high
                        support = {base ^ bottom ^ h ^ word for h in submasks(high)
                                   if h.bit_count() % 2 == 0 for word in (p, q)}
                        support.update(base ^ top ^ w for w in submasks(low)
                                       if (base ^ top ^ w).bit_count() % 2)
                        if not support <= ALLOWED_SET:
                            continue
                        r, s = base ^ bottom ^ p, base ^ bottom ^ q
                        x, y = r ^ low_axes[0], s ^ low_axes[1]
                        graph = {u: {v for v in support if (u ^ v).bit_count() == 2} for u in support}
                        rootpath = path(graph, r, s, full, base)
                        assert rootpath is not None and not short(support, x, y, full)
                        yield x, y, full, rootpath


def run(args):
    check_four_template()
    start = monotonic()
    pool = IDPool(start_from=FULL + 2)
    with Solver(name=args.solver, bootstrap_with=four_face_clauses(), with_proof=bool(args.certificate)) as sat:
        for point in (P, Q):
            sat.add_clause([point + 1])
        for bit in AXES[4:]:
            sat.add_clause([-bit - 1, -(Y ^ bit) - 1])
        pinned_separators(sat, pool)
        if args.layers:
            path_in_layers(sat, pool, args.floor, 20)
        else:
            some_path(sat, pool)
        if args.floor:
            distance_floor(sat, pool, args.floor)
        clauses = []
        if args.static_seven:
            for defect in known_seven_defects():
                add_defect(sat, pool, defect)
                clauses.append(defect)
        print(f"n=8 odd support all lengths clauses={sat.nof_clauses()} vars={sat.nof_vars()} "
              f"static={len(clauses)}", flush=True)
        for index in range(args.models):
            if monotonic() - start >= args.seconds:
                print(f"time bound reached after {index} refinements", flush=True)
                return
            sat.conf_budget(args.conflicts)
            status = sat.solve_limited()
            if status is not True:
                print(f"status={status} after {index} refinements seconds={monotonic()-start:.2f}", flush=True)
                if status is False and args.certificate:
                    file = Path(args.certificate)
                    file.with_suffix(".json").write_text(json.dumps(clauses), encoding="utf-8")
                    file.with_suffix(".drup").write_text("\n".join(sat.get_proof() or ()) + "\n", encoding="utf-8")
                return
            model = sat.get_model()
            support = {v for v in ALLOWED if model[v] > 0}
            graph = {u: set() for u in support}
            for u, v in PAIRS:
                if u in support and v in support:
                    graph[u].add(v)
                    graph[v].add(u)
            witness_path = path(graph, P, Q, FULL)
            assert witness_path is not None
            assert not short(support, X, Y, FULL)
            defect = proper_defect(support, graph)
            if defect is None:
                print(f"WITNESS support={sorted(support)} path={witness_path}", flush=True)
                return
            clauses.append(defect)
            add_defect(sat, pool, defect)
            if (index + 1) % 20 == 0:
                print(f"refinements={index+1} seconds={monotonic()-start:.2f}", flush=True)
        print(f"model bound reached after {args.models} refinements", flush=True)


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--models", type=int, default=3000)
    parser.add_argument("--seconds", type=float, default=90)
    parser.add_argument("--conflicts", type=int, default=250000)
    parser.add_argument("--solver", default="g4")
    parser.add_argument("--certificate")
    parser.add_argument("--layers", action="store_true")
    parser.add_argument("--static-seven", action="store_true")
    parser.add_argument("--floor", type=int, default=0)
    run(parser.parse_args())
~~~~
