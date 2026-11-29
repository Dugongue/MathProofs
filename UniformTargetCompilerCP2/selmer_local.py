"""Exact local checks for the two quadrics of a split elliptic 2-covering.

The finite-ring input gives a local ring (typically O_K/p^n), its complete
list of hashable elements and units, its identity, and addition and
multiplication callables. A primitive vector has at least one unit
coordinate. Scaling by the inverse of its first unit preserves both
homogeneous equations and gives a unique normalized representative.
"""

from collections import defaultdict


def primitive_projective_solutions(one, add, mul, elements, units, b1, b2, b3, d21, d31):
    """Yield normalized (z0,z1,z2,z3) over the given finite local quotient.

    The two equations are b1*z1² = b2*z2² + d21*z0² and
    b1*z1² = b3*z3² + d31*z0². The first unit coordinate of every
    result equals one, and all earlier coordinates are nonunits.
    """
    elements = tuple(dict.fromkeys(elements))
    universe = set(elements)
    units = set(units)
    if one not in units or not units <= universe:
        raise ValueError("the identity must belong to the supplied units and ring")
    if any(value not in universe for value in (b1, b2, b3, d21, d31)):
        raise ValueError("all coefficients must belong to the finite ring")

    nonunits = tuple(value for value in elements if value not in units)
    squares = {value: mul(value, value) for value in elements}
    first = {value: mul(b1, square) for value, square in squares.items()}
    second = {value: mul(b2, square) for value, square in squares.items()}
    third = {value: mul(b3, square) for value, square in squares.items()}

    for pivot in range(4):
        before = (nonunits,) * pivot
        after = (elements,) * (3 - pivot)
        domain0, domain1, domain2, domain3 = (*before, (one,), *after)
        for z0 in domain0:
            shift2 = mul(d21, squares[z0])
            shift3 = mul(d31, squares[z0])
            images2 = defaultdict(list)
            images3 = defaultdict(list)
            for z2 in domain2:
                images2[add(second[z2], shift2)].append(z2)
            for z3 in domain3:
                images3[add(third[z3], shift3)].append(z3)
            for z1 in domain1:
                required = first[z1]
                for z2 in images2.get(required, ()):
                    for z3 in images3.get(required, ()):
                        yield z0, z1, z2, z3


def finite_cover_soluble(one, add, mul, elements, units, b1, b2, b3, d21, d31):
    """Decide whether a primitive solution exists in the supplied quotient."""
    solutions = primitive_projective_solutions(one, add, mul, elements, units,
                                               b1, b2, b3, d21, d31)
    return next(solutions, None) is not None


def archimedean_soluble(roots, signs):
    """Check a real embedding with three exactly ordered roots and coefficient signs.

    Input signs are -1 or 1 and come from the nonzero square-class
    representatives b_i. Affine solubility is equivalent to the existence
    of x with sign(b_i)*(x-root_i) >= 0 for every i. An infinity point
    requires all three signs to agree, which already admits an affine point.
    """
    roots, signs = tuple(roots), tuple(signs)
    if len(roots) != 3 or len(signs) != 3 or any(type(sign) is not int or sign not in (-1, 1)
                                                for sign in signs):
        raise ValueError("supply three real roots and three signs in {-1, 1}")
    lower = max((root for root, sign in zip(roots, signs) if sign == 1), default=None)
    upper = min((root for root, sign in zip(roots, signs) if sign == -1), default=None)
    return lower is None or upper is None or lower <= upper