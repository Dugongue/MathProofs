"""Optional exact Sage adapter for rank_stable.py.

Instantiate SageArithmetic with an absolute Sage number field. Relative
fields may be converted to absolute presentations together with their
embedding maps before use. Sage is imported only on initialization.
The adapter uses proof=True for the S-square-class enumeration.
"""

from dataclasses import dataclass
from functools import lru_cache
from itertools import combinations, count, product
from math import gcd, lcm

from rank_stable import _prime_numbers


def _vectors(size, weight):
    if weight == 0:
        yield (0,) * size
        return
    for nonzero in range(1, min(size, weight) + 1):
        for indices in combinations(range(size), nonzero):
            for breaks in combinations(range(1, weight), nonzero - 1):
                boundaries = (0, *breaks, weight)
                magnitudes = [right - left for left, right in zip(boundaries, boundaries[1:])]
                for signs in product((-1, 1), repeat=nonzero):
                    vector = [0] * size
                    for i, n, sign in zip(indices, magnitudes, signs):
                        vector[i] = n * sign
                    yield tuple(vector)


@dataclass(frozen=True)
class _SageResidue:
    one: object
    elements: tuple
    units: tuple
    ideal: object

    def reduce(self, value):
        return self.ideal.reduce(value)

    def add(self, a, b):
        return self.reduce(a + b)

    def mul(self, a, b):
        return self.reduce(a * b)


class SageArithmetic:
    """Concrete exact operations for the rank-stability search."""

    def __init__(self, field):
        from sage.all import AA

        if not field.is_absolute():
            raise ValueError("give an absolute number-field presentation")
        self.field = field
        self._basis = tuple(field.integral_basis())
        self._embeddings = tuple(sorted(field.embeddings(AA),
                                        key=lambda embedding: embedding(field.gen())))

    def coerce(self, value):
        return self.field(value)

    def integral_elements(self):
        for weight in count(0):
            for coefficients in _vectors(len(self._basis), weight):
                yield sum(n * w for n, w in zip(coefficients, self._basis))

    def field_elements(self):
        for height in count(0):
            for denominator in range(1, height + 2):
                for coefficients in _vectors(len(self._basis), height + 1 - denominator):
                    if gcd(denominator, *coefficients) == 1:
                        numerator = sum(n * w for n, w in zip(coefficients, self._basis))
                        yield self.field(numerator) / denominator

    def square_root(self, value):
        try:
            return self.field(value).sqrt(extend=False)
        except ValueError:
            return None

    def real_embeddings(self):
        return self._embeddings

    def bad_primes(self, roots):
        if any(not self.field(root).is_integral() for root in roots):
            raise ValueError("the roots must be integral")
        distinguished = self.field(2)
        for first, second in combinations(roots, 2):
            distinguished *= first - second
        support = self.field.ideal(distinguished).prime_factors()
        return tuple(sorted(support, key=lambda prime: (prime.smallest_integer(),
                                                        prime.norm(), str(prime))))

    def square_classes(self, support):
        result = []
        for value in self.field.selmer_group_iterator(support, 2, proof=True):
            # If a monic polynomial of value has denominator d in its
            # coefficients, then d*value is integral; d² preserves the class.
            denominator = lcm(*(int(c.denominator()) for c in value.minpoly().list()))
            result.append(value * denominator * denominator)
        return tuple(result)

    @lru_cache(maxsize=2)
    def quotient(self, prime, precision):
        ideal = prime ** precision
        elements = tuple(ideal.residues())
        return _SageResidue(ideal.reduce(self.field(1)), elements,
                            tuple(value for value in elements if value not in prime), ideal)

    def prime_degrees(self):
        for rational_prime in _prime_numbers():
            for prime in self.field.primes_above(rational_prime):
                yield prime, rational_prime