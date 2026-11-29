"""Runtime of the target-specific zip application produced by compiler.py."""

import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
from zipfile import ZipFile

import machine


def specialize_code(archive, program, args):
    if program["code"] is not None:
        return program["code"]
    imports, bodies = [], []
    for name in ("Spec.lean", "FairSearch.lean"):
        lines = archive.read(name).decode("utf-8-sig").splitlines()
        for line in lines:
            if line.startswith("import "):
                if line not in imports:
                    imports.append(line)
            else:
                bodies.append(line)
    goal = "GoodReduction" if program["mode"] == "reduce" else "GoodSolver"
    target = json.dumps(program["target"])
    query = f"#find_kernel_code (UniformTarget.{goal} {target})"
    driver = "\n".join([*imports, "", *bodies, "", query, ""])
    env = os.environ.copy()
    if args.project:
        project = args.project.resolve(strict=True)
        roots = [project, *sorted((project / ".lake/packages").iterdir())]
        paths = [str(p / ".lake/build/lib/lean") for p in roots if (p / ".lake/build/lib/lean").is_dir()]
        if not paths:
            raise ValueError("Expected a built Mathlib project")
        env["LEAN_PATH"] = os.pathsep.join(paths + ([env["LEAN_PATH"]] if env.get("LEAN_PATH") else []))
    lean = args.lean or shutil.which("lean")
    if not lean:
        raise ValueError("Supply Lean 4.33.0 with --lean and a built Mathlib project with --project")
    with tempfile.TemporaryDirectory() as scratch:
        path = Path(scratch) / "TargetSearch.lean"
        path.write_text(driver, encoding="utf-8")
        print("Searching for a kernel-certified machine index. General proof search is unbounded.",
              file=sys.stderr, flush=True)
        result = subprocess.run([str(lean), str(path)], env=env, text=True,
                                capture_output=True, encoding="utf-8", errors="replace")
        if result.returncode:
            raise RuntimeError((result.stdout + result.stderr).strip())
        found = re.findall(r"\bUNIFORM_CODE\s+(\d+)\b", result.stdout)
        if len(found) != 1:
            raise RuntimeError("Lean returned no unique certified code: " + result.stdout)
        return int(found[0])


def decide_by_probes(inputs):
    """Let an expensive subdivision and a long sequence of probes progress separately."""
    from queue import Queue
    from threading import Thread
    from finite_kan import negative_witnesses
    from positive import positive_stages
    from mod2 import obstruction

    if obstruction(*inputs) is not None:
        return False
    answers = Queue()

    def search(stages, decision):
        try:
            if any(stages(*inputs)):
                answers.put((decision, None))
        except Exception as error:
            answers.put((None, error))

    for stages, decision in ((positive_stages, True), (negative_witnesses, False)):
        Thread(target=search, args=(stages, decision), daemon=True).start()
    decision, error = answers.get()
    if error is not None:
        raise RuntimeError(str(error)) from error
    return decision


