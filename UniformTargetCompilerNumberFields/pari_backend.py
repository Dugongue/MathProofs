"""Python field arithmetic and a certified PARI/GP number-field adapter."""

from fractions import Fraction
from itertools import product
import json
import math
import os
from pathlib import Path
import re
import shutil
import subprocess


def _gp_vector(values):
    return "[" + ",".join(str(value) for value in values) + "]"


def _remove_fraction_quotes(value):
    if isinstance(value, list):
        return [_remove_fraction_quotes(entry) for entry in value]
    return Fraction(value) if isinstance(value, str) and "/" in value else value


class Pari:
    """Run exact generated GP expressions with persistent certified field state."""

    def __init__(self, executable=None):
        entry = executable or os.environ.get("MATHPROOF_PARI") or shutil.which("gp")
        if not entry:
            raise ValueError("Set MATHPROOF_PARI to a PARI/GP executable or provide gp on PATH")
        max_stack = int(os.environ.get("MATHPROOF_PARI_STACK_MAX", 1 << 30))
        if max_stack < 0:
            raise ValueError("MATHPROOF_PARI_STACK_MAX must be a nonnegative byte count")
        self._process = subprocess.Popen(
            [os.fspath(entry), "-q", "-f"], text=True, encoding="utf-8", errors="replace",
            stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
            bufsize=1, cwd=str(Path(entry).resolve().parent) if Path(entry).is_file() else None,
        )
        self._index = 0
        try:
            self._process.stdin.write(f"default(parisizemax,{max_stack})\n")
            if self.get("2+3") != 5 or self.get("default(parisizemax)") != max_stack:
                raise RuntimeError("PARI protocol or stack configuration probe failed")
            self.get("if(1,default(factor_proven,1);1)")
        except Exception:
            self.close()
            raise

    def get(self, expression):
        """Evaluate one internally constructed expression and parse exact data."""
        begin = "MATHPROOFBEGIN"
        end = "MATHPROOFEND"
        err = "MATHPROOFERROR"
        command = ('print("' + begin + '")\niferr(print(' + expression +
                   '), MPE, print("' + err + '", MPE))\nprint("' + end + '")\n')
        if self._process.poll() is not None:
            raise RuntimeError("PARI/GP process exited unexpectedly")
        self._process.stdin.write(command)
        self._process.stdin.flush()
        lines = []
        started = False
        for line in self._process.stdout:
            line = line.strip()
            if line == end:
                break
            if started:
                if not re.fullmatch(r"\*\*\*(?: \w+:)?\s+Warning: increasing stack size to \d+\.", line):
                    lines.append(line)
            elif line == begin:
                started = True
        else:
            raise RuntimeError("PARI/GP closed its output")
        value = "".join(lines)
        if value.startswith(err):
            raise ArithmeticError(value[len(err):])
        value = re.sub(r"(-?\d+/\d+)", r'"\1"', value)
        try:
            return _remove_fraction_quotes(json.loads(value))
        except json.JSONDecodeError as failure:
            raise ArithmeticError("PARI returned unexpected data: " + value[:180]) from failure

    def bind(self, expression):
        """Bind a GP object and return its internally assigned variable name."""
        self._index += 1
        name = "mpv" + str(self._index)
        self.get(f'({name}={expression}) && 1')
        return name

    def close(self):
        process = self._process
        if process.poll() is None:
            process.stdin.close()
            process.wait()
        process.stdout.close()

    def __enter__(self):
        return self

    def __exit__(self, kind, error, traceback):
        self.close()


def _solve(matrix, column):
    n = len(column)
    entries = [[Fraction(value) for value in row] + [rhs]
               for row, rhs in zip(matrix, column, strict=True)]
    for j in range(n):
        pivot = next(i for i in range(j, n) if entries[i][j])
        entries[j], entries[pivot] = entries[pivot], entries[j]
        a = entries[j][j]
        entries[j] = [v / a for v in entries[j]]
        for k, row in enumerate(entries):
            if k != j and (b := row[j]):
                entries[k] = [x - b * y for x, y in zip(row, entries[j], strict=True)]
    return tuple(row[-1] for row in entries)


