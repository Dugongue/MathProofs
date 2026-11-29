"""Compile a finite simply connected target to a runnable Python zip application."""

import argparse
import json
import os
import tempfile
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from acyclic import is_integrally_acyclic
from cp2_transport import recognize_cp2
from cubic_target import match_cubic_target
from recognize import parse_complex, recognize
from sphere_retract import sphere_retract


def compile_target(data):
    labels, faces = parse_complex(data)
    maximal = []
    for face in sorted(faces, key=len, reverse=True):
        if not any(set(face).issubset(other) for other in maximal):
            maximal.append(face)
    maximal = sorted(maximal)
    cubic = match_cubic_target(maximal)
    if cubic is not None:
        return {"mode": "reduce", "sphere": None, "cp2": None, "cubic": cubic, "labels": labels,
                "target": maximal, "critical_dimension": 4, "code": None, "backend": "higher_whitehead"}
    report = recognize([list(face) for face in maximal])
    if not report["connected"] or report["rational_h1_obstruction"]:
        raise ValueError("The target violates the simple-connectivity promise")
    hard = report["first_relation_degree"] is not None
    common = set.intersection(*(set(face) for face in maximal))
    rationally_acyclic = report["top_rational_cohomology_degree"] == 0
    contractible = bool(common) or (rationally_acyclic and is_integrally_acyclic(maximal))
    backend = "constant" if contractible else "finite_probes" if not hard else "higher_whitehead"
    retract = sphere_retract(maximal) if hard and report["first_relation_degree"] == 4 else None
    cp2 = recognize_cp2(maximal) if hard and report["first_relation_degree"] == 6 else None
    if cp2 is not None:
        backend = "cp2"
    elif retract is not None:
        backend = "sphere_retract"
    elif hard and report["dimension"] <= 3 and report["betti_numbers"][2]:
        from spherical_class import find_class, verify_class
        witness = find_class(maximal)
        if not verify_class(maximal, witness):
            raise ValueError("The spherical class failed its integral certificate check")
        retract = {"P": witness["P"], "i": list(witness["i"].items()),
                   "orientation": witness["orientation"],
                   "c": [[list(face), value] for face, value in witness["c"].items()]}
        backend = "spherical_class"
    return {"mode": "reduce" if hard else "solve", "sphere": retract, "cp2": cp2, "cubic": None, "labels": labels,
            "target": maximal, "critical_dimension": report["first_relation_degree"],
            "code": 14 if contractible else None, "backend": backend}


def write_application(program, destination):
    sources = Path(__file__).resolve().parent
    files = ["runtime.py", "machine.py", "Spec.lean", "FairSearch.lean", "positive.py", "finite_kan.py", "mod2.py",
             "sphere_cw.py", "sphere_facets.py", "whitehead.py", "junction.py", "sphere_collar.py",
             "register_history.py", "code_register.py", "dio_circuit.py", "cp2_geometry.py",
             "cp2_facets.py", "cp2_transport.py", "generic_cells.py", "generic_facets.py", "generic_extract.py",
             "spherical_lattice.py", "fat_witness.py", "rational_tensor.py", "recognize.py",
             "spherical_class.py", "bilinear.py", "number_field_ring.py", "order_quotient.py",
             "generalized_arithmetic.py", "pari_backend.py", "rank_stable.py", "selmer_local.py",
             "rank_stable_formula.py", "totally_real_formula.py", "order_circuit.py", "cubic_target.py",
             "field_product.py"]
    # Finish the archive before installing it so an interrupted build is safe.
    with tempfile.TemporaryDirectory(dir=destination.parent) as scratch:
        archive = Path(scratch) / "target.pyz"
        with ZipFile(archive, "w", compression=ZIP_DEFLATED) as out:
            for name in files:
                out.write(sources / name, name)
            out.writestr("target.json", json.dumps(program))
            out.writestr("__main__.py", "from runtime import main\nmain()\n")
        # Publish atomically without replacing a concurrently created result.
        if os.name == "nt":
            archive.rename(destination)
        else:
            os.link(archive, destination)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    if args.output.suffix.lower() != ".pyz" or args.output.exists():
        parser.error("Choose a new output file with the .pyz extension")
    try:
        program = compile_target(json.loads(args.target.read_bytes()))
        write_application(program, args.output)
    except (OSError, ValueError) as error:
        parser.exit(1, str(error) + "\n")
    print(json.dumps({"branch": program["mode"], "output": str(args.output),
                      "critical_dimension": program["critical_dimension"]}))


if __name__ == "__main__":
    main()
