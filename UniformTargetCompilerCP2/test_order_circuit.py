"""Finite-module descent regression, with a genuinely nonzero kernel witness."""

import unittest

from order_circuit import compile_order_circuit
from sphere_cw import evaluate_circuit


class OrderCircuitTests(unittest.TestCase):
    def test_rational_coefficient_order(self):
        presentation = {"multiplication": [[[1]]], "field_polynomial": [0, 1],
                        "order_basis": [([1], 1)], "kernel": []}
        circuit = {"variables": [],
                   "gates": [{"out": "a", "op": "const", "value": [3]},
                             {"out": "b", "op": "const", "value": [-3]},
                             {"out": "s", "op": "add", "left": "a", "right": "b"}],
                   "zero": ["s"]}
        compiled = compile_order_circuit(circuit, presentation)
        _, satisfied = evaluate_circuit(compiled, dict(zip(compiled["variables"], [0, 1], strict=True)))
        self.assertTrue(satisfied)
        circuit["zero"] = ["a"]
        compiled = compile_order_circuit(circuit, presentation)
        _, satisfied = evaluate_circuit(compiled, dict(zip(compiled["variables"], [0, 1], strict=True)))
        self.assertFalse(satisfied)

    def test_imaginary_coefficients_and_kernel(self):
        # Z[i]^2 -> Z[i], (a,b) -> a+bi. A Z-basis of its kernel
        # is (-i,1), (1,i). The constant vector (0,1) squares to (-1,0).
        presentation = {"multiplication": [[[1, 0], [0, 1]], [[0, 1], [-1, 0]]],
                        "field_polynomial": [1, 0, 1],
                        "order_basis": [([1], 1), ([0, 1], 1)],
                        "kernel": [[([0, -1], 1), ([1], 1)], [([1], 1), ([0, 1], 1)]]}
        circuit = {"variables": ["raw"],
                   "gates": [{"out": "unit", "op": "const", "value": [1, 0]},
                             {"out": "i", "op": "const", "value": [0, 1]},
                             {"out": "square", "op": "mul", "left": "i", "right": "i"},
                             {"out": "s", "op": "add", "left": "square", "right": "unit"}],
                   "zero": ["s", "raw"]}
        result = compile_order_circuit(circuit, presentation)
        assignment = [1j, 1, 1j, -1j, -1j, 1, 0, 0, 1, 0]
        self.assertEqual(len(result["variables"]), len(assignment))
        values = dict(zip(result["variables"], assignment, strict=True))
        for gate in result["gates"]:
            if gate["op"] == "const":
                value = gate["value"]
            else:
                left, right = values[gate["left"]], values[gate["right"]]
                value = left + right if gate["op"] == "add" else left * right
            values[gate["out"]] = value
        self.assertTrue(all(values[wire] == 0 for wire in result["zero"]))


if __name__ == "__main__":
    unittest.main()
