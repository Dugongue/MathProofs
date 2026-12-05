# OddGeodesicCheck.py

<!-- proof-file: OddGeodesicCheck.py -->
<!-- proof-sha256: 1e1bfc1b24e9e4a49be87158f3b3a37bab7232bf40fcfc10c4d86b76c5924d10 -->

~~~~python
"""Replay the odd-red geodesic skeletons and emit a checkable SAT certificate."""

from argparse import ArgumentParser
from collections import Counter
import json
from pathlib import Path
from time import monotonic

import OddAllLengths as odd


class Recorded:
    def __init__(self, solver):
        self.solver = solver
        self.clauses = []

    def add_clause(self, clause):
        self.clauses.append(list(clause))
        self.solver.add_clause(clause)


def read_skeletons(file):
    for line in file.read_text(encoding="ascii").splitlines():
        path, red, absent = (list(map(int, field.split())) for field in line.split("|"))
        assert path[0] == odd.P and path[-1] == odd.Q
        assert len(set(path)) == len(path)
        assert all(u in red for u in path)
        assert not set(red).intersection(absent)
        assert all((a ^ b).bit_count() == 2 for a, b in zip(path, path[1:]))
        assert all((a ^ b).bit_count() > 2 for i, a in enumerate(path) for b in path[i + 2:])
        yield path, red, absent


def write_dimacs(file, clauses):
    maximum = max(abs(literal) for clause in clauses for literal in clause)
    with file.open("w", encoding="ascii", newline="\n") as handle:
        handle.write(f"p cnf {maximum} {len(clauses)}\n")
        for clause in clauses:
            handle.write(" ".join(map(str, clause)) + " 0\n")


def check(args):
    started = monotonic()
    odd.check_four_template()
    skeletons = list(read_skeletons(args.skeletons))
    print("skeletons by red-center length:", sorted(Counter(len(walk)-1 for walk, _, _ in skeletons).items()))
    pool = odd.IDPool(start_from=odd.FULL + 2)
    with odd.Solver(name="g4", with_proof=True) as raw:
        sat = Recorded(raw)
        for clause in odd.four_face_clauses():
            sat.add_clause(clause)
        for v in (odd.P, odd.Q):
            sat.add_clause([v + 1])
        for axis in odd.AXES[4:]:
            sat.add_clause([-axis - 1, -(axis ^ 3) - 1])
        odd.pinned_separators(sat, pool)
        flags = []
        for j, (_, red, absent) in enumerate(skeletons):
            flag = pool.id(("skeleton", j))
            flags.append(flag)
            for v in red:
                assert v in odd.ALLOWED_SET
                sat.add_clause([-flag, v + 1])
            for v in absent:
                if v in odd.ALLOWED_SET:
                    sat.add_clause([-flag, -v - 1])
        sat.add_clause(flags)
        refinements = []
        for turn in range(args.models):
            raw.conf_budget(args.conflicts)
            status = raw.solve_limited()
            if status is False:
                write_dimacs(args.out.with_suffix(".cnf"), sat.clauses)
                args.out.with_suffix('.refinements.json').write_text(
                    json.dumps(refinements, indent=2) + '\n', encoding='ascii')
                proof = raw.get_proof()
                args.out.with_suffix(".drup").write_text("\n".join(proof) + "\n", encoding="ascii")
                print(f"UNSAT after {turn} proper-face refinements, {len(sat.clauses)} clauses, "
                      f"{len(proof)} proof lines in {monotonic()-started:.2f}s")
                return
            if status is None:
                print(f"UNDECIDED after {turn} proper-face refinements")
                return
            model = set(literal for literal in raw.get_model() if literal > 0)
            support = {v for v in odd.ALLOWED if v + 1 in model}
            graph = {u: {v for v in support if (u ^ v).bit_count() == 2} for u in support}
            assert odd.path(graph, odd.P, odd.Q, odd.FULL) is not None
            assert not odd.short(support, 0, 3, odd.FULL)
            defect = odd.proper_defect(support, graph)
            if defect is None:
                print(f"WITNESS support={sorted(support)}")
                return
            x, y, free, walk = defect
            assert (x ^ y).bit_count() == 2 and ((x ^ y) & ~free) == 0 and free != odd.FULL
            assert (x ^ walk[0]).bit_count() == (y ^ walk[-1]).bit_count() == 1
            assert all(v & ~free == x & ~free for v in walk)
            assert all((u ^ v).bit_count() == 2 for u, v in zip(walk, walk[1:]))
            refinements.append(defect)
            odd.add_defect(sat, pool, defect)
        print("UNDECIDED: model budget exhausted")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("skeletons", type=Path)
    parser.add_argument("out", type=Path)
    parser.add_argument("--models", type=int, default=1000)
    parser.add_argument("--conflicts", type=int, default=400000)
    check(parser.parse_args())
~~~~
