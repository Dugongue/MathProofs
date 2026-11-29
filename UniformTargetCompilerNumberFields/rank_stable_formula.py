"""Arithmetic constraints for the rank-stable elliptic-curve descent.

The inputs describe a Galois number field L and an integral basis of O_K in
O_L coordinates. The caller verifies the rank-stability certificate and a
torsion annihilator T. In particular [T]E(L) must be infinite and contained
in E(K). This module emits the formula after that verification.

See Poonen, Rank stability makes rings of integers diophantine, §§2–4
(https://arxiv.org/abs/2510.19553).
"""

from dataclasses import dataclass


@dataclass(frozen=True)
class _Fraction:
    numerator: object
    denominator: object


@dataclass(frozen=True)
class _Point:
    infinity: object
    x: _Fraction
    y: _Fraction


def nonzero(builder, value):
    """Assert nonvanishing in a ring of algebraic integers."""
    v, w = builder.integer(), builder.integer()
    one = builder.const(1)
    two_v = builder.sub(builder.mul(builder.const(2), v), one)
    three_v = builder.sub(builder.mul(builder.const(3), v), one)
    builder.eq(builder.mul(two_v, three_v), builder.mul(value, w))


def norm_bound(degree):
    """Return a sufficient degree for Poonen's norm comparison."""
    if type(degree) is not int or degree < 1:
        raise ValueError("expected a positive Galois field degree")
    n = 23 * degree + 1
    while 10 ** (n - 20 * degree) <= (4 * n) ** degree:
        n += 1
    return n


def compact_norm_parameters(degree):
    """Return (number of integer roots, scalar) for the shorter norm polynomial."""
    if type(degree) is not int or degree < 1:
        raise ValueError("expected a positive Galois field degree")
    n = 2 * degree
    return n, max(4 * n + 1, 2 ** (degree + 1) + 1)


