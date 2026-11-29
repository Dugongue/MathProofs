from itertools import combinations
import unittest

from cubic_target import cubic_certificate, cubic_target
from field_product import compile_circuit, validate_product
from generic_facets import compile_system


def _multiply(tensor, a, b):
    return tuple(sum(a[i] * b[j] * m[i][j] for i in range(len(a)) for j in range(len(b)))
                 for m in tensor)


def _tensor_from_table(table):
    return [[[entry[k] for entry in row] for row in table] for k in range(len(table))]


class FieldProductTests(unittest.TestCase):
    def assert_equations(self, B, system, assignment):
        self.assertEqual(set(assignment), set(system["left_variables"] + system["right_variables"]))
        for equation in system["equations"]:
            values = [_multiply(B, assignment[a], assignment[b]) for a, b, _ in equation["terms"]]
            lhs = [sum(term[2] * value[k] for term, value in zip(equation["terms"], values, strict=True))
                   for k in range(len(B))]
            self.assertEqual(lhs, equation["rhs"])

    def test_cubic_circuit_and_unequal_frames(self):
        B = cubic_certificate()["tensor"]
        circuit = {"variables": ["θ"], "gates": [
            {"out": "θ²", "op": "mul", "left": "θ", "right": "θ"},
            {"out": "θ³", "op": "mul", "left": "θ²", "right": "θ"},
            {"out": "−2", "op": "const", "value": -2},
            {"out": "root_check", "op": "add", "left": "θ³", "right": "−2"},
            {"out": "twice", "op": "add", "left": "θ", "right": "θ"},
        ], "zero": ["root_check"]}
        values = {"θ": (0, 1, 0), "θ²": (0, 0, 1), "θ³": (2, 0, 0), "−2": (-2, 0, 0),
                  "root_check": (0, 0, 0), "twice": (0, 2, 0)}
        system = compile_circuit(B, circuit)
        self.assertEqual(len(system["equations"]), 1 + len(values) + len(circuit["gates"]) + 1)
        self.assertEqual(len(system["left_variables"]), len(values) + 1)
        self.assertEqual(len(system["right_variables"]), len(values) + 1)
        self.assertEqual([row["rhs_basis"] for row in system["equations"] if row["rhs_basis"]],
                         [[[0, 0, 1]], [[0, 0, -2]]])
        for u0, v0 in [((1, 0, 0), (1, 0, 0)), ((-1, 1, 0), (1, 1, 1))]:
            (frame_left,), (frame_right,) = system["frame"]
            assignment = {frame_left: u0, frame_right: v0}
            for name, ((left,), (right,)) in system["wires"].items():
                assignment[left] = _multiply(B, u0, values[name])
                assignment[right] = _multiply(B, v0, values[name])
                self.assertEqual(_multiply(B, assignment[left], v0), values[name])
            self.assert_equations(B, system, assignment)
        _, (right_root,) = system["wires"]["θ"]
        assignment[right_root] = (0, 0, 0)
        with self.assertRaises(AssertionError):
            self.assert_equations(B, system, assignment)

    def test_validation_checks_each_hypothesis(self):
        self.assertEqual(len(validate_product([[[1, 0], [0, 0]], [[0, 1], [1, 1]]])), 2)
        for tensor, error in (([[[1, 0]]], "one basis"), ([[[2]]], "unit")):
            with self.assertRaisesRegex(ValueError, error):
                validate_product(tensor)
        e0, a, b, z = (1, 0, 0), (0, 1, 0), (0, 0, 1), (0, 0, 0)
        nonassociative = [[e0, a, b], [a, b, z], [b, z, a]]
        noncommutative = [[e0, a, b], [a, b, a], [b, z, a]]
        for table, error in ((nonassociative, "associative"), (noncommutative, "commutative")):
            with self.assertRaisesRegex(ValueError, error):
                validate_product(_tensor_from_table(table))

    def test_generic_facet_assembly_uses_the_compact_system(self):
        certificate = cubic_certificate(m=3)
        circuit = {"variables": [], "gates": [{"out": "s", "op": "const", "value": -1}], "zero": []}
        system = compile_circuit(certificate["tensor"], circuit)
        instance = compile_system(certificate, system)
        self.assertEqual(max(map(len, instance["X"])), 5)
        target = {face for facet in cubic_target(3) for k in range(1, len(facet) + 1)
                  for face in combinations(facet, k)}
        boundary_map = dict(instance["f"])
        self.assertTrue(all(tuple(sorted({boundary_map[v] for v in face})) in target for face in instance["A"]))


if __name__ == "__main__":
    unittest.main()
