"""Integer circuits for natural arithmetic, powers, and Lucas bit inclusion.

The Pell and power predicates reimplement Mathlib's Dioph.pell_dioph and
Dioph.pow_dioph, backed by Pell.matiyasevic and Pell.eq_pow_of_pell.
https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Mathlib/NumberTheory/Dioph.lean

Circuit variables range over integers. Four-square sums impose natural
values. Branch guards multiply equality residuals, so inactive branches
impose no witness constraints on the active branch.
"""

from contextlib import contextmanager


class Builder:
    def __init__(self):
        self._index = 0
        self._variables = []
        self._gates = []
        self._zero = []
        self._constants = {}
        self._guard = None

    def _name(self):
        name = f"w{self._index}"
        self._index += 1
        return name

    def integer(self):
        """A fresh, unconstrained integer wire."""
        name = self._name()
        self._variables.append(name)
        return name

    def _gate(self, op, **inputs):
        name = self._name()
        self._gates.append({"out": name, "op": op, **inputs})
        return name

    def const(self, value):
        if type(value) is not int:
            raise ValueError("circuit constants must be integers")
        if value not in self._constants:
            self._constants[value] = self._gate("const", value=value)
        return self._constants[value]

    def add(self, a, b):
        return self._gate("add", left=a, right=b)

    def mul(self, a, b):
        return self._gate("mul", left=a, right=b)

    def sub(self, a, b):
        return self.add(a, self.mul(self.const(-1), b))

    def _square(self, a):
        return self.mul(a, a)

    def nat(self):
        """A fresh natural value, with four integer square witnesses."""
        a, b, c, d = (self._square(self.integer()) for _ in range(4))
        return self.add(self.add(a, b), self.add(c, d))

    def eq(self, a, b):
        residual = self.sub(a, b)
        if self._guard is not None:
            residual = self.mul(self._guard, residual)
        self._zero.append(residual)

    def lt(self, a, b):
        self.eq(b, self.add(self.add(a, self.const(1)), self.nat()))

    def le(self, a, b):
        self.eq(b, self.add(a, self.nat()))

    @contextmanager
    def _when(self, selector):
        previous = self._guard
        self._guard = selector if previous is None else self.mul(previous, selector)
        try:
            yield
        finally:
            self._guard = previous

    def _positive_selector(self, value):
        """Force a natural value and return its zero-versus-positive bit."""
        selector = self.integer()
        self.eq(self._square(selector), selector)
        positive = self.add(self.const(1), self.nat())
        self.eq(value, self.mul(selector, positive))
        return selector

    def _congruent(self, left, right, modulus):
        # The quotient may be negative. At modulus zero this is equality.
        self.eq(left, self.add(right, self.mul(modulus, self.integer())))

    def _pell_equation(self, parameter, x, y):
        coefficient = self.sub(self._square(parameter), self.const(1))
        self.eq(self._square(x), self.add(self.const(1), self.mul(coefficient, self._square(y))))

    def _positive_pell(self, parameter, index):
        """Return the Pell coordinates at a strictly positive natural index."""
        zero, one, four = (self.const(number) for number in (0, 1, 4))
        x, y, u, v, s, t, b = (self.nat() for _ in range(7))
        self.lt(one, parameter)
        self.le(index, y)
        self._pell_equation(parameter, x, y)
        self._pell_equation(parameter, u, v)
        self._pell_equation(b, s, t)
        self.lt(one, b)
        self.lt(zero, v)
        four_y = self.mul(four, y)
        self._congruent(b, one, four_y)
        self._congruent(b, parameter, u)
        self._congruent(v, zero, self._square(y))
        self._congruent(s, x, u)
        self._congruent(t, index, four_y)
        return x, y

    def power(self, a, b):
        """Return a natural wire equal to a raised to b, with 0 to 0 equal to 1."""
        one, two = self.const(1), self.const(2)
        result = self.nat()
        positive_a = self._positive_selector(a)
        positive_b = self._positive_selector(b)
        active = self.mul(positive_a, positive_b)
        # At b=0 this forces 1. At a=0<b it forces 0. Otherwise it vanishes.
        self.eq(self.mul(self.sub(one, active), result), self.sub(one, positive_b))
        with self._when(active):
            w, parameter, modulus, z = (self.nat() for _ in range(4))
            x, y = self._positive_pell(parameter, b)
            self.le(a, parameter)
            self._congruent(
                x, self.add(self.mul(y, self.sub(parameter, a)), result), modulus
            )
            self.eq(
                self.mul(two, self.mul(parameter, a)),
                self.add(modulus, self.add(self._square(a), one)),
            )
            self.lt(result, modulus)
            self.le(a, w)
            self.le(b, w)
            self._pell_equation(self.add(w, one), parameter, self.mul(w, z))
        return result

    def _positive_divmod(self, value, divisor):
        quotient, remainder = self.nat(), self.nat()
        self.eq(value, self.add(self.mul(divisor, quotient), remainder))
        self.lt(remainder, divisor)
        return quotient, remainder

    def subset_bits(self, a, b):
        """Assert that each set bit of natural a occurs in natural b."""
        one, two = self.const(1), self.const(2)
        # All binomial coefficients of exponent b are smaller than this base.
        base = self.power(two, self.add(b, one))
        position = self.power(base, a)
        expanded = self.power(self.add(base, one), b)
        shifted, _ = self._positive_divmod(expanded, position)
        _, digit = self._positive_divmod(shifted, base)
        self.eq(digit, self.add(one, self.mul(two, self.nat())))

    def circuit(self):
        return {
            "variables": list(self._variables),
            "gates": [dict(gate) for gate in self._gates],
            "zero": list(self._zero),
        }
