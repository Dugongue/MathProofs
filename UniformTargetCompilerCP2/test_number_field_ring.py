import unittest

from bilinear import analyze_pairing
from dio_circuit import Builder
from number_field_ring import (compile_imaginary_quadratic_pairing, constrain_integer,
                               imaginary_quadratic_ideal, is_imaginary_quadratic_center,
                               restrict_integer_circuit)
from sphere_cw import evaluate_circuit


GAUSSIAN = [[[1, 0], [0, -1]], [[0, 1], [1, 0]]]


def multiply_unit(first, second):
    a, b = first
    c, d = second
    return (a * c + 3 * b * d, a * d + b * c)


def pell(exponent):
    result = (1, 0)
    for _ in range(exponent):
        result = multiply_unit(result, (2, 1))
    return result


def nonzero(value):
    modulus = abs(value)
    even_part = modulus & -modulus
    odd_part = modulus // even_part
    v = pow(3, -1, even_part)
    adjustment = ((pow(2, -1, odd_part) - v) * pow(even_part, -1, odd_part)) % odd_part
    v += adjustment * even_part
    return v, ((2 * v - 1) * (3 * v - 1)) // value


def realize(n, names):
    # For -1, 0 and 1 the residue ratio can equal n exactly.
    multiplier_exponent = 1 if n == 0 else 5
    base = 1 if n == 0 else 3
    denominator = pell(2 * base)[1] // 2
    multiplier = (pell(2 * base * multiplier_exponent)[1] // 2) // denominator
    values = {names["multiplier"]: multiplier, names["residue"]: n,
              names["scale"]: multiplier // (4 * n * n + 1), names["quotient"]: 0}
    for name, value in zip(names["nonzero"], nonzero(multiplier)):
        values[name] = value
    for kind, exponent in (("multiplier", multiplier_exponent), ("residue", n)):
        numerator_names, denominator_names, nonzero_names = names[f"{kind}_ratio"]
        unit = pell(base * abs(exponent))
        if exponent < 0:
            unit = unit[0], -unit[1]
        values.update(zip(numerator_names, unit))
        values.update(zip(denominator_names, pell(base)))
        values.update(zip(nonzero_names, nonzero(denominator)))
    return values


class NumberFieldRingTests(unittest.TestCase):
    def test_explicit_formula_witnesses(self):
        for n in (-1, 0, 1):
            builder = Builder()
            x = builder.integer()
            names = constrain_integer(builder, x)
            assignment = {x: n, **realize(n, names)}
            _, satisfied = evaluate_circuit(builder.circuit(), assignment)
            self.assertTrue(satisfied)
            _, satisfied = evaluate_circuit(builder.circuit(), {**assignment, x: 2})
            self.assertFalse(satisfied)

    def test_center_detection_and_bilinear_integration(self):
        self.assertTrue(is_imaginary_quadratic_center(analyze_pairing(GAUSSIAN)))
        real_quadratic = [[[1, 0], [0, 2]], [[0, 1], [1, 0]]]
        self.assertFalse(is_imaginary_quadratic_center(analyze_pairing(real_quadratic)))
        original = {"variables": ["x"], "gates": [], "zero": ["x"]}
        restricted = restrict_integer_circuit(original)
        self.assertGreater(len(restricted["variables"]), 1)
        diagram = compile_imaginary_quadratic_pairing(GAUSSIAN, original)
        self.assertEqual(len(diagram["wires"]),
                         len(restricted["variables"]) + len(restricted["gates"]))
        self.assertTrue(diagram["equations"])
        with self.assertRaises(ValueError):
            compile_imaginary_quadratic_pairing(real_quadratic, original)

    def test_imaginary_factor_of_a_larger_center(self):
        pairing = [[[1, 0, 0], [0, 0, 0], [0, 0, 0]],
                   [[0, 0, 0], [0, 1, 0], [0, 0, -1]],
                   [[0, 0, 0], [0, 0, 1], [0, 1, 0]]]
        facts = analyze_pairing(pairing)
        self.assertEqual(len(facts["center"]), 3)
        self.assertFalse(is_imaginary_quadratic_center(facts))
        kernel = imaginary_quadratic_ideal(facts)
        self.assertEqual(len(kernel), 1)
        diagram = compile_imaginary_quadratic_pairing(
            pairing, {"variables": [], "gates": [{"op": "const", "out": "z", "value": 0}],
                      "zero": ["z"]})
        self.assertEqual(len(diagram["ideal_witnesses"][0]), 1)


if __name__ == "__main__":
    unittest.main()