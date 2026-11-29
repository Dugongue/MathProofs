"""Reproduce packed and explicit halting reductions on the cubic fixture."""

import argparse
import json
from pathlib import Path
import subprocess
import sys

from compiler import compile_target, write_application
from cubic_target import cubic_target
from dio_circuit import Builder
from verify_cubic_streams import audit


def write_json(path, value):
    path.write_text(json.dumps(value, separators=(",", ":")), encoding="ascii")


def run_benchmark(destination, pari, expanded=False):
    destination.mkdir(parents=True, exist_ok=False)
    target = cubic_target()
    write_json(destination / "target.json", target)
    archive = destination / "cubic.pyz"
    write_application(compile_target(target), archive)
    command = [sys.executable, str(archive), "--pari", str(pari.resolve())]
    for index in (0, 11):
        packed = destination / f"index-{index}-packed.json"
        with packed.open("wb") as output:
            subprocess.run([*command, "--full", "--packed"], input=str(index).encode("ascii"),
                           stdout=output, check=True)
        with packed.open(encoding="ascii") as output:
            result = json.load(output)
        receipt = result["arithmetic"]["data"]["receipt"]
        print(json.dumps({"index": index, "register_circuit_gates": len(result["circuit"]["gates"]),
                          "certificate": receipt}), flush=True)

    if expanded:
        # Code 7 searches the constant-zero function and code 11 searches the
        # successor function. Their diagonal behavior is equivalent to the
        # two stated equations over Z. The latter has a root in the cubic field.
        for index, constant in ((7, 8), (11, 2)):
            builder = Builder()
            z = builder.integer()
            builder.eq(builder.mul(z, builder.mul(z, z)), builder.const(constant))
            circuit = destination / f"index-{index}-equivalent-integer-circuit.json"
            write_json(circuit, builder.circuit())
            instance = destination / f"index-{index}-simplicial.json"
            with instance.open("wb") as output:
                subprocess.run([*command, "--from-circuit", str(circuit)], stdout=output, check=True)
            print(json.dumps({"index": index, **audit(target, instance)}), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path, help="a new output directory")
    parser.add_argument("--pari", type=Path, required=True)
    parser.add_argument("--expanded", action="store_true", help="also write both explicit facet streams")
    args = parser.parse_args()
    run_benchmark(args.destination, args.pari, expanded=args.expanded)


if __name__ == "__main__":
    main()