import unittest

from sphere_cw import compile_circuit, evaluate_circuit


def twice_equals(rhs):
    return {"variables": ["x"],
            "gates": [{"out": "two", "op": "const", "value": 2},
                      {"out": "negative_rhs", "op": "const", "value": -rhs},
                      {"out": "twice", "op": "mul", "left": "two", "right": "x"},
                      {"out": "result", "op": "add", "left": "twice", "right": "negative_rhs"}],
            "zero": ["result"]}


def residuals(diagram, degrees):
    result = []
    for cell in diagram["X"]["four_cells"]:
        value = 0
        for term in cell["attaching"]:
            if "sphere" in term:
                coefficient = diagram["f"]["eta_coefficients"][term["sphere"]]
            else:
                left, right = term["whitehead"]
                coefficient = diagram["target"]["whitehead_square"] * degrees[left] * degrees[right]
            value += term["coefficient"] * coefficient
        result.append(value)
    return result


def degrees(diagram, values, sign):
    result = {name: sign for name in diagram["unit_spheres"].values()}
    for name, pair in diagram["wire_spheres"].items():
        for sphere in pair.values():
            result[sphere] = sign * values[name]
    return result


class SphereCWTests(unittest.TestCase):
    def test_twice_equals_two_extension_both_unit_signs(self):
        circuit = twice_equals(2)
        diagram = compile_circuit(circuit)
        values, satisfied = evaluate_circuit(circuit, {"x": 1})
        self.assertTrue(satisfied)
        self.assertEqual(diagram["X"]["three_spheres"], diagram["A"]["three_spheres"])
        for sign in (-1, 1):
            self.assertEqual(residuals(diagram, degrees(diagram, values, sign)),
                             [0] * len(diagram["X"]["four_cells"]))

    def test_twice_equals_one_nonzero_parity_residual(self):
        circuit = twice_equals(1)
        diagram = compile_circuit(circuit)
        for x in range(-10, 11):
            values, satisfied = evaluate_circuit(circuit, {"x": x})
            self.assertFalse(satisfied)
            for sign in (-1, 1):
                unattached = residuals(diagram, degrees(diagram, values, sign))
                self.assertTrue(all(residual == 0 for residual in unattached[:-1]))
                self.assertEqual(unattached[-1], 2 - 4 * x)
                self.assertEqual(unattached[-1] % 4, 2)

    def test_repeated_wire_and_multiple_zero_constraints(self):
        circuit = {"variables": ["x"],
                   "gates": [{"out": "twice", "op": "add", "left": "x", "right": "x"},
                             {"out": "square", "op": "mul", "left": "x", "right": "x"}],
                   "zero": ["twice", "square"]}
        diagram = compile_circuit(circuit)
        values, satisfied = evaluate_circuit(circuit, {"x": -2})
        self.assertFalse(satisfied)
        self.assertEqual(residuals(diagram, degrees(diagram, values, 1))[-2:], [8, -8])

    def test_empty_circuit_and_reject_forward_reference(self):
        empty = {"variables": [], "gates": [], "zero": []}
        diagram = compile_circuit(empty)
        self.assertEqual(residuals(diagram, {"u0": -1, "v0": -1}), [0])
        invalid = {"variables": [],
                   "gates": [{"out": "x", "op": "add", "left": "x", "right": "x"}],
                   "zero": []}
        with self.assertRaises(ValueError):
            compile_circuit(invalid)


if __name__ == "__main__":
    unittest.main()