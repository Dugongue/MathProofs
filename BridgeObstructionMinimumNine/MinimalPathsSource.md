# CheckMinimalPaths.py

<!-- proof-file: CheckMinimalPaths.py -->
<!-- proof-sha256: 9602efe21b77bf7e67077f8789faf4f4985c3d8e8c7a01d8c4407f9a5ae70ffc -->

~~~~python
"""Try the forced-phase assignments of all shortest axis-count paths in dimension eight."""
import argparse
import json
from pathlib import Path
from subprocess import Popen
from threading import Timer
from time import monotonic

from PathPrefilter import candidates
from ReachabilitySearch import Search, Solver, four_face_constraints, local_delta_three, term


def from_stream(line):
    if "|" not in line:
        return candidates(list(map(int, line.split())), 8)
    fields = [list(map(int, part.split())) for part in line.split("|")]
    return dict(zip(("path", "one", "zero"), fields, strict=True))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("cases", type=Path, nargs="?")
    parser.add_argument("--stream", nargs=argparse.REMAINDER)
    parser.add_argument("--seconds", type=float, default=120)
    parser.add_argument("--conflicts", type=int, default=2000)
    parser.add_argument("--save", type=Path, required=True)
    args = parser.parse_args()
    if (args.cases is None) == (args.stream is None):
        parser.error("provide a case file or --stream followed by the enumerator command")
    generator = None
    if args.stream:
        generator = Popen(args.stream, stdout=-1, text=True, encoding="ascii")
        cases = (case for line in generator.stdout if (case := from_stream(line)) is not None)
    else:
        cases = json.loads(args.cases.read_text(encoding="ascii"))
        cases.sort(key=lambda case: -len(case["one"]) - len(case["zero"]))
    start = monotonic()
    proof_count = 0
    rejected_models = 0
    unknown = []
    index = -1
    interrupted = False
    with Solver(name="g4") as solver:
        search = Search(8, solver)
        for c in local_delta_three(8):
            search.add(c)
        for c in four_face_constraints(8, False):
            search.add(c)
        search.encode_proper_target_disconnection()
        for h in search.axes[2:]:
            search.add([term(h, False), term(h ^ 3, False)])
        timer = Timer(args.seconds, solver.interrupt)
        timer.start()
        try:
            for index, case in enumerate(cases):
                assumes = [term(x, True) for x in case["one"]] + [term(x, False) for x in case["zero"]]
                while True:
                    solver.conf_budget(args.conflicts)
                    value = solver.solve_limited(assumptions=assumes, expect_interrupt=True)
                    if value is False:
                        proof_count += 1
                        break
                    if value is None:
                        unknown.append(index)
                        break
                    table = [v > 0 for v in solver.get_model()[:256]]
                    fails = 0
                    for axis in search.axes:
                        for base in (0, axis):
                            bad = search.find_bad(table, axis, base)
                            if bad:
                                search.learn_facet(axis, base, *bad, False)
                                fails += 1
                    if not fails:
                        found = {"phase": [x for x in range(256) if table[x]], **case}
                        args.save.write_text(json.dumps(found), encoding="ascii")
                        print("WITNESS", found, flush=True)
                        interrupted = True
                        return
                    rejected_models += 1
                if index % 1000 == 0:
                    print(index, proof_count, len(unknown), rejected_models, round(monotonic() - start, 2), flush=True)
                if monotonic() - start >= args.seconds:
                    interrupted = True
                    break
        finally:
            timer.cancel()
            if generator:
                generator.stdout.close()
                if interrupted:
                    generator.terminate()
                    generator.wait()
                else:
                    interrupted = generator.wait() != 0
    args.save.write_text(json.dumps({"last": index, "proved": proof_count, "unknown": unknown,
                                    "rejected_models": rejected_models}), encoding="ascii")
    print("interrupted scan" if interrupted else "complete scan",
          index + 1, proof_count, len(unknown), rejected_models,
          round(monotonic() - start, 2), flush=True)


if __name__ == "__main__":
    main()
~~~~
