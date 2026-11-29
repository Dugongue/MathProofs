"""Exact certificates for rank-stable split elliptic curves over number fields.

For E: y²=∏(x-e_i), use the two-coordinate Kummer map in Koymans–Pagano,
Lemma 3.1 (https://arxiv.org/html/2412.01768v3#S3.SS1). At a finite prime
away from 2 and the differences of integral roots the valuation of each
Kummer coordinate is even. Conversely the unramified Kummer classes all
occur locally there. Indeed [2] is invertible on the kernel of reduction
and E(k)/2E(k) has order four, because the reductions of the distinct
roots supply full 2-torsion. Two even-valuation square classes also give
a space of order four. Consequently only the finitely many primes of S
and real embeddings need tests.

Class representatives a,b in K(S,2) give b1=a, b2=b, b3=ab. Their local
solubility is equivalent to a primitive point of the two homogeneous
quadrics checked by selmer_local. No point at some p^n is a finite local
obstruction. Any insoluble local covering has such an obstruction by
compactness of primitive tuples in the p-adic integers. Eliminating
enough classes bounds dim Sel_2, hence the Mordell–Weil rank by that
dimension minus two.

A point is independently certified nontorsion using two good reduction
group orders of different residue characteristics. Their product kills
torsion, since prime-to-residue-characteristic torsion injects at each
prime. This point and the 2-Selmer upper bound give either a rank-stable
quadratic twist or a direct rank-one certificate over a supplied L/K.
"""

from dataclasses import dataclass
from fractions import Fraction
from itertools import combinations, count, product
from math import gcd, isqrt

from selmer_local import archimedean_soluble, finite_cover_soluble


def _roots(field, roots):
    values = tuple(field.coerce(x) for x in roots)
    if len(values) != 3 or len(set(values)) != 3:
        raise ValueError("a split cubic needs three distinct roots")
    return values


def _cover(roots, first, second):
    e1, e2, e3 = roots
    return first, second, first * second, e2 - e1, e3 - e1


def _cover_mod(field, prime, precision, coefficients):
    native = getattr(field, "cover_soluble", None)
    if native is not None:
        return native(prime, precision, coefficients)
    quotient = field.quotient(prime, precision)
    return finite_cover_soluble(
        quotient.one, quotient.add, quotient.mul, quotient.elements, quotient.units,
        *(quotient.reduce(value) for value in coefficients)
    )


def _real_checker(embedding, roots, classes):
    origin = embedding(roots[0] - roots[0])
    ordered_roots = tuple(map(embedding, roots))
    signs = {value: (1 if embedding(value) > origin else -1) for value in classes}
    allowed = {(a, b): archimedean_soluble(ordered_roots, (a, b, a * b))
               for a, b in product((-1, 1), repeat=2)}
    return lambda first, second: allowed[signs[first], signs[second]]


def selmer_upper_stages(field, roots, max_dimension, max_precision=None, *, exact_local=False):
    """Yield progress, ending with a certificate once enough classes are excluded."""
    roots = _roots(field, roots)
    if type(max_dimension) is not int or max_dimension < 2:
        raise ValueError("Selmer dimension bound must be an integer at least two")
    if max_precision is not None and (type(max_precision) is not int or max_precision < 0):
        raise ValueError("precision bound must be a natural number")
    support = tuple(field.bad_primes(roots))
    classes = tuple(field.square_classes(support))
    remaining = list(product(classes, repeat=2))
    embeddings = tuple(field.real_embeddings())
    exclusions = []
    threshold = 1 << max_dimension

    def result():
        return {"roots": roots, "dimension": max_dimension, "exclusions": tuple(exclusions),
                "survivors": len(remaining)}

    for index, embedding in enumerate(embeddings):
        real_cover = _real_checker(embedding, roots, classes)
        survivors = []
        for first, second in remaining:
            if real_cover(first, second):
                survivors.append((first, second))
            else:
                exclusions.append(((first, second), "real", index, 0))
        remaining = survivors
    if len(remaining) <= threshold:
        yield result()
        return
    if exact_local:
        for prime in support:
            image = field.local_cover_image(prime, roots)
            survivors = []
            for first, second in remaining:
                if field.local_cover_member(prime, image, first, second):
                    survivors.append((first, second))
                else:
                    exclusions.append(((first, second), "complete_local", prime, 0))
            remaining = survivors
            if len(remaining) <= threshold:
                yield result()
                return
            yield None
        return
    precisions = count(1) if max_precision is None else range(1, max_precision + 1)
    for precision in precisions:
        for prime in support:
            survivors = []
            for first, second in remaining:
                if _cover_mod(field, prime, precision, _cover(roots, first, second)):
                    survivors.append((first, second))
                else:
                    exclusions.append(((first, second), "finite", prime, precision))
            remaining = survivors
            if len(remaining) <= threshold:
                yield result()
                return
            yield None


