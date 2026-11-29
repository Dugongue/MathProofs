"""Compile integer circuits to circuits over imaginary quadratic orders.

Denef established undecidability for quadratic rings
(https://doi.org/10.1090/S0002-9939-1975-0360513-3). This executable
definition uses Pell units and a quadratic size estimate, in the
spirit of Poonen's congruence argument (https://arxiv.org/abs/2510.19553).

Let R be any order in an imaginary quadratic field F. A solution
x²-3y²=1 in R gives the integral unit u=x+y√3 in the CM quartic F(√3).
Write v=u/conjugate(u)=a+b√3, with a,b in R because u is a unit.
Both v and a-b√3 have absolute value one: the latter is the same quotient
formed after changing the sign of √3. Hence |b| <= 1/√3. A nonzero
element of R has absolute value at least one, so b=0. The relative norm
of v is one, giving v²=1 and therefore u²=conjugate(u)². Its √3
coefficient is 2xy, so xy is a rational integer.

Let S consist of elements of R that are ratios of two such xy products,
with nonzero denominator. Then S is contained in Z. It contains an
element in every integer residue class modulo each positive integer q.
Indeed, choose m>0 such that (2+√3)^(2m) = X+Y√3 is congruent to 1
modulo q. The ratio coeff_√3((X+Y√3)^j)/Y is the ratio of xy products
from (2+√3)^(mj) and (2+√3)^m. The power recurrence makes it an integer
congruent to j modulo q. A positive j gives a nonzero ratio, including
when a zero residue is required.

For z in R, consider the conditions s,k in S, s nonzero, 4z²+1 dividing s,
and s dividing z-k. Every integer satisfies them by the residue property.
If z is nonreal, then 0 != z-conjugate(z) is divisible by s. Every
nonzero algebraic integer in F has absolute value at least one, so
|s| <= |z-conjugate(z)| <= 2|z|. But divisibility by 4z²+1 forces
|s| >= |4z²+1| >= 4|z|²-1 > 2|z|. Hence the conditions define precisely Z.
All circuit constants are integers.
"""

from fractions import Fraction
from itertools import product
from math import isqrt, lcm

from bilinear import (_characteristic, _integer_roots, _lattice_split, analyze_pairing,
                      compile_over_quotient)
from dio_circuit import Builder
from sphere_cw import _parse


def _nonzero(builder, value):
    """Emit the integral-order condition value != 0 and return its witnesses."""
    v, w = builder.integer(), builder.integer()
    one = builder.const(1)
    u = builder.sub(builder.mul(builder.const(2), v), one)
    t = builder.sub(builder.mul(builder.const(3), v), one)
    # For nonzero value its norm lies in its principal ideal. Solve the
    # congruence modulo the norm by CRT on the 2-primary and odd parts.
    # At value zero neither 1/2 nor 1/3 is an algebraic integer.
    builder.eq(builder.mul(u, t), builder.mul(value, w))
    return v, w


def _pell_coordinate(builder):
    x, y = builder.integer(), builder.integer()
    builder.eq(builder.sub(builder.mul(x, x), builder.mul(builder.const(3), builder.mul(y, y))),
               builder.const(1))
    return builder.mul(x, y), (x, y)


def _pell_ratio(builder, value):
    numerator, numerator_unit = _pell_coordinate(builder)
    denominator, denominator_unit = _pell_coordinate(builder)
    nonzero = _nonzero(builder, denominator)
    builder.eq(builder.mul(value, denominator), numerator)
    return numerator_unit, denominator_unit, nonzero


def constrain_integer(builder, value):
    """Impose the formula in an imaginary quadratic order and return witness names."""
    multiplier, residue = builder.integer(), builder.integer()
    multiplier_ratio = _pell_ratio(builder, multiplier)
    residue_ratio = _pell_ratio(builder, residue)
    nonzero = _nonzero(builder, multiplier)
    scale, quotient = builder.integer(), builder.integer()
    h = builder.add(builder.mul(builder.const(4), builder.mul(value, value)),
                    builder.const(1))
    builder.eq(multiplier, builder.mul(h, scale))
    builder.eq(value, builder.add(residue, builder.mul(multiplier, quotient)))
    return {"multiplier": multiplier, "residue": residue,
            "multiplier_ratio": multiplier_ratio, "residue_ratio": residue_ratio,
            "nonzero": nonzero, "scale": scale, "quotient": quotient}


