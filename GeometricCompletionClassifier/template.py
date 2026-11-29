"""Read a marked homogeneous cup polynomial from JSON and extract Theorem 1's branch."""

import json
import sys
from math import factorial, prod


def classify(data):
    degree = data["degree"]
    measured = data["measured"]
    unknown = data["unknown"]
    outputs = data["outputs"]
    if (any(type(v) is not int for v in (degree, measured, unknown, outputs))
            or degree < 1 or measured < 0 or unknown < 0 or outputs < 1):
        raise ValueError("Invalid degree, variable counts or output count")
    coefficients = {}
    for powers, vector in data["terms"]:
        if (len(powers) != measured + unknown or len(vector) != outputs
                or any(type(k) is not int or k < 0 for k in powers)
                or sum(powers) != degree or any(type(c) is not int for c in vector)):
            raise ValueError("Invalid homogeneous monomial")
        key = tuple(powers)
        aggregate = coefficients.setdefault(key, [0] * outputs)
        for j, c in enumerate(vector):
            aggregate[j] += c

    constant = []
    linear = [[] for _ in range(unknown)]
    for powers, vector in sorted(coefficients.items()):
        if not any(vector):
            continue
        slots = [i for i, power in enumerate(powers) for _ in range(power)]
        free = [i for i in slots if i >= measured]
        if len(free) >= 2:
            left, right = free[:2]
            slots.remove(left)
            slots.remove(right)
            scale = prod(factorial(power) for power in powers)
            return {"branch": "arithmetic", "left": left, "right": right,
                    "sphere_labels": slots, "multiplier": [scale * c for c in vector],
                    "source_dimension": 2 * degree}
        summand = [list(powers[:measured]), vector]
        if free:
            linear[free[0] - measured].append(summand)
        else:
            constant.append(summand)
    return {"branch": "linear", "constant": constant, "coefficients_of_unknowns": linear}


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Usage: python template.py template.json")
    with open(sys.argv[1], encoding="utf-8") as source:
        print(json.dumps(classify(json.load(source)), indent=2))
