"""Compile integer arithmetic for a residue order using certified rank stability."""

from fractions import Fraction
from itertools import product
from math import gcd, lcm

from bilinear import _lattice_split
from dio_circuit import Builder
from order_circuit import compile_order_circuit
from pari_backend import Field, Pari, _gp_vector, _naturals
from rank_stable import (
    RationalArithmetic, _good_reductions,
    rank_one_exact_local_stages, rank_stable_twist_stages,
    verify_rank_one_extension, verify_stable_twist,
)
from rank_stable_formula import RankStableFormula


class FieldCircuitBuilder(Builder):
    """The same circuit language with integral-basis vector constants."""

    def __init__(self, unit):
        super().__init__()
        self.unit = tuple(unit)

    def const(self, value):
        if type(value) is int:
            key = tuple(value * entry for entry in self.unit)
        else:
            key = tuple(value)
            if len(key) != len(self.unit) or any(type(x) is not int for x in key):
                raise ValueError("Expected an integral power-ring constant in basis coordinates")
        if key not in self._constants:
            self._constants[key] = self._gate("const", value=list(key))
        return self._constants[key]


def _vector_polynomial(pari, expression):
    return tuple(map(int, pari.get(f"Vec({expression})")))


def _embedding(source, target, generator_image=None):
    """Use an exact image of the chosen primitive element."""
    if generator_image is None:
        expression = f"nfisincl({source.pol},{target.pol},1)"
        generator_image = target.coerce(target.pari.get(target.vector_expression(expression)))
    if target.evaluate(source.polynomial, generator_image):
        raise ArithmeticError("Invalid subfield embedding")
    return lambda value: target.evaluate(tuple(reversed(source.coerce(value).coefficients)), generator_image)


def _compose_over_real_fields(base):
    """Normal closure together with the auxiliary multi-quadratic field."""
    engine = base.pari
    polynomial = engine.bind(f"nfsplitting({base.pol})")
    for root in (-1, 5, 7, 11, 13, 17, 19):
        # Every component is a common overfield; adjoining a square root
        # to an already normal field preserves normality.
        polynomial = engine.bind(f"polredbest(polcompositum({polynomial},y^2-({root}))[1])")
    return Field(engine, _vector_polynomial(engine, polynomial))


def _conjugations(field):
    engine = field.pari
    group = engine.bind(f"nfgaloisconj({field.nf})")
    elements = engine.get(f"vector(#{group},i,{field.vector_expression(f'{group}[i]')})")
    if len(elements) != field.degree:
        raise ArithmeticError("The normal compositum does not have the full automorphism group")
    for connection in elements:
        image = field.coerce(connection)
        if image == field.generator:
            continue
        if field.evaluate(tuple(reversed(connection)), image) == field.generator:
            yield image


def _fixed_field(field, automorphisms):
    transformed = []
    for image in automorphisms:
        columns = [(image ** i - vector).coefficients for i, vector in enumerate(field.power_basis)]
        for row in zip(*columns, strict=True):
            bound = lcm(*(x.denominator for x in row))
            transformed.append([int(x * bound) for x in row])
    _, basis = _lattice_split(field.degree, transformed)
    degree = len(basis)
    vectors = [field.coerce(row) for row in basis]
    # Every vector is integral since it is an integer polynomial in the
    # integral generator. A primitive element exists in this lattice.
    for height in _naturals():
        for coord in product(range(-height, height + 1), repeat=degree):
            if max(map(abs, coord)) != height:
                continue
            theta = sum((v * n for v, n in zip(vectors, coord, strict=True)), field.coerce(0))
            poly = _vector_polynomial(field.pari, f"minpoly({field.gp(theta)})")
            if len(poly) == degree + 1:
                intrinsic = Field(field.pari, poly)
                return intrinsic, _embedding(intrinsic, field, theta)


def _real_fixed_fields(field):
    """The involutions with a real fixed-field embedding are the conjugations."""
    found = []
    for automorphism in _conjugations(field):
        base, embed = _fixed_field(field, [automorphism])
        if field.pari.get(f"{base.nf}.sign[1]"):
            found.append((automorphism, base, embed))
    if not found:
        raise ArithmeticError("No complex conjugation found in the normal totally imaginary field")
    return found