def restrict_integer_circuit(circuit):
    """Emit an equisatisfiable circuit over any specified imaginary quadratic order."""
    variables, gates, zero = _parse(circuit)
    builder = Builder()
    wires = {}
    for name in variables:
        wires[name] = builder.integer()
        constrain_integer(builder, wires[name])
    for gate in gates:
        operation = gate["op"]
        if operation == "const":
            value = builder.const(gate["value"])
        else:
            left, right = (wires[gate[key]] for key in ("left", "right"))
            value = builder.add(left, right) if operation == "add" else builder.mul(left, right)
        wires[gate["out"]] = value
    for name in zero:
        builder.eq(wires[name], builder.const(0))
    return builder.circuit()


def is_imaginary_quadratic_center(facts):
    """Check that the full integral adjoint center is an imaginary quadratic order."""
    if len(facts["center"]) != 2:
        return False
    index = 0 if facts["unit"][1] else 1
    (a, c), (b, d) = facts["table"][index]
    return (a + d) ** 2 - 4 * (a * d - b * c) < 0


def _quadratic_factors(polynomial):
    """Enumerate the irreducible imaginary quadratic factors of a monic polynomial."""
    while len(polynomial) > 1 and polynomial[-1] == 0:
        polynomial = polynomial[:-1]
    if len(polynomial) < 3:
        return []
    if len(polynomial) == 3:
        _, linear, constant = polynomial
        return [(-linear, constant)] if linear * linear < 4 * constant else []
    constant = abs(polynomial[-1])
    divisors = set()
    for candidate in range(1, isqrt(constant) + 1):
        if constant % candidate == 0:
            divisors.update((candidate, constant // candidate))
    result = []
    for norm in sorted(divisors):
        limit = isqrt(4 * norm - 1)
        for trace in range(-limit, limit + 1):
            a = b = 0
            for coefficient in polynomial:
                a, b = coefficient - norm * b, a + trace * b
            if a == b == 0:
                result.append((trace, norm))
    return result


def _square_root_rational(value):
    numerator, denominator = isqrt(value.numerator), isqrt(value.denominator)
    if (numerator ** 2, denominator ** 2) == (value.numerator, value.denominator):
        return Fraction(numerator, denominator)
    return None


def _field_product(first, second, trace, norm):
    a, b = first
    c, d = second
    return a * c - norm * b * d, a * d + b * c + trace * b * d


def _linear_image(element, coordinates):
    return tuple(sum(coefficient * value for coefficient, value in zip(element, row))
                 for row in coordinates)


def imaginary_quadratic_ideal(facts):
    """Return center-basis generators of a residue kernel giving an imaginary order.

    None means there is no imaginary quadratic residue factor. The search
    enumerates candidate eigenvalues of the given integral multiplication
    table in a common imaginary quadratic field and checks ring equations.
    """
    if is_imaginary_quadratic_center(facts):
        return []
    table, unit = facts["table"], facts["unit"]
    size = len(unit)
    polynomials = [_characteristic(tuple(value for column in zip(*row) for value in column),
                                    size) for row in table]
    quadratic = [_quadratic_factors(p) for p in polynomials]
    integers = [_integer_roots(p) for p in polynomials]
    for trace, norm in sorted({pair for entries in quadratic for pair in entries}):
        discriminant = trace * trace - 4 * norm
        choices = []
        for rational, factors in zip(integers, quadratic):
            eigenvalues = {(value, 0) for value in rational}
            for other_trace, other_norm in factors:
                quotient = Fraction(other_trace * other_trace - 4 * other_norm, discriminant)
                root = _square_root_rational(quotient)
                if root is not None:
                    for sign in (-root, root):
                        eigenvalues.add((Fraction(other_trace, 2) - sign * Fraction(trace, 2), sign))
            choices.append(sorted(eigenvalues))
        for candidate in product(*choices):
            if not any(b for _, b in candidate):
                continue
            coordinates = tuple(zip(*candidate))
            if _linear_image(unit, coordinates) != (1, 0):
                continue
            if all(_linear_image(table[i][j], coordinates) ==
                   _field_product(a, b, trace, norm)
                   for i, a in enumerate(candidate) for j, b in enumerate(candidate)):
                rows = []
                for row in coordinates:
                    denominator = lcm(*(Fraction(value).denominator for value in row))
                    rows.append(tuple(int(value * denominator) for value in row))
                return _lattice_split(size, rows)[1]
    return None


def compile_imaginary_quadratic_pairing(B, circuit):
    """Return raw pairing equations when the center has an imaginary quadratic factor."""
    ideal = imaginary_quadratic_ideal(analyze_pairing(B))
    if ideal is None:
        raise ValueError("the adjoint center has no imaginary quadratic residue factor")
    return compile_over_quotient(B, restrict_integer_circuit(circuit), ideal)