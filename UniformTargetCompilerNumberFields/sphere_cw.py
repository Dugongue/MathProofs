"""Compile an integral arithmetic circuit to a cellular extension pair for S².

Run `python sphere_cw.py [circuit.json]`, omitting the filename to read stdin.
Input JSON has "variables" (distinct wire names), "gates" (in dependency
order), and "zero" (wires required to vanish). A gate is either
{"out":"t","op":"const","value":42} or
{"out":"t","op":"add","left":"a","right":"b"} (also "mul").
Free variables and gate values range over Z; constants may be negative.

Output JSON describes based wedges with one shared basepoint. A is the wedge
of the named 3-spheres in X. The "f" entries send those spheres to multiples
of the Hopf generator η. Every 4-cell attachment is a signed sum of inclusions
of 3-spheres and Whitehead products of inclusions of 2-spheres. A signed sum
is realized by pinch maps and integer degrees. We use [ι₂,ι₂] = 2η.

If a bilinear row is Σ a_ij u_i v_j = c, its attaching word is
s - Σ a_ij [u_i,v_j] and f(s) = 2cη. The composed attaching map has Hopf
coefficient 2(c - Σ a_ij u_i v_j), so the cell fills exactly when the row
holds. u₀v₀ = 1 and u_t v₀ = u₀v_t identify each wire value on both sides.
This compiler accepts circuits and produces cellular data.
"""

import argparse
import json
from pathlib import Path
import sys


def _wire(value):
    if not isinstance(value, str) or not value:
        raise ValueError("wire names must be nonempty strings")
    return value


def _parse(circuit):
    if not isinstance(circuit, dict):
        raise ValueError("the circuit must be a JSON object")
    if set(circuit) != {"variables", "gates", "zero"}:
        raise ValueError("the circuit must contain variables, gates, and zero")
    variables, gates, zero = (circuit[key] for key in ("variables", "gates", "zero"))
    if any(not isinstance(rows, list) for rows in (variables, gates, zero)):
        raise ValueError("variables, gates, and zero must be lists")
    variables = [_wire(name) for name in variables]
    known = set(variables)
    if len(known) != len(variables):
        raise ValueError("variable names must be distinct")
    for gate in gates:
        if not isinstance(gate, dict):
            raise ValueError("each gate must be an object")
        name = _wire(gate.get("out"))
        if name in known:
            raise ValueError(f"wire {name!r} is defined more than once")
        operation = gate.get("op")
        if operation == "const":
            if set(gate) != {"out", "op", "value"} or type(gate["value"]) is not int:
                raise ValueError("const gates must provide one integer value")
        elif operation in ("add", "mul"):
            if set(gate) != {"out", "op", "left", "right"}:
                raise ValueError("add and mul gates must provide left and right inputs")
            if any(_wire(gate[key]) not in known for key in ("left", "right")):
                raise ValueError(f"wire {name!r} depends on a wire not yet defined")
        else:
            raise ValueError("gate operation must be const, add, or mul")
        known.add(name)
    zero = [_wire(name) for name in zero]
    if any(name not in known for name in zero):
        raise ValueError("zero constraints must refer to defined wires")
    return variables, gates, zero


def evaluate_circuit(circuit, assignment):
    """Return every wire value and whether the specified zero constraints hold."""
    variables, gates, zero = _parse(circuit)
    if not isinstance(assignment, dict) or assignment.keys() != set(variables):
        raise ValueError("assign exactly the free variables")
    if any(type(value) is not int for value in assignment.values()):
        raise ValueError("assignments must give integer values")
    values = dict(assignment)
    for gate in gates:
        operation = gate["op"]
        if operation == "const":
            value = gate["value"]
        else:
            left, right = (values[gate[key]] for key in ("left", "right"))
            value = left + right if operation == "add" else left * right
        values[gate["out"]] = value
    return values, all(values[name] == 0 for name in zero)


def compile_circuit(circuit):
    """Return the explicit finite CW pair and boundary map described above."""
    variables, gates, zero = _parse(circuit)
    names = variables + [gate["out"] for gate in gates]
    indices = {name: index for index, name in enumerate(names, 1)}
    rows = [([(0, 0, 1)], 1)]
    for index in indices.values():
        rows.append(([(index, 0, 1), (0, index, -1)], 0))
    for gate in gates:
        index = indices[gate["out"]]
        operation = gate["op"]
        if operation == "const":
            rows.append(([(index, 0, 1)], gate["value"]))
        else:
            left, right = (indices[gate[key]] for key in ("left", "right"))
            terms = [(index, 0, 1)]
            if operation == "add":
                terms.extend([(left, 0, -1), (right, 0, -1)])
            else:
                terms.append((left, right, -1))
            rows.append((terms, 0))
    rows.extend(([(indices[name], 0, 1)], 0) for name in zero)

    def sphere_pair(index):
        return {"left": f"u{index}", "right": f"v{index}"}

    two_spheres = [sphere for index in range(len(names) + 1)
                   for sphere in sphere_pair(index).values()]
    three_spheres = [f"s{index}" for index in range(len(rows))]
    attaching = []
    eta_coefficients = {}
    for index, (sphere, (terms, rhs)) in enumerate(zip(three_spheres, rows)):
        word = [{"sphere": sphere, "coefficient": 1}]
        for left, right, coefficient in terms:
            word.append({"whitehead": [f"u{left}", f"v{right}"],
                         "coefficient": -coefficient})
        attaching.append({"cell": f"e{index}", "attaching": word})
        eta_coefficients[sphere] = 2 * rhs
    return {
        "target": {"space": "S^2", "hopf_generator": "eta",
                   "whitehead_square": 2},
        "basepoint": "*",
        "X": {"two_spheres": two_spheres, "three_spheres": three_spheres,
              "four_cells": attaching},
        "A": {"three_spheres": three_spheres},
        "f": {"eta_coefficients": eta_coefficients},
        "unit_spheres": sphere_pair(0),
        "wire_spheres": {name: sphere_pair(index) for name, index in indices.items()},
    }


def main():
    parser = argparse.ArgumentParser(
        description="Compile integer circuit equations to a CW extension instance for S².")
    parser.add_argument("input", nargs="?", type=Path, help="circuit JSON file (default stdin)")
    args = parser.parse_args()
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    try:
        raw = (sys.stdin.read() if args.input is None
               else args.input.read_text(encoding="utf-8-sig"))
        diagram = compile_circuit(json.loads(raw))
    except (OSError, ValueError) as error:
        parser.exit(1, f"{error}\n")
    print(json.dumps(diagram))


if __name__ == "__main__":
    main()