class Element:
    __slots__ = ("field", "coefficients")

    def __init__(self, field, coefficients):
        self.field = field
        self.coefficients = tuple(Fraction(n) for n in coefficients)

    def __hash__(self):
        return hash((id(self.field), self.coefficients))

    def __eq__(self, other):
        if isinstance(other, Element) and other.field is not self.field:
            return False
        if isinstance(other, (int, Fraction, Element)):
            return self.coefficients == self.field.coerce(other).coefficients
        return NotImplemented

    def __bool__(self):
        return any(self.coefficients)

    def __neg__(self):
        return Element(self.field, (-v for v in self.coefficients))

    def __add__(self, other):
        try:
            right = self.field.coerce(other)
        except TypeError:
            return NotImplemented
        return Element(self.field, (a + b for a, b in zip(self.coefficients, right.coefficients, strict=True)))

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-self.field.coerce(other))

    def __rsub__(self, other):
        return self.field.coerce(other) + (-self)

    def __mul__(self, other):
        try:
            right = self.field.coerce(other)
        except TypeError:
            return NotImplemented
        result = [Fraction(0)] * (2 * self.field.degree - 1)
        for i, a in enumerate(self.coefficients):
            if a:
                for j, b in enumerate(right.coefficients):
                    if b:
                        result[i + j] += a * b
        return self.field.coerce(result)

    __rmul__ = __mul__

    def inverse(self):
        if not self:
            raise ZeroDivisionError("zero field element")
        if self.field.degree == 1:
            return self.field.coerce(1 / self.coefficients[0])
        columns = [(self * basis).coefficients for basis in self.field.power_basis]
        return Element(self.field, _solve(list(zip(*columns)), self.field.coerce(1).coefficients))

    def __truediv__(self, other):
        return self * self.field.coerce(other).inverse()

    def __rtruediv__(self, other):
        return self.inverse() * other

    def __pow__(self, exponent):
        if exponent < 0:
            return self.inverse() ** -exponent
        value, result = self, self.field.coerce(1)
        while exponent:
            if exponent & 1:
                result *= value
            exponent //= 2
            if exponent:
                value *= value
        return result

    def __repr__(self):
        return f"Element({self.coefficients!r})"