def _select_real_parameters(field):
    degree = field.degree
    a = None
    separators = [None] * degree
    embeddings = list(field.real_embeddings())
    if len(embeddings) != degree:
        raise ValueError("Denef requires a totally real field")
    for candidate in field.integral_elements():
        if not candidate:
            continue
        values = [place(candidate) for place in embeddings]
        for i in range(degree):
            if separators[i] is None and values[i] > 0 and all(
                value < 0 for j, value in enumerate(values) if j != i
            ):
                separators[i] = candidate
        if a is None and values[0] > 2 ** (2 * degree) and all(
            -Fraction(1, 8) < value < Fraction(1, 8) for value in values[1:]
        ):
            a = candidate
        if a is not None and all(entry is not None for entry in separators):
            return a, separators


def _order_presentation(base, overfield, embed, factor):
    """Present the larger maximal order as a module over the image order."""
    denominator = factor["denominator"]
    original = factor["basis_images"]
    column_matrix = "Mat([" + ",".join(_gp_vector(col) + "~" for col in original) + "])"
    hnf = base.pari.bind(f"mathnf({column_matrix})")
    coords = base.pari.get(f"vector({base.degree},i,Vec({hnf}[,i]))")
    order_basis = [base.coerce([Fraction(n, denominator) for n in row]) for row in coords]
    if base is overfield:
        integral = [base.integral_coordinates(a) for a in order_basis]
        matrix = "Mat([" + ",".join(_gp_vector(col) + "~" for col in integral) + "])"
        if abs(base.pari.get(f"matdet({matrix})")) == 1:
            return {"same_order": True, "field_polynomial": list(reversed(base.polynomial)),
                    "basis": [
                        [[int(x.numerator), int(x.denominator)] for x in v.coefficients]
                        for v in base.integral_basis
                    ], "unit": list(base.integral_coordinates(1))}

    basis = overfield.integral_basis
    multiplication = [[list(overfield.integral_coordinates(a * b)) for b in basis] for a in basis]
    column_data = [overfield.integral_coordinates(embed(a) * w)
                   for w in basis for a in order_basis]
    _, relations = _lattice_split(len(column_data), zip(*column_data, strict=True))

    def expression(value):
        d = lcm(*(v.denominator for v in value.coefficients))
        return [list(int(d * v) for v in value.coefficients), d]

    kernel = []
    for relation in relations:
        values = [sum((n * c for n, c in zip(
            relation[i:i + base.degree], order_basis, strict=True)), base.coerce(0))
                  for i in range(0, len(relation), base.degree)]
        kernel.append([expression(v) for v in values])
    return {"multiplication": multiplication, "field_polynomial": list(reversed(base.polynomial)),
            "order_basis": [expression(v) for v in order_basis], "kernel": kernel}


def _curve_parameters(overfield, roots, count_field, count_roots):
    # The annihilator comes from reduction at different residue
    # characteristics in a field containing all needed conjugates.
    count_a, count_b = _good_reductions(count_field, count_roots)
    def primary(order, prime):
        component = 1
        while order % prime == 0:
            component *= prime
            order //= prime
        return component

    exponent = lcm(gcd(count_a[-1], count_b[-1]),
                   primary(count_b[-1], count_a[1]), primary(count_a[-1], count_b[1]))
    e1, e2, e3 = roots
    a2 = -(e1 + e2 + e3)
    a4 = e1 * e2 + e1 * e3 + e2 * e3
    a6 = -e1 * e2 * e3
    return ([list(overfield.integral_coordinates(a)) for a in (a2, a4, a6)], exponent)


def _checked_next(generator, verify):
    for result in generator:
        if result is not None:
            if not verify(result):
                raise ArithmeticError("Rank certificate failed independent replay")
            return result
    raise ArithmeticError("Curve search ended without a certificate")


def _direct_trial(field, budget):
    """Cheap search for rank one over Q and the given field."""
    if field.degree > 4 or budget < 1:
        return None
    rational = RationalArithmetic()
    embed = field.coerce
    # Congruent-number curves have full rational 2-torsion; the exact
    # local upper and point lower bounds are replayed on any success.
    seeds = [(5, (-4, 6)), (6, (12, 36)), (7, (25, 120)),
             (14, (18, 48)), (15, (25, 100))]
    for n, point in seeds[:budget]:
        job = rank_one_exact_local_stages(rational, field, embed, (0, -n, n), point)
        for value in job:
            if value is not None:
                if not verify_rank_one_extension(rational, field, embed, value):
                    raise ArithmeticError("Direct rank-one certificate failed independent replay")
                return n, value
    return None


