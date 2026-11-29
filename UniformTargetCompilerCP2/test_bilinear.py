from itertools import product
import unittest

from bilinear import _integer_roots, analyze_pairing, compile_circuit, compile_over_quotient
from sphere_cw import evaluate_circuit


def assignment_value(u, v, matrix):
    return sum(u[i] * a * v[j] for i, row in enumerate(matrix)
               for j, a in enumerate(row))


def form_equation(assignments, B, row):
    return [sum(n * assignment_value(assignments[a], assignments[b], matrix)
                for a, b, n in row["terms"]) for matrix in B]


def put_element(diagram_element, matrix, facts, values):
    left, right = len(facts["left_basis"]), len(facts["right_basis"])
    for columns, basis, flat, rank in zip(diagram_element,
                                          [facts["left_basis"], facts["right_basis"]],
                                          [matrix[:left * left], matrix[left * left:]],
                                          [left, right]):
        for index, label in enumerate(columns):
            values[label] = [sum(basis[row][j] * flat[row * rank + index]
                                 for row in range(rank)) for j in range(len(basis[0]))]


def unit_vector(facts):
    return tuple(sum(coefficient * basis[i] for coefficient, basis in
                     zip(facts["unit"], facts["center"]))
                 for i in range(len(facts["center"][0])))


class BilinearCompilerTests(unittest.TestCase):
    def assert_equations(self, B, diagram, values):
        self.assertEqual(set(values), set(diagram["left_variables"] + diagram["right_variables"]))
        for row in diagram["equations"]:
            self.assertEqual(form_equation(values, B, row), row["rhs"], row)

    def test_original_lattices_and_negative_gate_values(self):
        B = [[[10, 14], [15, 21]], [[-6, -8], [-9, -12]]]
        circuit = {"variables": ["x", "y"],
                   "gates": [{"out": "t", "op": "mul", "left": "x", "right": "y"},
                             {"out": "s", "op": "const", "value": 6},
                             {"out": "z", "op": "add", "left": "t", "right": "s"}],
                   "zero": ["z"]}
        chosen, holds = evaluate_circuit(circuit, {"x": -2, "y": 3})
        self.assertTrue(holds)
        facts = analyze_pairing(B)
        self.assertEqual(len(facts["left_basis"]), 1)
        self.assertEqual(len(facts["right_basis"]), 2)
        diagram = compile_circuit(B, circuit)
        unit = unit_vector(facts)
        values = {}
        put_element(diagram["frame"], unit, facts, values)
        for name, value in chosen.items():
            put_element(diagram["wires"][name], [value * x for x in unit], facts, values)
        for elements in diagram["ideal_witnesses"]:
            for element in elements:
                put_element(element, [0] * len(unit), facts, values)
        self.assert_equations(B, diagram, values)

    def test_nonzero_kernel_witness_in_product_center(self):
        B = [[[2, 0], [0, 0]], [[0, 0], [0, 3]]]
        facts = analyze_pairing(B)
        diagram = compile_circuit(B, {"variables": ["x"], "gates": [], "zero": ["x"]})
        unit = unit_vector(facts)
        kernel = [tuple(value - image * one for value, one in zip(basis, unit))
                  for basis, image in zip(facts["center"], facts["factor"])]
        kernel = [row for row in kernel if any(row)]
        self.assertEqual(len(facts["center"]), 2)
        self.assertTrue(kernel)
        values = {}
        put_element(diagram["frame"], unit, facts, values)
        put_element(diagram["wires"]["x"], kernel[0], facts, values)
        for index, variables in enumerate(diagram["ideal_witnesses"][0]):
            put_element(variables, unit if index == 0 else [0] * len(unit), facts, values)
        self.assert_equations(B, diagram, values)
        values[diagram["ideal_witnesses"][0][0][0][0]] = [0, 0]
        self.assertTrue(any(form_equation(values, B, row) != row["rhs"]
                            for row in diagram["equations"]))

    def test_noncommutative_adjoint_and_nilpotent_center(self):
        dot = analyze_pairing([[[1, 0], [0, 1]]])
        self.assertEqual(len(dot["adjoint"]), 4)
        self.assertEqual(len(dot["center"]), 1)
        self.assertIn(dot["factor"], [(1,), (-1,)])
        dual = analyze_pairing([[[1, 0], [0, 0]], [[0, 1], [1, 0]]])
        self.assertEqual(len(dual["center"]), 2)
        self.assertIsNotNone(dual["factor"])
        self.assertEqual(sum(a * b for a, b in zip(dual["unit"], dual["factor"])), 1)
        for (i, a), (j, b) in product(enumerate(dual["factor"]), repeat=2):
            self.assertEqual(sum(x * y for x, y in zip(dual["table"][i][j], dual["factor"])),
                             a * b)

    def test_no_rational_residue_for_gaussian_multiplication(self):
        B = [[[1, 0], [0, -1]], [[0, 1], [1, 0]]]
        self.assertIsNone(analyze_pairing(B)["factor"])
        with self.assertRaisesRegex(ValueError, "no rational residue"):
            compile_circuit(B, {"variables": [], "gates": [], "zero": []})

    def test_generic_quotient_without_rational_factor(self):
        B = [[[1, 0], [0, -1]], [[0, 1], [1, 0]]]
        facts = analyze_pairing(B)
        unit = unit_vector(facts)
        circuit = {"variables": ["x"],
                   "gates": [{"out": "square", "op": "mul", "left": "x", "right": "x"},
                             {"out": "one", "op": "const", "value": 1},
                             {"out": "z", "op": "add", "left": "square", "right": "one"}],
                   "zero": ["z"]}
        diagram = compile_over_quotient(B, circuit, [])
        # Find the integral basis coordinates of a square root of -1.
        table = facts["table"]
        crt = next(coordinates for coordinates in product(range(-2, 3), repeat=len(table))
                   if tuple(sum(a * b * table[i][j][k]
                                for i, a in enumerate(coordinates)
                                for j, b in enumerate(coordinates)) for k in range(len(table)))
                   == tuple(-value for value in facts["unit"]))
        root = [sum(a * b for a, b in zip(crt, column)) for column in zip(*facts["center"])]
        values = {}
        put_element(diagram["frame"], unit, facts, values)
        for name, matrix in (("x", root), ("square", [-v for v in unit]),
                             ("one", unit), ("z", [0] * len(unit))):
            put_element(diagram["wires"][name], matrix, facts, values)
        self.assert_equations(B, diagram, values)

    def test_exact_root_isolation(self):
        self.assertEqual(_integer_roots([1, -5, -8, 48]), [-3, 4])
        self.assertEqual(_integer_roots([1, 0, -2]), [])
        self.assertEqual(_integer_roots([1, -(10**80)]), [10**80])
        self.assertEqual(_integer_roots([1, 0, 0]), [0])


if __name__ == "__main__":
    unittest.main()