# CertificateShortest.py

<!-- proof-file: CertificateShortest.py -->
<!-- proof-sha256: a037771547d0cdcd5448782f193e4b038e149b74ecd41e93bdf549b071936f51 -->

~~~~python
"""Regenerate and certify the finite shortest-path exclusion."""

import argparse
import hashlib
import json
from pathlib import Path
from subprocess import Popen
from time import monotonic

from CheckMinimalPaths import from_stream
from ReachabilitySearch import Search, Solver, four_face_constraints, local_delta_three, term


def base_model(solver):
    search = Search(8, solver)
    for c in local_delta_three(8):
        search.add(c)
    for c in four_face_constraints(8, False):
        search.add(c)
    search.encode_proper_target_disconnection()
    for h in search.axes[2:]:
        search.add([term(h, False), term(h ^ 3, False)])
    return search


def candidate_literals(case):
    return [term(x, True) for x in case["one"]] + [term(x, False) for x in case["zero"]]


def scan(command, base):
    refinements = []
    cores = {}
    path_digest = hashlib.sha256()
    start = monotonic()
    with Solver(name="g4") as solver:
        search = base_model(solver)
        with Popen(command, stdout=-1, text=True, encoding="ascii") as paths:
            for count, line in enumerate(paths.stdout, start=1):
                path_digest.update(line.rstrip().encode("ascii") + b"\n")
                case = from_stream(line)
                assert case is not None
                assumptions = candidate_literals(case)
                while solver.solve(assumptions=assumptions):
                    table = [v > 0 for v in solver.get_model()[:256]]
                    errors = 0
                    for axis in search.axes:
                        for word in (0, axis):
                            report = search.find_bad(table, axis, word)
                            if report:
                                x, y, phase, path = report
                                search.learn_facet(axis, word, x, y, phase, path, False)
                                refinements.append((axis, word, x, y, phase, path))
                                errors += 1
                    if errors == 0:
                        raise ValueError({"coloring": table, "witness": case})
                core = tuple(sorted(solver.get_core() or ()))
                assert set(core) <= set(assumptions)
                cores.setdefault(core, len(cores))
                if count % 10000 == 0:
                    print(count, "cases,", len(cores), "distinct cores,", round(monotonic()-start, 2), flush=True)
            if paths.wait():
                raise ValueError("enumerator failed")
    summary = {"count": count, "stream_sha256": path_digest.hexdigest(),
               "cores": list(cores), "refinements": refinements}
    base.with_suffix(".json").write_text(json.dumps(summary, separators=(",", ":")), encoding="ascii")
    print(count, "cases,", len(cores), "cores,", len(refinements), "proper-face refinements", flush=True)
    return summary


def formula(summary, solver):
    search = base_model(solver)
    for axis, word, x, y, phase, path in summary["refinements"]:
        assert x == path[0] and y == path[-1] and (x ^ y).bit_count() == 2
        assert x < y and all(0 <= v < 256 and v & axis == word for v in path)
        assert axis in search.axes and word in (0, axis)
        assert all((u ^ v).bit_count() == 1 for u, v in zip(path, path[1:]))
        search.learn_facet(axis, word, x, y, phase, path, False)
    selectors = []
    for core in summary["cores"]:
        choose = search.var()
        selectors.append(choose)
        for value in core:
            assert 0 < abs(value) <= 256
            search.add([-choose, value])
    search.add(selectors)
    return search


def verify_cover(command, summary):
    # Intersect occurrence masks for each core, then take their union.
    expected = summary["count"]
    size = (expected+7)//8
    occurrences = {v: bytearray(size) for core in summary["cores"] for v in core}
    path_digest = hashlib.sha256()
    with Popen(command, stdout=-1, text=True, encoding="ascii") as paths:
        for count, line in enumerate(paths.stdout, start=1):
            assert count <= expected
            path_digest.update(line.rstrip().encode("ascii") + b"\n")
            case = from_stream(line)
            index, offset = divmod(count-1, 8)
            for lit in candidate_literals(case):
                bucket = occurrences.get(lit)
                if bucket is not None:
                    bucket[index] |= 1 << offset
        assert paths.wait() == 0
    assert count == expected
    assert path_digest.hexdigest() == summary["stream_sha256"]
    bitsets = {lit: int.from_bytes(array, "little") for lit, array in occurrences.items()}
    all_cases = (1 << expected) - 1
    covered = 0
    for core in summary["cores"]:
        matches = all_cases
        for lit in core:
            matches &= bitsets[lit]
        covered |= matches
    assert covered == all_cases


def export_proof(base, summary):
    with Solver(name="g4", with_proof=True) as solver:
        search = formula(summary, solver)
        cnf = base.with_suffix(".cnf")
        with cnf.open("w", encoding="ascii") as stream:
            stream.write(f"p cnf {search.next_var-1} {len(search.clauses)}\n")
            for clause in search.clauses:
                stream.write(" ".join(map(str, clause)) + " 0\n")
        assert solver.solve() is False
        proof = solver.get_proof()
        assert proof and proof[-1] == "0"
        base.with_suffix(".drup").write_text("\n".join(proof)+"\n", encoding="ascii")
        print("CNF clauses", len(search.clauses), "DRUP lines", len(proof), flush=True)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--rescan-covered", action="store_true")
    parser.add_argument("--stream", nargs=argparse.REMAINDER, required=True)
    args = parser.parse_args()
    if args.rescan_covered:
        summary = json.loads(args.out.with_suffix(".json").read_text(encoding="ascii"))
    else:
        summary = scan(args.stream, args.out)
        export_proof(args.out, summary)
    verify_cover(args.stream, summary)
    print("Every emitted assignment is covered by the certified formula.", flush=True)


if __name__ == "__main__":
    main()
~~~~