def verify_selmer_upper(field, certificate):
    """Recheck all local exclusions against the exact square-class enumeration."""
    try:
        roots = _roots(field, certificate["roots"])
        dimension = certificate["dimension"]
        if type(dimension) is not int or dimension < 2:
            return False
        support = tuple(field.bad_primes(roots))
        classes = tuple(field.square_classes(support))
        embeddings = tuple(field.real_embeddings())
        indices_by_rep = {representative: i for i, representative in enumerate(classes)}
        real_checkers = {}
        local_images = {}

        def class_index(value):
            index = indices_by_rep.get(value)
            if index is None:
                index = next(i for i, candidate in enumerate(classes)
                             if field.square_root(value / candidate) is not None)
                indices_by_rep[value] = index
            return index

        seen = set()
        for (first, second), kind, place, precision in certificate["exclusions"]:
            first, second = field.coerce(first), field.coerce(second)
            if not first or not second:
                return False
            indices = class_index(first), class_index(second)
            if indices in seen:
                return False
            seen.add(indices)
            if kind == "real":
                if type(place) is not int or not 0 <= place < len(embeddings) or precision != 0:
                    return False
                if place not in real_checkers:
                    real_checkers[place] = _real_checker(embeddings[place], roots, classes)
                if real_checkers[place](*(classes[index] for index in indices)):
                    return False
            elif kind == "finite":
                if place not in support or type(precision) is not int or precision < 1:
                    return False
                if _cover_mod(field, place, precision, _cover(roots, first, second)):
                    return False
            elif kind == "complete_local":
                if place not in support or precision != 0:
                    return False
                if place not in local_images:
                    local_images[place] = field.local_cover_image(place, roots)
                if field.local_cover_member(place, local_images[place],
                                            *(classes[index] for index in indices)):
                    return False
            else:
                return False
        survivors = len(classes) ** 2 - len(seen)
        return survivors == certificate["survivors"] and survivors <= 1 << dimension
    except (AttributeError, KeyError, StopIteration, TypeError, ValueError, ZeroDivisionError):
        return False


def _cubic(roots, x):
    first, second, third = roots
    return (x - first) * (x - second) * (x - third)


def _add_points(roots, first, second):
    if first is None:
        return second
    if second is None:
        return first
    x, y = first
    u, v = second
    e1, e2, e3 = roots
    if x == u:
        if y + v == 0:
            return None
        a2 = -(e1 + e2 + e3)
        a4 = e1 * e2 + e1 * e3 + e2 * e3
        slope = (3 * x * x + 2 * a2 * x + a4) / (2 * y)
    else:
        slope = (v - y) / (u - x)
    z = slope * slope + e1 + e2 + e3 - x - u
    return z, slope * (x - z) - y


def _multiply_point(roots, n, point):
    result = None
    while n:
        if n % 2:
            result = _add_points(roots, result, point)
        n //= 2
        if n:
            point = _add_points(roots, point, point)
    return result


def _reduction_count(field, prime, roots):
    native = getattr(field, "good_reduction_count", None)
    if native is not None:
        return int(native(prime, roots))
    residue = field.quotient(prime, 1)
    negative = tuple(residue.reduce(-v) for v in roots)
    squares = {}
    for y in residue.elements:
        value = residue.mul(y, y)
        squares[value] = squares.get(value, 0) + 1
    total = 1
    for x in residue.elements:
        a, b, c = (residue.add(x, value) for value in negative)
        total += squares.get(residue.mul(residue.mul(a, b), c), 0)
    return total