class Field:
    """A monogenic number field with an exact certified GP arithmetic interface."""

    def __init__(self, pari, polynomial):
        self.pari = pari
        self.polynomial = tuple(polynomial)
        self.degree = len(self.polynomial) - 1
        if self.degree < 1 or self.polynomial[0] != 1 or any(type(n) is not int for n in polynomial):
            raise ValueError("Expected descending monic integer field coefficients")
        self.pol = pari.bind("Pol(" + _gp_vector(polynomial) + ",y)")
        if pari.get(f"polisirreducible({self.pol})") != 1:
            raise ValueError("The field polynomial is reducible")
        self.nf = pari.bind(f"nfinit({self.pol})")
        self._bnf = None
        self._primes = {}
        self._quotients = {}
        self._square_spaces = {}
        self._coordinate_cache = {}
        self._real_sign_cache = {}
        self._local_classes = {}
        self._local_images = {}
        self._local_squares = {}
        self.power_basis = [self.coerce([0] * i + [1]) for i in range(self.degree)]
        self.generator = self.coerce([0, 1])
        basis = self.pari.get(f"vector({self.degree},j,vector({self.degree},i,polcoef({self.nf}.zk[j],i-1)))")
        self.integral_basis = [self.coerce(row) for row in basis]

    def coerce(self, value):
        if isinstance(value, Element):
            if value.field is not self:
                raise TypeError("Need an explicit field embedding")
            return value
        if isinstance(value, (int, Fraction)):
            values = [Fraction(value)]
        elif isinstance(value, (list, tuple)):
            values = [Fraction(v) for v in value]
        else:
            raise TypeError("Expected a field coefficient or coefficient list")
        n = self.degree
        for i in range(len(values) - 1, n - 1, -1):
            a = values[i]
            if a:
                for j, c in enumerate(reversed(self.polynomial[1:]), i - n):
                    values[j] -= a * c
        return Element(self, values[:n] + [0] * max(0, n - len(values)))

    def gp(self, value):
        return f"Mod(Polrev({_gp_vector(self.coerce(value).coefficients)},y),{self.pol})"

    def vector_expression(self, expression):
        return f"vector({self.degree},j,polcoef(lift({expression}),j-1))"

    def basis_coordinates(self, element):
        query = f"Vec(nfalgtobasis({self.nf},{self.gp(element)}))"
        return tuple(self.pari.get(query))

    def integral_coordinates(self, element):
        element = self.coerce(element)
        coords = self._coordinate_cache.get(element)
        if coords is None:
            exact = self.basis_coordinates(element)
            if any(Fraction(coefficient).denominator != 1 for coefficient in exact):
                raise ValueError("The element is not integral")
            coords = tuple(map(int, exact))
            self._coordinate_cache[element] = coords
        return coords

    def evaluate(self, polynomial, at):
        out = self.coerce(0)
        for coefficient in polynomial:
            out = out * at + self.coerce(coefficient)
        return out

    def square_root(self, value):
        value = self.coerce(value)
        if not value:
            return value
        gp = self.gp(value)
        vector = self.vector_expression(f'if(type(mp_root)=="t_COL",nfbasistoalg({self.nf},mp_root),mp_root)')
        data = self.pari.get(f"if(nfeltissquare({self.nf},{gp},&mp_root),{vector},[])")
        if not data:
            return None
        root = self.coerce(data)
        if root * root != value:
            raise ArithmeticError("PARI square-root verification failed")
        return root

    def certified_bnf(self):
        if self._bnf is None:
            parameters = ("", ",[12,12]")
            for parameter in parameters:
                candidate = self.pari.bind(f"bnfinit({self.pol},1{parameter})")
                if self.pari.get(f"bnfcertify({candidate})") == 1:
                    self._bnf = candidate
                    break
            else:
                raise ArithmeticError("PARI did not certify full class and unit groups")
        return self._bnf

    def field_elements(self):
        previous_height = 0
        for height in _naturals():
            for divisor in range(1, height + 1):
                for coordinates in product(range(-height, height + 1), repeat=self.degree):
                    if max(divisor, *(abs(v) for v in coordinates)) <= previous_height:
                        continue
                    if math.gcd(divisor, *coordinates) == 1:
                        yield self.coerce([Fraction(c, divisor) for c in coordinates])
            previous_height = height

    def integral_elements(self):
        yield self.coerce(0)
        for height in _naturals():
            for row in product(range(-height, height + 1), repeat=self.degree):
                if max(map(abs, row)) == height:
                    yield sum((a * b for a, b in zip(row, self.integral_basis, strict=True)), self.coerce(0))

    def real_embeddings(self):
        count = self.pari.get(f"{self.nf}.sign[1]")
        for place in range(1, count + 1):
            def embed(value, place=place):
                return RealValue(self, place, self.coerce(value))
            yield embed

    def primes_above(self, p):
        if p not in self._primes:
            variable = self.pari.bind(f"idealprimedec({self.nf},{int(p)})")
            self._primes[p] = [(p, j, f"{variable}[{j}]")
                               for j in range(1, self.pari.get(f"#{variable}") + 1)]
        return self._primes[p]

    def prime_degrees(self):
        for p in _primes():
            for prime in self.primes_above(p):
                yield prime, p

    def bad_primes(self, roots):
        discriminant = self.coerce(2)
        for i, e in enumerate(roots):
            for f in roots[:i]:
                discriminant *= e - f
        rational = self.pari.get(f"abs(nfeltnorm({self.nf},{self.gp(discriminant)}))")
        primes = self.pari.get(f"Vec(factor({int(rational)})[,1])")
        return [prime for p in primes for prime in self.primes_above(p)
                if self.pari.get(f"nfeltval({self.nf},{self.gp(discriminant)},{prime[2]})") > 0]

    def square_classes(self, primes):
        key = tuple((p, j) for p, j, _ in primes)
        if key not in self._square_spaces:
            factors = [f"idealpow({self.nf},{ref},{'2*'+ref+'[3]+1' if p == 2 else '1'})"
                       for p, _, ref in primes]
            ideal = "1"
            for factor in factors:
                ideal = f"idealmul({self.nf},{ideal},{factor})"
            modulus = f"[{ideal},vector({self.nf}.sign[1],j,1)]"
            ray = self.pari.bind(f"bnrinit({self.certified_bnf()},{modulus},1)")
            invariants = self.pari.get(f"{ray}.cyc")
            generators = []
            for i, order in enumerate(invariants, 1):
                if order % 2:
                    continue
                subgroup = f"matdiagonal(vector(#{ray}.cyc,j,if(j=={i},2,1)))"
                poly = self.pari.bind(f"bnrclassfield({ray},{subgroup},1)")
                vector = self.vector_expression(f"polcoef({poly},1)^2-4*polcoef({poly},0)*polcoef({poly},2)")
                element = self.coerce(self.pari.get(vector))
                denom = math.lcm(*(Fraction(x).denominator for x in self.basis_coordinates(element)))
                generators.append(element * denom ** 2)
            representatives = [self.coerce(1)]
            for generator in generators:
                representatives += [value * generator for value in representatives]
            self._square_spaces[key] = tuple(representatives)
        return self._square_spaces[key]

    def quotient(self, prime, exponent):
        key = prime[:2] + (exponent,)
        if key not in self._quotients:
            ideal = self.pari.bind(f"idealhnf({self.nf},idealpow({self.nf},{prime[2]},{exponent}))")
            hnf = self.pari.get(f"vector({self.degree},i,Vec({ideal}[,i]))")
            # GP prints a vector of columns here, using Vec on each column.
            self._quotients[key] = LocalQuotient(self, hnf, None if exponent == 1 else self.quotient(prime, 1))
        return self._quotients[key]

    def local_square(self, prime, value):
        value = self.coerce(value)
        if not value:
            return True
        cache = self._local_squares.setdefault(prime, {})
        if value not in cache:
            cache[value] = bool(self.pari.get(
                f"nfislocalpower({self.nf},{prime[2]},{self.gp(value)},2)"))
        return cache[value]

    def local_class(self, prime, value):
        value = self.coerce(value)
        known, exact = self._local_classes.setdefault(prime, ([], {}))
        if value in exact:
            return exact[value]
        ratios = [value / representative for representative in known]
        if ratios:
            values = "[" + ",".join(self.gp(candidate) for candidate in ratios) + "]"
            answers = self.pari.get(f"vector({len(ratios)},j,nfislocalpower({self.nf},{prime[2]},{values}[j],2))")
            members = [j for j, result in enumerate(answers) if result]
        else:
            members = []
        if members:
            which = members[0]
        else:
            which = len(known)
            known.append(value)
        exact[value] = which
        return which

    def _local_sample_x(self, prime, roots):
        p, _, ref = prime
        e = self.pari.get(f"{ref}[3]")
        quotient = self.quotient(prime, 2 * e + 1 if p == 2 else 1)
        if e == 1:
            uniformizer = self.coerce(p)
        else:
            expression = f"nfbasistoalg({self.nf},{ref}[2])"
            uniformizer = self.coerce(self.pari.get(self.vector_expression(expression)))
        if not uniformizer or self.pari.get(f"nfeltval({self.nf},{self.gp(uniformizer)},{ref})") != 1:
            raise ArithmeticError("Expected a local uniformizer")
        units = [sum((coordinate * w for coordinate, w in zip(vector, self.integral_basis, strict=True)),
                     self.coerce(0)) for vector in quotient.units]
        for j in (0, 1, -1, 2, 3, 4, 5, 6, 7, -2):
            scale = uniformizer ** j
            for unit in units:
                for root in roots:
                    yield root + scale * unit
        yield from self.field_elements()

    def local_cover_image(self, prime, roots):
        """Enumerate all local Kummer classes using their exact group cardinality."""
        from itertools import chain

        roots = tuple(map(self.coerce, roots))
        key = prime, roots
        if key in self._local_images:
            return self._local_images[key]
        if len(set(roots)) != 3:
            raise ValueError("A local split curve needs three distinct roots")
        p, _, ref = prime
        exponent = self.pari.get(f"{ref}[3]*{ref}[4]") if p == 2 else 0
        target_size = 4 * (1 << exponent)
        unit = self.coerce(1)
        image = {(self.local_class(prime, unit),) * 2: None}

        def differences(x):
            values = [x - e for e in roots]
            for j, value in enumerate(values):
                if not value:
                    values[j] = values[(j + 1) % 3] * values[(j + 2) % 3]
                    return values
            return values if self.local_square(prime, values[0] * values[1] * values[2]) else None

        for x in chain(roots, self._local_sample_x(prime, roots)):
            data = differences(x)
            if data is not None:
                coordinate = tuple(self.local_class(prime, value) for value in data[:2])
                image.setdefault(coordinate, x)
                if len(image) == target_size:
                    self._local_images[key] = image
                    return image
        raise ArithmeticError("Local Kummer enumeration ended unexpectedly")

    def local_cover_member(self, prime, image, first, second):
        return (self.local_class(prime, first), self.local_class(prime, second)) in image

    def cover_soluble(self, prime, precision, coefficients):
        quotient = self.quotient(prime, precision)
        row = tuple(quotient.reduce(value) for value in coefficients)
        return quotient.cover_soluble(row)

    def good_reduction_count(self, prime, roots):
        e1, e2, e3 = roots
        a = [self.coerce(0), -(e1 + e2 + e3), self.coerce(0),
             e1 * e2 + e1 * e3 + e2 * e3, -e1 * e2 * e3]
        curve = "[" + ",".join(self.gp(value) for value in a) + "]"
        return self.pari.get(f"ellcard(ellinit({curve},{self.nf}),{prime[2]})")


