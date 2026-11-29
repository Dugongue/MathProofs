"""Find exact number-field residue quotients of a finite integral center."""

from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb, isqrt, lcm

from bilinear import _coordinate_solver, _evaluate, _integer_roots, _lattice_split
from recognize import SparseBasis


def _multiply(table, left, right):
    result = [0] * len(table)
    for i, a in enumerate(left):
        if not a:
            continue
        for j, b in enumerate(right):
            if b:
                for k, value in enumerate(table[i][j]):
                    result[k] += a * b * value
    return tuple(result)


def _standard(rank):
    return [tuple(int(i == j) for j in range(rank)) for i in range(rank)]


def _reduce_algebra(table, unit):
    rank = len(unit)
    traces = [sum(table[i][j][j] for j in range(rank)) for i in range(rank)]
    trace_form = [[sum(a * b for a, b in zip(coefficients, traces, strict=True))
                   for coefficients in row] for row in table]
    # Over Q the trace radical of the regular representation is the nilradical.
    lifts, nilradical = _lattice_split(rank, trace_form)
    if not lifts:
        raise ValueError("the unital center must be nonzero")
    resolve = _coordinate_solver(lifts + nilradical)

    def project(vector):
        return resolve(vector)[:len(lifts)]

    reduced = [[project(_multiply(table, a, b)) for b in lifts] for a in lifts]
    return reduced, project(unit), [project(v) for v in _standard(rank)], lifts, nilradical


def _power_frame(table, unit, theta):
    rank = len(unit)
    basis = SparseBasis()
    power = unit
    for i in range(rank):
        independent, _ = basis.add({j: v for j, v in enumerate(power) if v}, {i: 1})
        if not independent:
            return None
        power = _multiply(table, power, theta)
    _, coordinates = basis.reduce({j: v for j, v in enumerate(power) if v})
    coefficients = [Fraction(1), *(-coordinates.get(i, 0) for i in reversed(range(rank)))]
    if any(Fraction(v).denominator != 1 for v in coefficients):
        raise ArithmeticError("multiplication by an integral primitive element has nonintegral characteristic")
    return [int(v) for v in coefficients], basis


def _primitive(table, unit):
    rank = len(unit)
    # For each pair of complex characters the coincidence polynomial is
    # nonzero of degree at most rank - 1. Beyond their total root count
    # a candidate (1,t,...,t^(rank-1)) must separate all characters.
    for t in range((rank - 1) * comb(rank, 2) + 1):
        theta = tuple(t ** i for i in range(rank))
        data = _power_frame(table, unit, theta)
        if data is not None:
            return theta, *data
    raise ArithmeticError("no primitive element in the reduced center")


def _divide_monic(polynomial, divisor):
    remainder = list(polynomial)
    quotient = [0] * (len(polynomial) - len(divisor) + 1)
    for i in range(len(quotient)):
        lead = remainder[i]
        quotient[i] = lead
        for j, value in enumerate(divisor):
            remainder[i + j] -= lead * value
    return quotient, remainder[len(quotient):]


@lru_cache(maxsize=256)
def _signed_divisors(value):
    value = abs(value)
    positive = set()
    for candidate in range(1, isqrt(value) + 1):
        quotient, remainder = divmod(value, candidate)
        if not remainder:
            positive.update((candidate, quotient))
    return tuple(sorted(positive | {-v for v in positive}))


def _interpolation_basis(points):
    rows = []
    for x in points:
        coefficients = [1]
        denominator = 1
        for y in points:
            if y == x:
                continue
            coefficients = [a - y * b for a, b in zip([0, *coefficients], [*coefficients, 0])]
            denominator *= x - y
        rows.append(tuple(Fraction(v, denominator) for v in reversed(coefficients)))
    return rows


def _nontrivial_factor(polynomial):
    roots = _integer_roots(polynomial)
    if roots:
        return [1, -roots[0]]
    max_degree = (len(polynomial) - 1) // 2
    for degree in range(2, max_degree + 1):
        points = tuple(range(degree))
        row = _interpolation_basis(points)
        values = [_evaluate(polynomial, x) for x in points]
        possible = [tuple(d - x ** degree for d in _signed_divisors(v))
                    for x, v in zip(points, values, strict=True)]
        check_point = degree
        check_value = _evaluate(polynomial, check_point)
        for samples in product(*possible):
            tail = [sum(a * b for a, b in zip(samples, column, strict=True)) for column in zip(*row)]
            if any(value.denominator != 1 for value in tail):
                continue
            candidate = [1, *(int(v) for v in tail)]
            check = _evaluate(candidate, check_point)
            if check and check_value % check == 0 and not any(_divide_monic(polynomial, candidate)[1]):
                return candidate
    return None


def _factor(polynomial):
    """Complete monic factorization by exact integer interpolation."""
    pending = [polynomial]
    complete = []
    while pending:
        active = pending.pop()
        factor = _nontrivial_factor(active) if len(active) > 2 else None
        if factor is None:
            complete.append(active)
        else:
            quotient, remainder = _divide_monic(active, factor)
            if any(remainder):
                raise ArithmeticError("nonexact factor")
            pending.extend((factor, quotient))
    return sorted(complete, key=lambda f: (len(f), f))


def _mod_power_basis(powers, polynomial):
    coefficients = list(powers)
    degree = len(polynomial) - 1
    reversed_tail = tuple(reversed(polynomial[1:]))
    for exponent in range(len(coefficients) - 1, degree - 1, -1):
        lead = coefficients[exponent]
        for offset, coefficient in enumerate(reversed_tail):
            coefficients[exponent - degree + offset] -= lead * coefficient
    return coefficients[:degree] + [0] * max(0, degree - len(coefficients))


def residue_factors(facts):
    """Return all field projections in original integral center coordinates.

    `facts` is an analyze_pairing report with `table` and `unit`. Each returned
    monic `polynomial` is written in descending order. `basis_images` lists
    ascending power-basis numerators over one positive `denominator`.
    `kernel` is a Z-basis of the exact integral kernel of the projection.
    All data is JSON-serializable. Factorization uses only the standard library.
    """
    table, unit = facts["table"], facts["unit"]
    reduced, one, images, lifts, radical = _reduce_algebra(table, unit)
    theta, characteristic, frame = _primitive(reduced, one)
    power_columns = []
    for image in images:
        rest, coordinates = frame.reduce({j: v for j, v in enumerate(image) if v})
        if rest:
            raise ArithmeticError("the primitive element failed to span the reduced center")
        power_columns.append([Fraction(coordinates.get(i, 0)) for i in range(len(reduced))])
    primitive = [sum(a * b for a, b in zip(theta, column, strict=True)) for column in zip(*lifts)]
    result = []
    for polynomial in _factor(characteristic):
        projected = [_mod_power_basis(column, polynomial) for column in power_columns]
        denominator = lcm(*(Fraction(v).denominator for column in projected for v in column))
        numerators = [[int(v * denominator) for v in column] for column in projected]
        _, kernel = _lattice_split(len(unit), zip(*numerators))
        result.append({"polynomial": polynomial, "primitive": primitive,
                       "denominator": denominator, "basis_images": numerators,
                       "kernel": [list(v) for v in kernel], "nilradical": [list(v) for v in radical]})
    return result


def residue_factor(facts):
    """Return the first exact field projection, preferring lower degrees."""
    return residue_factors(facts)[0]