def _good_reductions(field, roots):
    support = set(field.bad_primes(roots))
    result = []
    characteristics = set()
    for prime, characteristic in field.prime_degrees():
        if prime in support or characteristic in characteristics:
            continue
        result.append((prime, characteristic, _reduction_count(field, prime, roots)))
        characteristics.add(characteristic)
        if len(result) == 2:
            return tuple(result)


def nontorsion_stages(field, roots):
    """Yield progress until a point with a finite non-torsion proof is found."""
    roots = _roots(field, roots)
    reductions = None
    for x in field.field_elements():
        y = field.square_root(_cubic(roots, x))
        if y is not None and y != 0:
            if reductions is None:
                reductions = _good_reductions(field, roots)
            annihilator = reductions[0][2] * reductions[1][2]
            if _multiply_point(roots, annihilator, (x, y)) is not None:
                yield {"roots": roots, "point": (x, y), "good_reductions": reductions}
                return
        yield None


def verify_nontorsion(field, certificate):
    """Recompute both finite group orders and the annihilator multiple."""
    try:
        roots = _roots(field, certificate["roots"])
        x, y = (field.coerce(v) for v in certificate["point"])
        if y * y != _cubic(roots, x):
            return False
        reductions = certificate["good_reductions"]
        if len(reductions) != 2:
            return False
        support = set(field.bad_primes(roots))
        characteristics = set()
        annihilator = 1
        for prime, characteristic, expected in reductions:
            if type(characteristic) is not int or type(expected) is not int or expected < 1:
                return False
            if prime in support or characteristic in characteristics:
                return False
            # A verified finite characteristic bounds the witness search in
            # prime_degrees, whose iteration is ordered by characteristic.
            actual = next((p for q, p in field.prime_degrees()
                           if q == prime or p > characteristic), None)
            if actual != characteristic or _reduction_count(field, prime, roots) != expected:
                return False
            characteristics.add(characteristic)
            annihilator *= expected
        return _multiply_point(roots, annihilator, (x, y)) is not None
    except (KeyError, TypeError, ValueError, ZeroDivisionError):
        return False


def _twist_stages(field, roots):
    rank_zero = selmer_upper_stages(field, roots, 2)
    positive = nontorsion_stages(field, tuple(-root for root in roots))
    upper = lower = None
    while upper is None or lower is None:
        if upper is None:
            upper = next(rank_zero)
        if lower is None:
            lower = next(positive)
        if upper is None or lower is None:
            yield None
    yield {"rank_zero_twist": upper, "positive": lower}


def rank_stable_twist_stages(field):
    """Dovetail over split cubics and yield the first certified stable twist.

    If -1 is nonsquare and a split rank-zero twist with dim Sel2=2 and a
    positive twist exist, this search terminates. Its verified conclusion is
    rank E(K)=rank E(K(i))>0, by the quadratic twist rank formula.
    """
    if field.square_root(field.coerce(-1)) is not None:
        raise ValueError("-1 must be nonsquare for the quadratic twist search")
    zero = field.coerce(0)
    seen = []
    jobs = []
    for element in field.integral_elements():
        if element == zero:
            continue
        jobs.extend(_twist_stages(field, (zero, previous, element)) for previous in seen)
        seen.append(element)
        for job in jobs:
            result = next(job)
            if result is not None:
                yield result
                return
            yield None


def verify_stable_twist(field, certificate):
    try:
        zero, positive = certificate["rank_zero_twist"], certificate["positive"]
        return (field.square_root(field.coerce(-1)) is None and zero["dimension"] == 2
                and tuple(-root for root in zero["roots"]) == tuple(positive["roots"])
                and verify_selmer_upper(field, zero) and verify_nontorsion(field, positive))
    except (KeyError, TypeError, ValueError):
        return False


def rank_one_extension_stages(base, extension, embed, roots):
    """Try to certify rank one both over K and over a finite L/K."""
    yield from _rank_one_stages(base, extension, embed, roots, None, False)