def cp2_write(program, circuit):
    from cp2_facets import write_instance

    certificate = program["cp2"]
    labels = program["labels"]
    if certificate["kind"] == "cp9":
        write_instance(circuit, sys.stdout, labels, certificate)
    else:
        relabel = dict(certificate["map"])
        write_instance(circuit, sys.stdout, [labels[relabel[v]] for v in sorted(relabel)])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", nargs="?", default="-", help="JSON file or stdin")
    parser.add_argument("--full", action="store_true", help="bypass the two small-instance optimizations in the sphere reduction")
    parser.add_argument("--circuit", action="store_true", help="emit the full arithmetic translation for a sphere retract")
    parser.add_argument("--describe", action="store_true", help="print branch and target")
    parser.add_argument("--from-circuit", action="store_true", help="triangulate an integer circuit")
    parser.add_argument("--packed", action="store_true", help="emit a CP² instance in an exact compact encoding")
    parser.add_argument("--expand-packed", action="store_true", help="expand a compact CP² instance for this archive")
    parser.add_argument("--prepare", action="store_true", help="compute and print the general geometric witness")
    parser.add_argument("--materialize", action="store_true", help="print the specialized machine index")
    parser.add_argument("--lean", help="Lean 4.33.0 executable")
    parser.add_argument("--project", type=Path, help="built Lean 4.33.0 Mathlib project")
    args = parser.parse_args()
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    with ZipFile(sys.argv[0]) as archive:
        program = json.loads(archive.read("target.json"))
        if args.describe:
            print(json.dumps(program))
            return
        try:
            hard_backends = ("sphere_retract", "spherical_class", "cp2", "higher_whitehead")
            if (args.circuit or args.full) and program["backend"] not in hard_backends:
                raise ValueError("--circuit and --full require a reduction backend")
            if (args.packed or args.expand_packed) and program["backend"] != "cp2":
                raise ValueError("Compact instances require a recognized CP² target")
            if args.prepare:
                if program["backend"] != "higher_whitehead":
                    raise ValueError("--prepare requires the general higher Whitehead backend")
                from generic_extract import extract
                print(json.dumps(extract(program["target"]), separators=(",", ":")))
                return
            if args.materialize:
                print(specialize_code(archive, program, args))
                return
            raw = sys.stdin.read() if args.input == "-" else Path(args.input).read_bytes()
            data = json.loads(raw)
            request = {"mode": program["mode"], "target": program["target"]}
            if program["mode"] == "solve":
                labels = {(type(label), label): i for i, label in enumerate(program["labels"])}
                if not isinstance(data, dict):
                    raise ValueError("Expected an instance object with X, A and f")
                instance = {name: machine.read_rows(data.get(name), name) for name in ("X", "A")}
                instance["f"] = [[machine.natural(source, "source vertex"), labels[type(target), target]]
                                 for source, target in data["f"]]
                machine.check_instance(program["target"], instance)
                request["instance"] = instance
            elif not (args.from_circuit or args.expand_packed):
                request["input"] = machine.natural(data, "halting index")
            if program["backend"] == "cp2":
                from code_register import compile_code
                from register_history import compile_registers

                if args.expand_packed:
                    if not isinstance(data, dict) or data.get("encoding") != "cp2-circuit-v1" or data.get("target") != program["target"] or data.get("labels") != program["labels"]:
                        raise ValueError("Compact instance does not match this archive's target and labels")
                    cp2_write(program, data["circuit"])
                    return
                if args.from_circuit:
                    cp2_write(program, data)
                    return
                e = request["input"]
                if args.circuit or args.packed:
                    circuit = compile_registers(compile_code(e))
                    answer = {"encoding": "cp2-circuit-v1", "target": program["target"],
                              "labels": program["labels"], "circuit": circuit} if args.packed else circuit
                    print(json.dumps(answer, separators=(",", ":")))
                    return
                if not args.full and machine.evaluate(e, e, 128)[0] is not None:
                    print(json.dumps({"X": [[0]], "A": [], "f": []}))
                elif not args.full and e == 7 + 4 * 14:
                    # The diagonal program searches constant one forever.
                    boundary = program["target"]
                    vertices = sorted({v for face in boundary for v in face})
                    apex = max(vertices) + 1
                    print(json.dumps({"X": [[*face, apex] for face in boundary], "A": boundary,
                                      "f": [[v, program["labels"][v]] for v in vertices]}))
                else:
                    cp2_write(program, compile_registers(compile_code(e)))
                return
            if program["backend"] == "higher_whitehead":
                from bilinear import analyze_pairing, compile_circuit
                from code_register import compile_code
                from generic_extract import extract
                from generic_facets import write_instance
                from register_history import compile_registers

                if args.from_circuit:
                    circuit = data
                else:
                    e = request["input"]
                    if not (args.full or args.circuit) and machine.evaluate(e, e, 128)[0] is not None:
                        print(json.dumps({"X": [[0]], "A": [], "f": []}))
                        return
                    circuit = compile_registers(compile_code(e))
                if args.circuit:
                    print(json.dumps(circuit, separators=(",", ":")))
                    return
                witness = extract(program["target"])
                tensor = witness["tensor"]
                facts = analyze_pairing(tensor)
                if facts["factor"] is None:
                    from bilinear import compile_over_quotient
                    from number_field_ring import imaginary_quadratic_ideal, restrict_integer_circuit
                    ideal = imaginary_quadratic_ideal(facts)
                    if ideal is None:
                        from order_quotient import residue_factors
                        degrees = [len(factor["polynomial"]) - 1 for factor in residue_factors(facts)]
                        raise ValueError(f"Residue field degrees {degrees} require the general rank-stability arithmetic backend")
                    system = compile_over_quotient(tensor, restrict_integer_circuit(circuit), ideal)
                else:
                    system = compile_circuit(tensor, circuit)
                write_instance(witness, system, sys.stdout, program["labels"])
                return
            if args.from_circuit:
                raise ValueError("--from-circuit requires a CP² or general higher Whitehead backend")
            if program["backend"] in ("sphere_retract", "spherical_class"):
                from code_register import compile_code
                from register_history import compile_registers
                from sphere_facets import TARGET, write_instance

                e = request["input"]
                sphere = program["sphere"]
                transport = (sphere, program["labels"]) if "P" in sphere else None
                rim = [program["labels"][v] for v in sphere.get("inclusion", [])]
                if args.circuit:
                    print(json.dumps(compile_registers(compile_code(e)), separators=(",", ":")))
                    return
                # A witnessed halt and unbounded search of constant one both
                # have small exact outputs. Other indices use the full reduction.
                if not args.full and machine.evaluate(e, e, 128)[0] is not None:
                    print(json.dumps({"X": [[0]], "A": [], "f": []}))
                elif not args.full and e == 7 + 4 * 14:
                    if transport is None:
                        boundary, f = TARGET, list(enumerate(rim))
                    else:
                        boundary = sphere["P"]
                        f = [[v, program["labels"][w]] for v, w in sphere["i"]]
                    apex = 1 + max(max(face) for face in boundary)
                    print(json.dumps({"X": [sorted([*face, apex]) for face in boundary],
                                      "A": [sorted(face) for face in boundary], "f": f}))
                else:
                    write_instance(compile_registers(compile_code(e)), sys.stdout, rim, transport)
                return
            if program["backend"] == "finite_probes":
                inputs = program["target"], instance["X"], instance["A"], instance["f"]
                print(json.dumps({"extends": decide_by_probes(inputs)}))
                return
            request["code"] = specialize_code(archive, program, args)
            result = machine.run(request)
            if program["mode"] == "reduce":
                result["instance"]["f"] = [[a, program["labels"][b]] for a,b in result["instance"]["f"]]
                print(json.dumps(result["instance"]))
            else:
                print(json.dumps({"extends": result["extends"]}))
        except (KeyError, TypeError, OSError, ValueError, RuntimeError) as error:
            parser.exit(1, str(error) + "\n")
