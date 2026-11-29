"""Compile integer circuits to equations over a nonzero integral pairing.

The input tensor is B[output][left][right]. The output equations have
"terms" entries [left variable, right variable, integer coefficient] and
an integral output vector "rhs". The raw variables range over the two
original full lattices. Compilation applies when the center of the
rational adjoint ring has a residue factor Q. A separate entry point also
lifts circuit equations over any specified quotient of the integral center.

The integral adjoint ring is the algebra of pairs (L,R) with
B(Lu,v)=B(u,Rv), with product (L L', R' R). The program computes its
center after quotienting the radicals, and verifies an integral character
chi of that center which sends the unit to 1. Every candidate is found
among the integral eigenvalues of multiplication by the basis elements.
The elements b_i-chi(b_i)*1 generate its kernel as an ideal. Thus a
circuit over Z is satisfiable iff its gates can be evaluated in the
center with constrained outputs in that ideal.

A pair of frames satisfies B(E_i,F_j)=B(e_i,f_j). After passing to the
nondegenerate quotient, write their matrices A,D. The frame equalities
make A,D invertible over Q. Iteration of B(Au,Dv)=B(u,v), followed by a
fixed rational inverse to the injection u -> B(u,-), shows that a fixed
multiple of A^{-k} is integral for every k. Determinants force A to be
unimodular; the same proof applies to D. Changing to these frames
therefore gives exact adjoint and circuit equations on the quotient.
Every quotient vector can be lifted independently to the original lattice.
"""

from fractions import Fraction
from itertools import product

from sphere_cw import _parse


def _dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def _combine(a, x, b, y):
    return tuple(x * value + y * other for value, other in zip(a, b))


def _bezout(a, b):
    previous, current = abs(a), abs(b)
    x, next_x, y, next_y = 1, 0, 0, 1
    while current:
        q, remainder = divmod(previous, current)
        previous, current = current, remainder
        x, next_x = next_x, x - q * next_x
        y, next_y = next_y, y - q * next_y
    return previous, -x if a < 0 else x, -y if b < 0 else y