def rank_one_exact_local_stages(base, extension, embed, roots, point=None):
    """Check a candidate using an adapter's exhaustive local Kummer images.

    The extension adapter supplies local_cover_image and local_cover_member.
    Failure to certify a rank upper bound ends the finite local pass.
    The caller may give a known affine base-field point, which is checked.
    """
    yield from _rank_one_stages(base, extension, embed, roots, point, True)


def _rank_one_stages(base, extension, embed, roots, point, exact_local):
    roots = _roots(base, roots)
    upper_search = selmer_upper_stages(extension, tuple(map(embed, roots)), 3,
                                      exact_local=exact_local)
    lower_search = nontorsion_stages(base, roots)
    upper = lower = None
    if point is not None:
        point = tuple(map(base.coerce, point))
        lower = {"roots": roots, "point": point, "good_reductions": _good_reductions(base, roots)}
        if not verify_nontorsion(base, lower):
            raise ValueError("the specified point must lie on the curve and have infinite order")
    while upper is None or lower is None:
        if upper is None:
            try:
                upper = next(upper_search)
            except StopIteration:
                return
        if lower is None:
            lower = next(lower_search)
        if upper is None or lower is None:
            yield None
    yield {"extension_upper": upper, "positive": lower}


def verify_rank_one_extension(base, extension, embed, certificate):
    try:
        upper, lower = certificate["extension_upper"], certificate["positive"]
        return (upper["dimension"] == 3
                and tuple(map(embed, lower["roots"])) == tuple(upper["roots"])
                and verify_selmer_upper(extension, upper) and verify_nontorsion(base, lower))
    except (KeyError, TypeError, ValueError):
        return False


def _prime_numbers():
    primes = []
    for n in count(2):
        if all(n % p for p in primes if p * p <= n):
            primes.append(n)
            yield n


@dataclass(frozen=True)
class _RationalResidue:
    modulus: int
    prime: int
    one: int = 1

    @property
    def elements(self):
        return range(self.modulus)

    @property
    def units(self):
        return tuple(v for v in self.elements if v % self.prime)

    def add(self, a, b):
        return (a + b) % self.modulus

    def mul(self, a, b):
        return (a * b) % self.modulus

    def reduce(self, a):
        return a.numerator * pow(a.denominator, -1, self.modulus) % self.modulus


class RationalArithmetic:
    """Exact stdlib backend for rational certificates and regression tests."""

    coerce = staticmethod(Fraction)

    @staticmethod
    def integral_elements():
        yield Fraction(0)
        for height in count(1):
            yield Fraction(height)
            yield Fraction(-height)

    @staticmethod
    def field_elements():
        for height in count(1):
            for denominator in range(1, height + 1):
                for numerator in range(-height, height + 1):
                    if max(abs(numerator), denominator) == height and gcd(numerator, denominator) == 1:
                        yield Fraction(numerator, denominator)

    @staticmethod
    def square_root(value):
        if value < 0:
            return None
        numerator, denominator = isqrt(value.numerator), isqrt(value.denominator)
        if numerator * numerator == value.numerator and denominator * denominator == value.denominator:
            return Fraction(numerator, denominator)
        return None

    @staticmethod
    def real_embeddings():
        return (Fraction,)

    @staticmethod
    def bad_primes(roots):
        if any(root.denominator != 1 for root in roots):
            raise ValueError("the roots must be integral")
        bad = 2
        for a, b in combinations(roots, 2):
            bad *= abs(int(a - b))
        result = []
        for p in _prime_numbers():
            if p * p > bad:
                break
            if bad % p == 0:
                result.append(p)
            while bad % p == 0:
                bad //= p
        if bad > 1:
            result.append(bad)
        return tuple(result)

    @staticmethod
    def square_classes(support):
        values = [1, -1]
        for prime in support:
            values.extend(prime * value for value in values.copy())
        return tuple(map(Fraction, values))

    @staticmethod
    def quotient(prime, precision):
        return _RationalResidue(prime ** precision, prime)

    @staticmethod
    def prime_degrees():
        return ((p, p) for p in _prime_numbers())