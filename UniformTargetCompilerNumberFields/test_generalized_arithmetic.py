import json
import os
import unittest

from bilinear import analyze_pairing
from cubic_target import cubic_certificate
from dio_circuit import Builder
from field_product import compile_circuit
from generalized_arithmetic import PreparedIntegers, _real_fixed_fields, prepare_integers
from order_quotient import residue_factor
from pari_backend import Field, Pari
from sphere_cw import evaluate_circuit


def cubic_equation(constant):
    builder = Builder()
    z = builder.integer()
    builder.eq(builder.mul(z, builder.mul(z, z)), builder.const(constant))
    return builder.circuit()


@unittest.skipUnless(os.environ.get("MATHPROOF_PARI"), "set MATHPROOF_PARI for native integration")
class GeneralNumberFieldTests(unittest.TestCase):
    def test_cubic_rank_certificate_and_arithmetic_to_pairing(self):
        tensor = cubic_certificate()["tensor"]
        factor = residue_factor(analyze_pairing(tensor))
        self.assertEqual(factor["polynomial"], [1, 0, 0, 4])
        self.assertEqual(factor["kernel"], [])
        with Pari() as pari:
            prepared = prepare_integers(pari, factor)
        self.assertEqual(prepared.receipt["curve_roots"], [0, -5, 5])
        self.assertEqual(prepared.receipt["base_point"], ["-4", "6"])
        self.assertEqual(prepared.receipt["selmer_survivors"], 8)
        self.assertEqual(prepared.receipt["norm_degree"], 6)
        self.assertEqual(prepared.receipt["torsion_exponent"], 4)

        encoded = json.loads(json.dumps(prepared.to_data()))
        prepared = PreparedIntegers.from_data(encoded)
        lowered = prepared.lower(cubic_equation(8))
        assignment = dict.fromkeys(lowered["variables"], 0)
        assignment[lowered["variables"][0]] = 2  # h(2)=0, so the congruence branch is inactive.
        wires, satisfied = evaluate_circuit(lowered, assignment)
        self.assertTrue(satisfied)
        system = compile_circuit(tensor, lowered)
        u, v = system["frame"]
        values = {u[0]: 1, v[0]: 1}
        for name, (left, right) in system["wires"].items():
            values[left[0]] = values[right[0]] = wires[name]
        for equation in system["equations"]:
            self.assertEqual(sum(values[x] * values[y] * a for x, y, a in equation["terms"]),
                             equation["rhs"][0])

        # The same rational witness is rejected for z^3=2, although the
        # cubic field itself contains that root. The written integer predicate
        # proof rules out all remaining assignments.
        no = prepared.lower(cubic_equation(2))
        self.assertFalse(evaluate_circuit(no, assignment)[1])

    def test_totally_real_branch_and_nontrivial_fixed_field(self):
        factor = {"polynomial": [1, 0, -2], "basis_images": [[1, 0], [0, 1]],
                  "denominator": 1}
        with Pari() as pari:
            prepared = prepare_integers(pari, factor, direct_budget=0)
            extension = Field(pari, (1, 0, -2, 0, 9))
            fixed = _real_fixed_fields(extension)
            self.assertEqual(len(fixed), 1)
            self.assertEqual(fixed[0][1].degree, 2)
        self.assertEqual(prepared.receipt["method"], "totally real Denef")
        lowered = prepared.lower(cubic_equation(8))
        self.assertGreater(len(lowered["variables"]), 1)
        self.assertGreater(len(lowered["zero"]), 1)


if __name__ == "__main__":
    unittest.main()