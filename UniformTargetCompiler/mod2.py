"""Detect and verify a mod-2 homology obstruction to extending a simplicial map.

The certificate gives a (q+1)-chain c in X with boundary z in A, and a
q-cochain on Y which annihilates boundaries and takes value 1 on f_*z.
An extension would factor the map on homology through X, where z bounds.
A result of None leaves other extension obstructions undecided.
"""

from itertools import combinations


def _face(vertices):
    if not vertices or any(type(vertex) is not int or vertex < 0 for vertex in vertices):
        raise ValueError("simplices must be nonempty lists of natural-number vertices")
    face = tuple(sorted(vertices))
    if len(set(face)) != len(face):
        raise ValueError("a simplex repeats a vertex")
    return face


def _contained(face, facets):
    vertices = set(face)
    return any(vertices <= facet for facet in facets)


def _prepare(y, x, a, f):
    y, x, a = [tuple(frozenset(_face(face)) for face in complex_) for complex_ in (y, x, a)]
    if any(not _contained(face, x) for face in a):
        raise ValueError("A must be a subcomplex of X")
    mapping = {}
    for source, target in f:
        if (type(source) is not int or source < 0 or type(target) is not int
                or target < 0 or source in mapping):
            raise ValueError("f must assign a single natural-number target to each source")
        mapping[source] = target
    if mapping.keys() != set().union(*a):
        raise ValueError("f must be defined on exactly the vertices of A")
    if any(not _contained((mapping[vertex] for vertex in face), y) for face in a):
        raise ValueError("f must send simplices of A into simplices of Y")
    return y, x, a, mapping


def _simplices(facets, size):
    return sorted({face for facet in facets for face in combinations(sorted(facet), size)})


def _boundary(simplex):
    for index in range(len(simplex)):
        yield simplex[:index] + simplex[index + 1:]


def _push(face, mapping):
    image = tuple(sorted({mapping[vertex] for vertex in face}))
    return image if len(image) == len(face) else None


def _bits(vector):
    while vector:
        bit = vector & -vector
        yield bit.bit_length() - 1
        vector ^= bit


def _reduce(vector, basis):
    while vector:
        pivot = vector & -vector
        if pivot not in basis:
            break
        vector ^= basis[pivot]
    return vector


def _target_boundaries(facets, degree, positions):
    basis = {}
    for face in _simplices(facets, degree + 2):
        column = sum(positions[row] for row in _boundary(face))
        remainder = _reduce(column, basis)
        if remainder:
            basis[remainder & -remainder] = remainder
    return basis


def _separating_cochain(remainder, basis):
    pivot = remainder & -remainder
    mask = pivot
    # Rows with a larger pivot pair to zero. Set earlier pivot evaluations
    # in reverse order so that all remaining boundary rows also pair to zero.
    for key in sorted((key for key in basis if key < pivot), reverse=True):
        if (basis[key] & mask).bit_count() % 2:
            mask |= key
    return mask


def obstruction(y, x, a, f):
    """Return a JSON certificate or None for natural-labeled facets and map pairs."""
    y, x, a, mapping = _prepare(y, x, a, f)
    max_degree = min(max(map(len, a), default=0) - 1,
                     max(map(len, x), default=0) - 2,
                     max(map(len, y), default=0) - 1)
    for degree in range(max_degree + 1):
        a_faces = set(_simplices(a, degree + 1))
        outside = {face: 1 << index for index, face in
                   enumerate(face for face in _simplices(x, degree + 1) if face not in a_faces)}
        y_faces = _simplices(y, degree + 1)
        y_positions = {face: 1 << index for index, face in enumerate(y_faces)}
        pushed_faces = {face: y_positions.get(_push(face, mapping), 0) for face in a_faces}
        boundaries = _target_boundaries(y, degree, y_positions)
        x_faces = _simplices(x, degree + 2)
        relative_basis = {}
        for index, face in enumerate(x_faces):
            column = 0
            pushed = 0
            for row in _boundary(face):
                column ^= outside.get(row, 0)
                pushed ^= pushed_faces.get(row, 0)
            chain = 1 << index
            while column:
                pivot = column & -column
                if pivot not in relative_basis:
                    relative_basis[pivot] = column, chain, pushed
                    break
                row, row_chain, row_pushed = relative_basis[pivot]
                column ^= row
                chain ^= row_chain
                pushed ^= row_pushed
            if column:
                continue
            remainder = _reduce(pushed, boundaries)
            if remainder:
                cochain = _separating_cochain(remainder, boundaries)
                return {"degree": degree,
                        "chain": [list(x_faces[j]) for j in _bits(chain)],
                        "cochain": [list(y_faces[j]) for j in _bits(cochain)]}
    return None


def _support(value, size, facets):
    if not isinstance(value, list) or not value:
        raise ValueError("certificate support must be a nonempty list of simplices")
    support = set()
    for row in value:
        if not isinstance(row, list) or len(row) != size:
            raise ValueError("certificate simplex has the wrong dimension")
        face = _face(row)
        if face in support or not _contained(face, facets):
            raise ValueError("certificate support must list distinct simplices in the complex")
        support.add(face)
    return support


def verify_certificate(y, x, a, f, certificate):
    """Check certificate incidence and parity without repeating Gaussian elimination."""
    try:
        y, x, a, mapping = _prepare(y, x, a, f)
        if not isinstance(certificate, dict):
            return False
        degree = certificate["degree"]
        if type(degree) is not int or degree < 0:
            return False
        chain = _support(certificate["chain"], degree + 2, x)
        cochain = _support(certificate["cochain"], degree + 1, y)
    except (KeyError, TypeError, ValueError):
        return False
    boundary = set()
    for face in chain:
        boundary.symmetric_difference_update(_boundary(face))
    if any(not _contained(face, a) for face in boundary):
        return False
    if any(sum(row in cochain for row in _boundary(face)) % 2
           for face in _simplices(y, degree + 2)):
        return False
    return sum(_push(face, mapping) in cochain for face in boundary) % 2 == 1