def _compile_input(circuit, builder, constrain_integer):
    wires = {}
    for name in circuit["variables"]:
        wires[name] = builder.integer()
        constrain_integer(wires[name])
    for gate in circuit["gates"]:
        operation = gate["op"]
        if operation == "const":
            value = builder.const(gate["value"])
        else:
            left, right = (wires[gate[k]] for k in ("left", "right"))
            if operation == "add":
                value = builder.add(left, right)
            elif operation == "mul":
                value = builder.mul(left, right)
            else:
                raise ValueError("Expected const, add, or mul")
        wires[gate["out"]] = value
    for name in circuit["zero"]:
        builder.eq(wires[name], builder.const(0))
    return builder.circuit()


def _compile_same_order(circuit, presentation):
    # Arithmetic stays in the same maximal order. Only its nonrational
    # constants need interpretation through the primitive element.
    builder = Builder()
    zero = builder.const(0)
    basis = [[Fraction(a, b) for a, b in row] for row in presentation["basis"]]
    unit = presentation["unit"]

    def evaluate_polynomial(coefficients, variable):
        value = zero
        for coefficient in reversed(coefficients):
            value = builder.add(builder.mul(value, variable), builder.const(coefficient))
        return value

    theta = builder.integer()
    builder.eq(evaluate_polynomial(presentation["field_polynomial"], theta), zero)

    def represent(coefficients):
        d = lcm(*(v.denominator for v in coefficients))
        denominator = builder.const(d)
        result = builder.integer()
        numerator = evaluate_polynomial([int(d * v) for v in coefficients], theta)
        builder.eq(builder.mul(denominator, result), numerator)
        return result

    # These equations also require any candidate root to send a whole basis
    # of the given order to that order, so its field automorphism preserves it.
    pins = [represent(values) for values in basis]

    def constant(coords):
        n = next((c // u for c, u in zip(coords, unit, strict=True) if u and c % u == 0), None)
        if n is not None and all(c == n * u for c, u in zip(coords, unit, strict=True)):
            return builder.const(n)
        value = zero
        for coefficient, pin in zip(coords, pins, strict=True):
            if coefficient:
                term = pin if coefficient == 1 else builder.mul(builder.const(coefficient), pin)
                value = builder.add(value, term)
        return value

    wires = {name: builder.integer() for name in circuit["variables"]}
    for gate in circuit["gates"]:
        op = gate["op"]
        if op == "const":
            value = constant(gate["value"])
        else:
            left, right = (wires[gate[key]] for key in ("left", "right"))
            value = builder.add(left, right) if op == "add" else builder.mul(left, right)
        wires[gate["out"]] = value
    for name in circuit["zero"]:
        builder.eq(wires[name], zero)
    return builder.circuit()


class PreparedIntegers:
    """Exact data needed to specialize the integer interpretation."""

    def __init__(self, unit, norm_degree, curves, presentation, real=None, receipt=None):
        self.unit = unit
        self.norm_degree = norm_degree
        self.curves = curves
        self.presentation = presentation
        self.real = real
        self.receipt = receipt or {}

    def to_data(self):
        return {"unit": self.unit, "norm_degree": self.norm_degree, "curves": self.curves,
                "presentation": self.presentation, "real": self.real, "receipt": self.receipt}

    @classmethod
    def from_data(cls, data):
        return cls(**data)

    def lower(self, circuit):
        if not circuit["variables"]:
            # With no unbound wires every gate is an integer constant.
            return circuit
        if self.receipt.get("method") == "direct verified rank one over Q":
            e1, e2, e3 = self.receipt["curve_roots"]
            coefficients = (-(e1+e2+e3), e1*e2+e1*e3+e2*e3, -e1*e2*e3)
            builder = Builder()
            predicate = RankStableFormula(builder, self.norm_degree, coefficients,
                                          self.receipt["torsion_exponent"], [1], compact_norm=True)
            return _compile_input(circuit, builder, predicate.constrain_rational)
        builder = FieldCircuitBuilder(self.unit)
        classifiers = [
            RankStableFormula(builder, self.norm_degree, coefficients, exponent, basis, compact_norm=True)
            for coefficients, exponent, basis in self.curves
        ]

        def constrain_integral(wire):
            for constraint in classifiers:
                constraint.constrain(wire)

        if self.real is None:
            predicate = constrain_integral
        else:
            from totally_real_formula import TotallyRealFormula
            degree, a, separators = self.real
            predicate = TotallyRealFormula(builder, degree, a, separators, constrain_integral).constrain
        lifted = _compile_input(circuit, builder, predicate)
        if self.presentation.get("same_order"):
            return _compile_same_order(lifted, self.presentation)
        return compile_order_circuit(lifted, self.presentation)


def prepare_integers(pari, factor, direct_budget=2):
    """Select and verify a complete integer interpretation for one residue order."""
    base = Field(pari, factor["polynomial"])
    identity = base.coerce
    direct = _direct_trial(base, direct_budget) if base.degree > 1 else None
    if direct:
        n, rank = direct
        normal = Field(pari, _vector_polynomial(pari, f"nfsplitting({base.pol})"))
        normal_embed = _embedding(base, normal)
        roots = tuple(map(base.coerce, rank["positive"]["roots"]))
        parameters, exponent = _curve_parameters(base, roots, normal, tuple(map(normal_embed, roots)))
        unit = list(base.integral_coordinates(1))
        return PreparedIntegers(
            unit, normal.degree, [(parameters, exponent, [unit])],
            _order_presentation(base, base, identity, factor),
            receipt={"method": "direct verified rank one over Q", "polynomial": list(base.polynomial),
                     "curve_roots": [int(x) for x in rank["positive"]["roots"]],
                     "base_point": [str(x) for x in rank["positive"]["point"]],
                     "rational_reduction_counts": [list(row) for row in rank["positive"]["good_reductions"]],
                     "selmer_upper_dimension": rank["extension_upper"]["dimension"],
                     "selmer_survivors": rank["extension_upper"]["survivors"],
                     "norm_degree": normal.degree, "torsion_exponent": exponent}
        )

    real_count = pari.get(f"{base.nf}.sign[1]")
    if real_count == base.degree and base.degree > 1:
        a, separators = _select_real_parameters(base)
        unit = list(base.integral_coordinates(1))
        return PreparedIntegers(
            unit, base.degree, [], _order_presentation(base, base, identity, factor),
            real=(base.degree, list(base.integral_coordinates(a)),
                  [list(base.integral_coordinates(z)) for z in separators]),
            receipt={"method": "totally real Denef", "polynomial": list(base.polynomial)}
        )

    normal = _compose_over_real_fields(base)
    include = _embedding(base, normal)
    fixed_fields = _real_fixed_fields(normal)
    curves = []
    for _, intermediate, embed in fixed_fields:
        witness = _checked_next(rank_stable_twist_stages(intermediate),
                                lambda candidate: verify_stable_twist(intermediate, candidate))
        roots = tuple(map(embed, witness["positive"]["roots"]))
        coefficients, exponent = _curve_parameters(normal, roots, normal, roots)
        integral_basis = [list(normal.integral_coordinates(embed(w))) for w in intermediate.integral_basis]
        curves.append((coefficients, exponent, integral_basis))
    totally_real, embed_real = _fixed_field(normal, [entry[0] for entry in fixed_fields])
    real_data = None
    if totally_real.degree > 1:
        a, separators = _select_real_parameters(totally_real)
        real_data = (totally_real.degree, list(normal.integral_coordinates(embed_real(a))),
                     [list(normal.integral_coordinates(embed_real(x))) for x in separators])
    return PreparedIntegers(
        list(normal.integral_coordinates(1)), normal.degree, curves,
        _order_presentation(base, normal, include, factor), real=real_data,
        receipt={"method": "certified quadratic twists and descent", "polynomial": list(base.polynomial),
                 "normal_degree": normal.degree, "fixed_fields": len(fixed_fields),
                 "totally_real_degree": totally_real.degree}
    )
