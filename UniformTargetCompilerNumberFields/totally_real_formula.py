"""Denef's totally real integer definition as finite arithmetic constraints.

The caller supplies the totally real subfield M of the ambient field L,
the embedding order, Denef's parameter a, and integral sign separators.
The supplied predicate constrains a wire to O_M. The requirements on a
and the separators are recorded in Arithmetic.md.

Source: Jan Denef, Diophantine Sets Over Algebraic Integer Rings II,
Transactions of the AMS 257 (1980), 227–236.
https://doi.org/10.1090/S0002-9947-1980-0549163-X
"""

from rank_stable_formula import nonzero


class TotallyRealFormula:
    def __init__(self, builder, degree, a, separators, constrain_integral):
        """Prepare the formula for M, with constants in O_L-basis coordinates.

        In the same real-embedding order, separator i is positive at
        embedding i and negative at every other embedding. For degree one
        the supplied O_M predicate already defines the integers.
        """
        if type(degree) is not int or degree < 1:
            raise ValueError("expected a positive totally real field degree")
        if degree > 1 and (a is None or len(separators) != degree):
            raise ValueError("expected Denef's parameter and one separator per real embedding")
        self.c = builder
        self.degree = degree
        self.constrain_integral = constrain_integral
        if degree > 1:
            self.a = builder.const(a)
            self.separators = tuple(builder.const(separator) for separator in separators)
            self.zero = builder.const(0)
            self.one = builder.const(1)

    def _integer_of_m(self):
        wire = self.c.integer()
        self.constrain_integral(wire)
        return wire

    def _square(self, value):
        return self.c.mul(value, value)

    def _power(self, value, exponent):
        result = value
        for bit in bin(exponent)[3:]:
            result = self._square(result)
            if bit == "1":
                result = self.c.mul(result, value)
        return result

    def _nonnegative(self, value, embedding):
        """Assert that the specified real conjugate of value is nonnegative."""
        c = self.c
        numerator, denominator = self.zero, self.one
        # A sign separator times a square, plus four squares, suffices
        # by weak approximation and Hasse–Minkowski over M.
        for coefficient in (self.separators[embedding], self.one, self.one, self.one, self.one):
            n, d = self._integer_of_m(), self._integer_of_m()
            nonzero(c, d)
            squared_denominator = self._square(d)
            numerator = c.add(c.mul(numerator, squared_denominator),
                              c.mul(denominator, c.mul(coefficient, self._square(n))))
            denominator = c.mul(denominator, squared_denominator)
        c.eq(numerator, c.mul(value, denominator))

    def _pell(self, coefficient, x, y):
        c = self.c
        c.eq(c.sub(self._square(x), c.mul(coefficient, self._square(y))), self.one)

    def _divides(self, divisor, value):
        c = self.c
        c.eq(value, c.mul(divisor, self._integer_of_m()))

    def _norm_divisor(self, value, x):
        c = self.c
        divisor = c.const(2 ** (2 * self.degree + 1))
        for base in (value, x):
            for shift in range(self.degree):
                divisor = c.mul(divisor, self._power(c.add(base, c.const(shift)), self.degree))
        return divisor

    def _subset(self, value):
        c = self.c
        self.constrain_integral(value)
        x, y, w, z, u, v, s, t, b = (self._integer_of_m() for _ in range(9))
        coefficient = c.sub(self._square(self.a), self.one)
        self._pell(coefficient, x, y)
        self._pell(coefficient, w, z)
        self._pell(coefficient, u, v)
        self._pell(c.sub(self._square(b), self.one), s, t)
        nonzero(c, v)
        self._divides(self._square(z), v)

        self._nonnegative(c.sub(b, c.const(2 ** (2 * self.degree))), 0)
        four = c.const(4)
        b_bound = c.sub(self.one, c.mul(four, self._square(b)))
        u_bound = c.sub(c.mul(four, self._square(u)), self.one)
        z_bound = c.sub(c.mul(four, self._square(z)), self.one)
        for embedding in range(1, self.degree):
            self._nonnegative(b_bound, embedding)
            self._nonnegative(u_bound, embedding)
            self._nonnegative(z_bound, embedding)

        self._divides(z, c.sub(b, self.one))
        self._divides(u, c.sub(b, self.a))
        self._divides(u, c.sub(s, x))
        self._divides(z, c.sub(t, value))
        self._divides(self._norm_divisor(value, x), z)

    def constrain(self, value):
        """Impose exactly membership in the copy of Z in O_L."""
        if self.degree == 1:
            self.constrain_integral(value)
            return
        c = self.c
        active, sign = c.integer(), c.integer()
        c.eq(self._square(active), active)
        with c._when(c.sub(self.one, active)):
            c.eq(value, self.zero)
        with c._when(active):
            c.eq(self._square(sign), self.one)
            self._subset(c.mul(sign, value))