def _lattice_split(size, rows):
    """Return a complement and the exact integer kernel of the given rows."""
    basis = [tuple(int(i == j) for i in range(size)) for j in range(size)]
    complement = []
    for row in rows:
        nonzero = [(i, value) for i, column in enumerate(basis)
                   if (value := _dot(row, column))]
        if not nonzero:
            continue
        (pivot, leading), *others = nonzero
        for index, value in others:
            gcd, x, y = _bezout(leading, value)
            left, right = basis[pivot], basis[index]
            basis[pivot] = _combine(left, x, right, y)
            basis[index] = _combine(left, -value // gcd, right, leading // gcd)
            leading = gcd
        complement.append(basis.pop(pivot))
    return complement, basis


def _tensor(value):
    try:
        tensor = tuple(tuple(tuple(row) for row in matrix) for matrix in value)
        left, right = len(tensor[0]), len(tensor[0][0])
    except (IndexError, TypeError) as error:
        raise ValueError("expected a nonempty pairing tensor B[output][left][right]") from error
    if any(len(matrix) != left or any(len(row) != right for row in matrix)
           for matrix in tensor):
        raise ValueError("the pairing tensor must have consistent dimensions")
    if any(type(a) is not int for matrix in tensor for row in matrix for a in row):
        raise ValueError("pairing coefficients must be integers")
    if not any(a for matrix in tensor for row in matrix for a in row):
        raise ValueError("the pairing must be nonzero")
    return tensor


def _radicals(tensor):
    left, right = len(tensor[0]), len(tensor[0][0])
    left_basis, _ = _lattice_split(left, (column for matrix in tensor for column in zip(*matrix)))
    right_basis, _ = _lattice_split(right, (row for matrix in tensor for row in matrix))
    reduced = []
    for matrix in tensor:
        reduced.append(tuple(tuple(_dot(row_action, v) for v in right_basis)
                             for row_action in (tuple(_dot(u, col) for col in zip(*matrix))
                                                for u in left_basis)))
    return left_basis, right_basis, reduced


def _adjoint_basis(tensor, left, right):
    dimensions = left * left + right * right

    def rows():
        for matrix in tensor:
            for i, j in product(range(left), range(right)):
                row = [0] * dimensions
                for a in range(left):
                    row[a * left + i] = matrix[a][j]
                for b in range(right):
                    row[left * left + b * right + j] = -matrix[i][b]
                yield row

    return _lattice_split(dimensions, rows())[1]


def _multiply(a, b, size):
    return tuple(sum(a[i * size + k] * b[k * size + j] for k in range(size))
                 for i, j in product(range(size), repeat=2))


def _adjoint_product(a, b, left, right):
    split = left * left
    return _multiply(a[:split], b[:split], left) + _multiply(b[split:], a[split:], right)


def _center(adjoint, left, right):
    def rows():
        for fixed in adjoint:
            commutators = [_combine(_adjoint_product(a, fixed, left, right), 1,
                                   _adjoint_product(fixed, a, left, right), -1)
                           for a in adjoint]
            yield from zip(*commutators)

    _, coordinates = _lattice_split(len(adjoint), rows())
    return [tuple(_dot(coordinate, column) for column in zip(*adjoint))
            for coordinate in coordinates]


def _coordinate_solver(basis):
    """Return a rational left inverse to the independent basis columns."""
    size, ambient = len(basis), len(basis[0])
    matrix = [[Fraction(value) for value in column] +
              [Fraction(i == j) for j in range(ambient)]
              for i, column in enumerate(zip(*basis))]
    for column in range(size):
        pivot = next(i for i in range(column, ambient) if matrix[i][column])
        matrix[column], matrix[pivot] = matrix[pivot], matrix[column]
        row = matrix[column]
        matrix[column] = row = [value / row[column] for value in row]
        for i, other in enumerate(matrix):
            if i != column and (factor := other[column]):
                matrix[i] = [a - factor * b for a, b in zip(other, row)]
    inverse = [row[size:] for row in matrix[:size]]

    def coordinates(vector):
        result = tuple(_dot(row, vector) for row in inverse)
        if any(value.denominator != 1 for value in result):
            raise ArithmeticError("center vector did not have integral coordinates")
        return tuple(int(value) for value in result)

    return coordinates


def _characteristic(matrix, size):
    """Characteristic polynomial, in descending order, via Newton identities."""
    current = tuple(int(i == j) for i, j in product(range(size), repeat=2))
    coefficients = [1]
    for k in range(1, size + 1):
        multiplied = _multiply(matrix, current, size)
        trace = sum(multiplied[i * size + i] for i in range(size))
        coefficient, remainder = divmod(-trace, k)
        if remainder:
            raise ArithmeticError("nonintegral characteristic polynomial coefficient")
        coefficients.append(coefficient)
        current = tuple(value + (coefficient if i % (size + 1) == 0 else 0)
                        for i, value in enumerate(multiplied))
    return coefficients


def _remainder(dividend, divisor):
    dividend = list(dividend)
    while len(dividend) >= len(divisor):
        factor = dividend[0] / divisor[0]
        for index, coefficient in enumerate(divisor):
            dividend[index] -= factor * coefficient
        first = next((i for i, value in enumerate(dividend) if value), len(dividend))
        dividend = dividend[first:]
    return dividend


def _evaluate(polynomial, x):
    result = 0
    for coefficient in polynomial:
        result = result * x + coefficient
    return result


def _integer_roots(polynomial):
    """Use Sturm intervals with half-integer endpoints to find integral roots."""
    degree = len(polynomial) - 1
    if degree < 1:
        return []
    bound = 1 + max(map(abs, polynomial[1:]))
    first = list(map(Fraction, polynomial))
    second = [value * (degree - i) for i, value in enumerate(first[:-1])]
    sequence = [first, second]
    while remainder := _remainder(sequence[-2], sequence[-1]):
        sequence.append([-value for value in remainder])

    def variation(x):
        signs = [value > 0 for row in sequence if (value := _evaluate(row, x))]
        return sum(a != b for a, b in zip(signs, signs[1:]))

    half = Fraction(1, 2)
    work = [(-bound, bound, variation(-bound - half), variation(bound + half))]
    roots = []
    while work:
        left, right, before, after = work.pop()
        if before == after:
            continue
        if left == right:
            if _evaluate(polynomial, left) == 0:
                roots.append(left)
            continue
        middle = (left + right) // 2
        between = variation(middle + half)
        work.append((middle + 1, right, between, after))
        work.append((left, middle, before, between))
    return roots


def _rational_character(table, unit):
    size = len(unit)
    choices = []
    for row in table:
        coefficients = _characteristic(tuple(value for column in zip(*row) for value in column),
                                       size)
        roots = _integer_roots(coefficients)
        if not roots:
            return None
        choices.append(roots)
    for candidate in product(*choices):
        if _dot(candidate, unit) != 1:
            continue
        if all(_dot(candidate, table[i][j]) == a * b
               for i, a in enumerate(candidate) for j, b in enumerate(candidate)):
            return candidate
    return None


def analyze_pairing(B):
    """Compute the radical complements, center table, and a verified Q factor."""
    tensor = _tensor(B)
    left_basis, right_basis, reduced = _radicals(tensor)
    left, right = len(left_basis), len(right_basis)
    adjoint = _adjoint_basis(reduced, left, right)
    center = _center(adjoint, left, right)
    coordinates = _coordinate_solver(center)
    identity = tuple(int(i == j) for size in (left, right)
                     for i, j in product(range(size), repeat=2))
    unit = coordinates(identity)
    table = [[coordinates(_adjoint_product(a, b, left, right)) for b in center]
             for a in center]
    factor = _rational_character(table, unit)
    return {"left_basis": left_basis, "right_basis": right_basis, "tensor": reduced,
            "adjoint": adjoint, "center": center, "unit": unit, "table": table,
            "factor": factor}


def compile_circuit(B, circuit):
    """Return original-pairing equations for an integer circuit and a Q factor."""
    parsed = _parse(circuit)
    facts = analyze_pairing(B)
    factor = facts["factor"]
    if factor is None:
        raise ValueError("the adjoint center has no rational residue factor")
    ideal = [tuple(int(i == j) - value * unit for j, unit in enumerate(facts["unit"]))
             for i, value in enumerate(factor)]
    return _encode(facts, parsed, ideal, factor)


def compile_over_quotient(B, circuit, ideal_generators):
    """Lift a circuit over C/I, specifying generators of I in center basis coordinates.

    The coordinates use analyze_pairing(B)["center"]. An empty list gives C itself.
    """
    parsed = _parse(circuit)
    facts = analyze_pairing(B)
    ideal = [tuple(generator) for generator in ideal_generators]
    if any(len(generator) != len(facts["center"]) or
           any(type(value) is not int for value in generator) for generator in ideal):
        raise ValueError("each ideal generator must have integral center coordinates")
    return _encode(facts, parsed, ideal, None)


def _encode(facts, parsed, ideal_coordinates, factor):
    variables, gates, zero = parsed
    left, right, reduced = len(facts["left_basis"]), len(facts["right_basis"]), facts["tensor"]
    split = left * left
    frame_left, frame_right = ([f"e{i}" for i in range(left)], [f"f{j}" for j in range(right)])
    left_variables, right_variables = frame_left.copy(), frame_right.copy()
    equations = []
    zeros = [0] * len(reduced)
    coordinates = list(product(range(left), range(right)))
    ambient_coordinates = list(zip(*facts["center"]))
    ideal = [tuple(_dot(generator, column) for column in ambient_coordinates)
             for generator in ideal_coordinates if any(generator)]
    row_count = 0

    def equation(terms, rhs=zeros, rhs_basis=()):
        terms = [[a, b, n] for a, b, n in terms if n]
        equations.append({"terms": terms, "rhs": list(rhs), "rhs_basis": list(rhs_basis)})

    def frame_expansion(i, j, scale=1):
        return [(u, v, scale * a * b) for u, a in enumerate(facts["left_basis"][i])
                for v, b in enumerate(facts["right_basis"][j]) if scale * a * b]

    for i, j in coordinates:
        equation([(frame_left[i], frame_right[j], 1)], [matrix[i][j] for matrix in reduced],
                 frame_expansion(i, j))

    def element():
        nonlocal row_count
        u = [f"l{row_count}_{i}" for i in range(left)]
        v = [f"r{row_count}_{j}" for j in range(right)]
        row_count += 1
        left_variables.extend(u)
        right_variables.extend(v)
        for i, j in coordinates:
            equation([(u[i], frame_right[j], 1), (frame_left[i], v[j], -1)])
            for fixed in facts["adjoint"]:
                equation([(u[i], frame_right[b], fixed[split + b * right + j])
                          for b in range(right)] +
                         [(frame_left[a], v[j], -fixed[a * left + i]) for a in range(left)])
        return u, v

    wires = {name: element() for name in variables}
    for gate in gates:
        name, operation = gate["out"], gate["op"]
        u, _ = wires[name] = element()
        if operation == "const":
            for i, j in coordinates:
                equation([(u[i], frame_right[j], 1)],
                         [gate["value"] * matrix[i][j] for matrix in reduced],
                         frame_expansion(i, j, gate["value"]))
        else:
            a, b = (wires[gate[key]] for key in ("left", "right"))
            for i, j in coordinates:
                if operation == "add":
                    equation([(u[i], frame_right[j], 1), (a[0][i], frame_right[j], -1),
                              (b[0][i], frame_right[j], -1)])
                else:
                    equation([(u[i], frame_right[j], 1), (b[0][i], a[1][j], -1)])

    witnesses = []
    for name in zero:
        u, _ = wires[name]
        ring_elements = [element() for _ in ideal]
        witnesses.append(ring_elements)
        for i, j in coordinates:
            equation([(u[i], frame_right[j], 1)] +
                     [(w[0][i], frame_right[b], -kernel[split + b * right + j])
                      for w, kernel in zip(ring_elements, ideal) for b in range(right)])

    return {"left_variables": left_variables, "right_variables": right_variables,
            "equations": equations, "factor": None if factor is None else list(factor), "wires": wires,
            "frame": (frame_left, frame_right), "ideal_witnesses": witnesses}