class RankStableFormula:
    def __init__(self, builder, degree, coefficients, torsion_exponent, basis,
                 coefficient_denominator=1, *, compact_norm=False):
        """Prepare the equation for O_K inside O_L.

        coefficients are (a2, a4, a6) of y² = x³ + a2 x² + a4 x + a6.
        Each entry is an integer or an integral O_L-basis vector, divided
        by the optional common positive rational-integer denominator.
        basis contains the embedded integral basis elements of O_K.
        Opt in to the shorter norm polynomial proved in CompactNorm.md.
        """
        if len(coefficients) != 3 or not basis:
            raise ValueError("expected three Weierstrass coefficients and an integral basis")
        if type(torsion_exponent) is not int or torsion_exponent < 1:
            raise ValueError("expected a positive torsion annihilator")
        if type(coefficient_denominator) is not int or coefficient_denominator < 1:
            raise ValueError("expected a positive coefficient denominator")
        self.c = builder
        self.n, self.norm_scale = (compact_norm_parameters(degree) if compact_norm
                                   else (norm_bound(degree), 1))
        self.torsion_exponent = torsion_exponent
        self.zero = builder.const(0)
        self.one = builder.const(1)
        denominator = builder.const(coefficient_denominator)
        self.a2, self.a4, self.a6 = (_Fraction(builder.const(v), denominator)
                                    for v in coefficients)
        self.basis = tuple(builder.const(v) for v in basis)

    def _bit(self):
        c = self.c
        bit = c.integer()
        c.eq(c.mul(bit, bit), bit)
        return bit

    def _field_integer(self, wire):
        return _Fraction(wire, self.one)

    def _fraction(self):
        c = self.c
        numerator, denominator = c.integer(), c.integer()
        nonzero(c, denominator)
        return _Fraction(numerator, denominator)

    def _plus(self, a, b):
        c = self.c
        return _Fraction(c.add(c.mul(a.numerator, b.denominator),
                               c.mul(b.numerator, a.denominator)),
                         c.mul(a.denominator, b.denominator))

    def _minus(self, a, b):
        c = self.c
        return _Fraction(c.sub(c.mul(a.numerator, b.denominator),
                               c.mul(b.numerator, a.denominator)),
                         c.mul(a.denominator, b.denominator))

    def _times(self, a, b):
        c = self.c
        return _Fraction(c.mul(a.numerator, b.numerator),
                         c.mul(a.denominator, b.denominator))

    def _scale(self, n, value):
        return _Fraction(self.c.mul(self.c.const(n), value.numerator), value.denominator)

    def _field_equal(self, a, b):
        c = self.c
        c.eq(c.mul(a.numerator, b.denominator), c.mul(b.numerator, a.denominator))

    def _point(self):
        c = self.c
        infinity = self._bit()
        x, y = self._fraction(), self._fraction()
        with c._when(c.sub(self.one, infinity)):
            rhs = self._plus(self._times(x, self._plus(
                self._times(x, self._plus(x, self.a2)), self.a4)), self.a6)
            self._field_equal(self._times(y, y), rhs)
        return _Point(infinity, x, y)

    def _same_point(self, a, b):
        c = self.c
        c.eq(a.infinity, b.infinity)
        with c._when(c.sub(self.one, a.infinity)):
            self._field_equal(a.x, b.x)
            self._field_equal(a.y, b.y)

    def _add_points(self, left, right):
        c = self.c
        result = self._point()
        finite_left = c.sub(self.one, left.infinity)
        with c._when(left.infinity):
            self._same_point(result, right)
        with c._when(c.mul(finite_left, right.infinity)):
            self._same_point(result, left)
        with c._when(c.mul(finite_left, c.sub(self.one, right.infinity))):
            secant, vertical, tangent = (self._bit() for _ in range(3))
            c.eq(c.add(c.add(secant, vertical), tangent), self.one)
            c.eq(result.infinity, vertical)
            slope = self._fraction()
            dx = self._minus(right.x, left.x)
            with c._when(secant):
                nonzero(c, dx.numerator)
                self._field_equal(self._times(slope, dx), self._minus(right.y, left.y))
            with c._when(vertical):
                self._field_equal(left.x, right.x)
                self._field_equal(self._plus(left.y, right.y), self._field_integer(self.zero))
            with c._when(tangent):
                self._field_equal(left.x, right.x)
                self._field_equal(left.y, right.y)
                nonzero(c, left.y.numerator)
                derivative = self._plus(self._times(left.x, self._plus(
                    self._scale(3, left.x), self._scale(2, self.a2))), self.a4)
                self._field_equal(self._times(slope, self._scale(2, left.y)), derivative)
            with c._when(c.add(secant, tangent)):
                result_x = self._minus(
                    self._minus(self._times(slope, slope), self.a2), self._plus(left.x, right.x)
                )
                result_y = self._minus(self._times(slope, self._minus(left.x, result_x)), left.y)
                self._field_equal(result.x, result_x)
                self._field_equal(result.y, result_y)
        return result

    def _multiply_point(self, point):
        result = point
        for bit in bin(self.torsion_exponent)[3:]:
            result = self._add_points(result, result)
            if bit == "1":
                result = self._add_points(result, point)
        return result

    def _parameter(self):
        """A defined, nonzero formal parameter of a member of [T]E(L)."""
        c = self.c
        point = self._multiply_point(self._point())
        c.eq(point.infinity, self.zero)
        nonzero(c, point.x.numerator)
        nonzero(c, point.y.numerator)
        return _Fraction(c.sub(self.zero, c.mul(point.x.numerator, point.y.denominator)),
                         c.mul(point.x.denominator, point.y.numerator))

    def _ratio(self):
        """A nonzero ratio of two formal parameters."""
        top, bottom = self._parameter(), self._parameter()
        value = self._fraction()
        self._field_equal(self._times(bottom, value), top)
        return value

    def _combination(self, generators):
        c = self.c
        left, right = c.integer(), c.integer()
        a, b = generators
        return c.add(c.mul(left, a), c.mul(right, b))

    def _in_ideal(self, value, generators):
        self.c.eq(value, self._combination(generators))

    def _numerator_ideal(self, value):
        c = self.c
        numerator = c.integer(), c.integer()
        denominator = c.integer(), c.integer()
        c.eq(c.add(self._combination(numerator), self._combination(denominator)), self.one)
        lhs = tuple(c.mul(value.numerator, d) for d in denominator)
        rhs = tuple(c.mul(value.denominator, n) for n in numerator)
        for element in lhs:
            self._in_ideal(element, rhs)
        for element in rhs:
            self._in_ideal(element, lhs)
        return numerator

    def _local_congruence(self, value, residue, ideal):
        c = self.c
        t, v = c.integer(), c.integer()
        c.eq(c.add(c.mul(t, v), self._combination(ideal)), self.one)
        difference = c.sub(c.mul(value, residue.denominator), residue.numerator)
        c.eq(c.mul(t, difference), c.mul(residue.denominator, self._combination(ideal)))

    def _norm_congruence_branch(self, value):
        c = self.c
        h = self.one
        for j in range(1, self.n + 1):
            h = c.mul(h, c.sub(value, c.const(j)))
        if self.norm_scale != 1:
            h = c.mul(c.const(self.norm_scale), h)
        use_congruences = self._bit()
        with c._when(c.sub(self.one, use_congruences)):
            c.eq(h, self.zero)
        return h, use_congruences

    def constrain_subset(self, value):
        """Impose membership in the subset U containing Z and contained in O_K."""
        c = self.c
        h, use_congruences = self._norm_congruence_branch(value)
        with c._when(use_congruences):
            witness, residue = self._ratio(), self._ratio()
            ideal = self._numerator_ideal(witness)
            for generator in ideal:
                c.eq(generator, c.mul(h, c.integer()))
            self._local_congruence(value, residue, ideal)

    def _coprime(self, a, b):
        c = self.c
        x, y = c.integer(), c.integer()
        c.eq(c.add(c.mul(a, x), c.mul(b, y)), self.one)

    def constrain_rational(self, value):
        """Impose membership in Z in any order R when [T]E(Frac(R)) lies in E(Q).

        The multiplication image must be infinite. The supplied degree is
        that of a Galois field containing Frac(R). Each rational ratio has
        a coprime representative pair in R, unique up to an R-unit.
        """
        c = self.c
        h, use_congruences = self._norm_congruence_branch(value)
        with c._when(use_congruences):
            witness, residue = self._ratio(), self._ratio()
            a, b = witness.numerator, witness.denominator
            r, d = residue.numerator, residue.denominator
            self._coprime(a, b)
            self._coprime(r, d)
            self._coprime(d, a)
            c.eq(a, c.mul(h, c.integer()))
            c.eq(c.sub(c.mul(d, value), r), c.mul(a, c.integer()))

    def constrain(self, value):
        """Impose exactly membership in O_K."""
        c = self.c
        total = self.zero
        for coefficient in self.basis:
            entry = c.integer()
            self.constrain_subset(entry)
            total = c.add(total, c.mul(coefficient, entry))
        c.eq(value, total)