class RealValue:
    """An exact ordered-field comparison at one specified real place."""

    def __init__(self, field, place, value):
        self.field, self.place, self.value = field, place, value

    def sign(self, other):
        if isinstance(other, RealValue):
            if other.field is not self.field or other.place != self.place:
                raise TypeError("Different real places")
            other = other.value
        difference = self.value - self.field.coerce(other)
        key = self.place, difference
        if key not in self.field._real_sign_cache:
            encoded = self.field.gp(difference)
            self.field._real_sign_cache[key] = self.field.pari.get(
                f"nfeltsign({self.field.nf},{encoded},{self.place})")
        return self.field._real_sign_cache[key]

    def __lt__(self, other):
        return self.sign(other) < 0

    def __le__(self, other):
        return self.sign(other) <= 0

    def __gt__(self, other):
        return self.sign(other) > 0

    def __ge__(self, other):
        return self.sign(other) >= 0


def _naturals():
    value = 1
    while True:
        yield value
        value += 1


def _primes():
    found = []
    for value in _naturals():
        if value > 1 and not any(value % p == 0 for p in found if p * p <= value):
            found.append(value)
            yield value


class LocalQuotient:
    """The finite ring O_K/P^n in the certified integral basis."""

    def __init__(self, field, columns, residue):
        self.field = field
        self.columns = columns
        self.residue = residue
        self.degree = field.degree
        self.widths = [column[i] for i, column in enumerate(columns)]
        self.one = self.reduce(field.coerce(1))
        self._multiplication = None
        self._squares = None
        self._scaled_squares = {}
        self._covers = {}

    def normal(self, coefficients):
        row = list(coefficients)
        for j in range(self.degree - 1, -1, -1):
            quotient, row[j] = divmod(row[j], self.widths[j])
            for i in range(j):
                row[i] -= quotient * self.columns[j][i]
        return tuple(row)

    @property
    def elements(self):
        return product(*(range(width) for width in self.widths))

    @property
    def units(self):
        residue = self.residue or self
        return (a for a in self.elements if any(residue.normal(a)))

    def reduce(self, field_element):
        return self.normal(self.field.integral_coordinates(field_element))

    def add(self, left, right):
        return self.normal(tuple(a + b for a, b in zip(left, right, strict=True)))

    def mul(self, left, right):
        if self._multiplication is None:
            self._multiplication = [[self.field.integral_coordinates(a * b)
                                     for b in self.field.integral_basis] for a in self.field.integral_basis]
        coordinates = [0] * self.degree
        for i, a in enumerate(left):
            for j, b in enumerate(right):
                if a and b:
                    for k, c in enumerate(self._multiplication[i][j]):
                        coordinates[k] += a * b * c
        return self.normal(coordinates)


    def cover_soluble(self, coefficients):
        """Decide the two homogeneous congruences using distinct square values."""
        if coefficients in self._covers:
            return self._covers[coefficients]
        if self._squares is None:
            residue = self.residue or self
            all_squares, nonunit_squares = set(), set()
            for value in self.elements:
                square = self.mul(value, value)
                all_squares.add(square)
                if not any(residue.normal(value)):
                    nonunit_squares.add(square)
            self._squares = nonunit_squares, {self.one}, all_squares

        def scaled(value, domain):
            key = value, domain
            if key not in self._scaled_squares:
                self._scaled_squares[key] = {self.mul(value, square) for square in self._squares[domain]}
            return self._scaled_squares[key]

        b1, b2, b3, d21, d31 = coefficients
        for pivot in range(4):
            domains = [0] * pivot + [1] + [2] * (3 - pivot)
            first = scaled(b1, domains[1])
            second = scaled(b2, domains[2])
            third = scaled(b3, domains[3])
            for z0 in self._squares[domains[0]]:
                shift2, shift3 = self.mul(d21, z0), self.mul(d31, z0)
                if any(self.add(one, shift2) in first and
                       self.normal(tuple(a + b - c for a, b, c in zip(one, shift2, shift3, strict=True))) in third
                       for one in second):
                    self._covers[coefficients] = True
                    return True
        self._covers[coefficients] = False
        return False
