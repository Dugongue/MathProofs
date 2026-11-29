import unittest

from generalized_arithmetic import FieldCircuitBuilder
from totally_real_formula import TotallyRealFormula


ZERO = (0, 0, 0, 0)
ONE = (1, 0, 0, 0)
ROOT = (0, 1, 0, 0)
I = (0, 0, 1, 0)
A = (17, 12, 0, 0)  # (1 + sqrt(2))^4


def add(left, right):
    return tuple(x + y for x, y in zip(left, right, strict=True))


def multiply(left, right):
    """Exact multiplication in Z[sqrt(2),i], used as the ambient order."""
    a, b, c, d = left
    e, f, g, h = right
    return (
        a * e + 2 * b * f - c * g - 2 * d * h,
        a * f + b * e - c * h - d * g,
        a * g + 2 * b * h + c * e + 2 * d * f,
        a * h + b * g + c * f + d * e,
    )


def circuit_values(builder, witnesses):
    circuit = builder.circuit()
    values = dict(zip(circuit["variables"], witnesses, strict=True))
    for gate in circuit["gates"]:
        operation = gate["op"]
        if operation == "const":
            value = tuple(gate["value"])
        else:
            op = add if operation == "add" else multiply
            value = op(values[gate["left"]], values[gate["right"]])
        values[gate["out"]] = value
    return values, all(values[wire] == ZERO for wire in circuit["zero"])


def passes(builder, memberships, witnesses, first_component=2):
    values, equations = circuit_values(builder, witnesses)
    return equations and all(
        (guard is not None and values[guard] == ZERO)
        or not any(values[wire][first_component:])
        for guard, wire in memberships
    )


def formula(degree=2):
    builder = FieldCircuitBuilder(ONE)
    memberships = []

    def require_integral(wire):
        memberships.append((builder._guard, wire))

    compiled = TotallyRealFormula(builder, degree, A, (ROOT, (0, -1, 0, 0)),
                                  require_integral)
    return builder, compiled, memberships


def fraction(numerator, denominator=ONE):
    # (2r-1)(3r-1)=denominator*w with known integer r in both test cases.
    if denominator == ROOT:
        return (numerator, denominator, ONE, ROOT)
    return (numerator, denominator, ZERO, ONE)


class TotallyRealFormulaTests(unittest.TestCase):
    def test_archimedean_sign_and_nonintegral_fraction_witnesses(self):
        builder, compiled, memberships = formula()
        compiled._nonnegative(builder.const(1), 0)
        witnesses = (*fraction(ZERO), *fraction(ONE, ROOT), *fraction(ONE, ROOT),
                     *fraction(ZERO), *fraction(ZERO))
        self.assertEqual(len(memberships), 10)
        self.assertTrue(passes(builder, memberships, witnesses))
        # Setting one denominator to zero is rejected even when the
        # resulting cleared equality could otherwise be trivially true.
        broken = (*witnesses[:5], ZERO, *witnesses[6:])
        self.assertFalse(passes(builder, memberships, broken))

        witnesses = (*fraction(ONE), *fraction(ZERO), *fraction(ZERO),
                     *fraction(ZERO), *fraction(ZERO))
        for embedding in (0, 1):
            builder, compiled, memberships = formula()
            compiled._nonnegative(builder.const(ROOT), embedding)
            self.assertEqual(passes(builder, memberships, witnesses), embedding == 0)

    def test_ambient_imaginary_witness_is_rejected_by_subfield_checks(self):
        builder, compiled, memberships = formula()
        compiled._nonnegative(builder.const(-1), 0)
        witnesses = (*fraction(ZERO), *fraction(I), *fraction(ZERO),
                     *fraction(ZERO), *fraction(ZERO))
        self.assertTrue(circuit_values(builder, witnesses)[1])
        self.assertFalse(passes(builder, memberships, witnesses))
        wires = builder.circuit()["variables"]
        self.assertEqual([wire for _, wire in memberships],
                         [wires[index] for index in range(20) if index % 4 < 2])

    def test_pell_and_exact_norm_divisor(self):
        builder, compiled, memberships = formula()
        a = builder.const(A)
        coefficient = builder.sub(builder.mul(a, a), builder.const(1))
        y = builder.integer()
        compiled._pell(coefficient, a, y)
        z = compiled._norm_divisor(builder.const(3), builder.const(5))
        expected = 2 ** 5 * 3 ** 2 * 4 ** 2 * 5 ** 2 * 6 ** 2
        builder.eq(z, builder.const(expected))
        compiled._divides(z, builder.const(2 * expected))
        witnesses = (ONE, (2, 0, 0, 0))
        self.assertTrue(passes(builder, memberships, witnesses))
        self.assertFalse(passes(builder, memberships, (ZERO, witnesses[1])))
        self.assertFalse(passes(builder, memberships, (ONE, ONE)))

    def test_zero_branch_and_selector_isolation(self):
        builder, compiled, memberships = formula()
        value = builder.integer()
        compiled.constrain(value)
        count = len(builder.circuit()["variables"])
        inactive = (ZERO,) * count
        self.assertTrue(passes(builder, memberships, inactive))
        self.assertFalse(passes(builder, memberships, (ONE, *inactive[1:])))
        self.assertFalse(passes(builder, memberships, (ZERO, (2, 0, 0, 0), *inactive[2:])))
        # Even a failed O_M membership is inactive in the zero branch.
        witnesses = (*inactive[:3], I, *inactive[4:])
        self.assertTrue(passes(builder, memberships, witnesses))

    def test_degree_one_delegates_to_the_supplied_integer_predicate(self):
        builder, compiled, memberships = formula(degree=1)
        value = builder.integer()
        compiled.constrain(value)
        self.assertEqual(memberships, [(None, value)])
        self.assertTrue(passes(builder, memberships, (ONE,), first_component=1))
        self.assertFalse(passes(builder, memberships, (ROOT,), first_component=1))


if __name__ == "__main__":
    unittest.main()
