"""Run a supplied Mathlib Code numeral on JSON data, without loading source."""

import argparse
import json
from math import isqrt
from pathlib import Path
import sys


def pair(left, right):
    """Mathlib's Nat.pair."""
    return right * right + left if left < right else left * left + left + right


def unpair(value):
    root = isqrt(value)
    offset = value - root * root
    return (offset, root) if offset < root else (root, offset - root)


def natural(value, field):
    if type(value) is int and value >= 0:
        return value
    if isinstance(value, str) and value and value.isascii() and value.isdecimal():
        return int(value)
    raise ValueError(f"{field} must be a natural number or a decimal natural-number string")


def encode_list(values, encode):
    result = 0
    for value in reversed(values):
        result = 1 + pair(encode(value), result)
    return result


def decode_list(value, decode):
    result = []
    while value:
        head, value = unpair(value - 1)
        result.append(decode(head))
    return result


def encode_complex(facets):
    return encode_list(facets, lambda face: encode_list(face, int))


def decode_complex(value):
    return decode_list(value, lambda face: decode_list(face, int))


def encode_instance(instance):
    x, a, f = (instance[key] for key in ("X", "A", "f"))
    return pair(encode_complex(x), pair(encode_complex(a), encode_list(f, lambda p: pair(*p))))


def decode_instance(value):
    x, inner = unpair(value)
    a, f = unpair(inner)
    return {"X": decode_complex(x), "A": decode_complex(a), "f": decode_list(f, unpair)}


def read_rows(value, field):
    if not isinstance(value, list) or any(not isinstance(row, list) for row in value):
        raise ValueError(f"{field} must be an array of arrays")
    return [[natural(item, field) for item in row] for row in value]


def facet_sets(facets, field):
    if any(not face or any(a >= b for a, b in zip(face, face[1:])) for face in facets):
        raise ValueError(f"{field} facets must be nonempty increasing vertex lists")
    sets = {frozenset(face) for face in facets}
    by_size = {}
    for face in sets:
        by_size.setdefault(len(face), []).append(face)
    if len(sets) != len(facets):
        raise ValueError(f"{field} facets must be distinct and inclusion-maximal")
    larger_by_vertex = {}
    for size in sorted(by_size, reverse=True):
        for face in by_size[size]:
            index = min((larger_by_vertex.get(v, ()) for v in face), key=len)
            if any(face < other for other in index):
                raise ValueError(f"{field} facets must be distinct and inclusion-maximal")
        for face in by_size[size]:
            for vertex in face:
                larger_by_vertex.setdefault(vertex, []).append(face)
    return sets


def check_instance(target, instance):
    """Validate the natural-labeled facet and map format in Spec.lean."""
    target_faces = facet_sets(target, "target")
    x_faces = facet_sets(instance["X"], "X")
    a_faces = facet_sets(instance["A"], "A")
    if a_faces:
        boundary_vertices = set().union(*a_faces)
        around = {}
        for face in x_faces:
            for vertex in face & boundary_vertices:
                around.setdefault(vertex, []).append(face)
        for face in a_faces:
            index = min((around.get(v, ()) for v in face), key=len)
            if not any(face <= enclosing for enclosing in index):
                raise ValueError("A must be a subcomplex of X")
    rows = instance["f"]
    if any(len(row) != 2 for row in rows):
        raise ValueError("f must list source-target vertex pairs")
    mapping = dict(rows)
    if len(mapping) != len(rows) or set(mapping) != set().union(*a_faces):
        raise ValueError("f must give exactly one image for each vertex of A")
    if not set(mapping.values()) <= set().union(*target_faces):
        raise ValueError("f uses a vertex outside the target")
    for face in a_faces:
        image = {mapping[vertex] for vertex in face}
        if not any(image <= enclosing for enclosing in target_faces):
            raise ValueError("f does not send each facet of A into a simplex of the target")


def evaluate(code, argument, step_limit=None):
    """Execute Code.eval with an explicit stack and an optional code-entry limit.

    None as a result denotes only that the limit was reached. The interpreter
    does not decide divergence. Each integer code is decoded by ofNatCode's
    constructor cases as it is entered.
    """
    stack = []
    steps = 0
    value = None
    while True:
        if value is None:
            if step_limit is not None and steps == step_limit:
                return None, steps
            steps += 1
            if code == 0:
                value = 0
            elif code == 1:
                value = argument + 1
            elif code in (2, 3):
                value = unpair(argument)[code - 2]
            else:
                payload, tag = divmod(code - 4, 4)
                if tag == 3:
                    fixed, start = unpair(argument)
                    stack.append(("search", payload, fixed, start))
                    code = payload
                else:
                    first, second = unpair(payload)
                    if tag == 0:
                        stack.append(("pair-left", second, argument))
                        code = first
                    elif tag == 1:
                        fixed, count = unpair(argument)
                        if count:
                            stack.append(("recursion", second, fixed, 0, count))
                        code, argument = first, fixed
                    else:
                        stack.append(("composition", first))
                        code = second
            continue

        if not stack:
            return value, steps
        kind, *frame = stack.pop()
        if kind == "pair-left":
            code, argument = frame
            stack.append(("pair-right", value))
            value = None
        elif kind == "pair-right":
            value = pair(frame[0], value)
        elif kind == "composition":
            code, argument, value = frame[0], value, None
        elif kind == "recursion":
            code, fixed, index, count = frame
            if index + 1 < count:
                stack.append(("recursion", code, fixed, index + 1, count))
            argument, value = pair(fixed, pair(index, value)), None
        else:
            code, fixed, index = frame
            if value == 0:
                value = index
            else:
                index += 1
                stack.append(("search", code, fixed, index))
                argument, value = pair(fixed, index), None


def run(request):
    if not isinstance(request, dict):
        raise ValueError("request must be a JSON object")
    mode = request.get("mode")
    if mode not in ("eval", "solve", "reduce"):
        raise ValueError("mode must be eval, solve, or reduce")
    code = natural(request.get("code"), "code")
    budget = natural(request["steps"], "steps") if "steps" in request else None

    if mode == "eval":
        argument = natural(request.get("input"), "input")
    else:
        target = read_rows(request.get("target"), "target")
        if mode == "solve":
            raw = request.get("instance")
            if not isinstance(raw, dict):
                raise ValueError("instance must be an object with X, A and f")
            instance = {key: read_rows(raw.get(key), key) for key in ("X", "A", "f")}
            check_instance(target, instance)
            argument = encode_instance(instance)
        else:
            facet_sets(target, "target")
            argument = natural(request.get("input"), "input")

    value, steps = evaluate(code, argument, budget)
    result = {"mode": mode, "steps": steps, "input": str(argument)}
    if value is None:
        return {**result, "status": "step_limit"}
    result.update(status="ok", value=str(value))
    if mode == "solve":
        if value not in (0, 1):
            raise ValueError("the supplied solver code did not return 0 or 1")
        result["extends"] = bool(value)
    elif mode == "reduce":
        decoded = decode_instance(value)
        check_instance(target, decoded)
        result["instance"] = decoded
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", nargs="?", default="-", help="JSON file or - for stdin")
    args = parser.parse_args()
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    try:
        raw = sys.stdin.read() if args.input == "-" else Path(args.input).read_text(encoding="utf-8-sig")
        print(json.dumps(run(json.loads(raw))))
    except (OSError, ValueError) as error:
        print(json.dumps({"status": "error", "message": str(error)}))
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
