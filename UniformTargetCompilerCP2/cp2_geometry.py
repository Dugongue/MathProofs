"""Simplicial geometry for the triple Whitehead attaching map into a fat wedge.

The two-factor triangulation is Bagchi and Datta's 16-vertex product
triangulation, and their Corollary 2 identifies its swap quotient with CP².
https://arxiv.org/abs/1004.3157
"""

from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations, product

from whitehead import INNER, OUTER, _disk, _sign


AXIS = tuple(combinations(range(4), 3))
_PAIR_ORBITS = (
    ((0, 0), (1, 1), (2, 2), (0, 1), (0, 2)),
    ((0, 0), (1, 1), (0, 1), (0, 3), (2, 3)),
    ((0, 0), (1, 1), (0, 3), (1, 3), (2, 3)),
    ((0, 0), (1, 1), (1, 0), (1, 3), (2, 0)),
    ((0, 0), (1, 1), (1, 3), (2, 0), (2, 3)),
)


@lru_cache(maxsize=1)
def _product_facets():
    return tuple(sorted({tuple(sorted((p[a], p[b]) if not swap else (p[b], p[a])
                                      for a, b in face))
                         for p in permutations(range(4)) if _sign(p) > 0
                         for swap in (False, True) for face in _PAIR_ORBITS}))


def _maximal_faces(facets):
    return [list(face) for face in sorted(set(facets))]


def cp2_model():
    """Return CP² facets, tetrahedral axis facets, and its vertex inclusion.

    The distinguished axis lies at unordered pairs {point, basepoint}.
    Its labels, including the basepoint 0, agree with the source sphere.
    """
    names = {v: i for i, v in enumerate(combinations_with_replacement(range(4), 2))}
    facets = _maximal_faces(tuple(sorted(names[tuple(sorted(v))] for v in face))
                            for face in _product_facets())
    return facets, [list(face) for face in AXIS], {v: v for v in range(4)}


def _fat_names():
    vertices = sorted((v for v in product(range(4), repeat=3) if 0 in v),
                      key=lambda v: (sum(a != 0 for a in v), _axis(v), v))
    return {v: i for i, v in enumerate(vertices)}


def _axis(vertex):
    return next((i for i, entry in enumerate(vertex) if entry), 0)


def _axis_point(axis, value):
    return tuple(value if i == axis else 0 for i in range(3))


def fat_wedge():
    """Return F facets, its multiplication vertex map, and three axis maps.

    Each axis map has domain 0,1,2,3. The axes share the image of 0 only.
    On each pair sheet, multiplication forgets the zero coordinate and
    descends through the two-point quotient. These formulas agree on axes.
    """
    f_names = _fat_names()
    t_names = {v: i for i, v in enumerate(combinations_with_replacement(range(4), 2))}
    result = []
    for missing in range(3):
        for face in _product_facets():
            points = [v[:missing] + (0,) + v[missing:] for v in face]
            result.append(tuple(sorted(f_names[v] for v in points)))
    multiply = {index: t_names[tuple(sorted(v)[1:])] for v, index in f_names.items()}
    axes = [{v: f_names[_axis_point(i, v)] for v in range(4)} for i in range(3)]
    return _maximal_faces(result), multiply, axes


@lru_cache(maxsize=None)
def _pair_cell(left, right):
    """Restrict the given product triangulation to a product of faces."""
    length = len(left) + len(right) - 1
    product_vertices = set(product(left, right))
    result = {tuple(v for v in face if v in product_vertices) for face in _product_facets()}
    return tuple(sorted(face for face in result if len(face) == length))


def _pulling_polytope(vertices, boundaries):
    """Pull a convex polytope with vertices specified by a bit mask.

    Boundary masks list the vertices on each supporting inequality. The
    inclusion-maximal proper intersections are exactly the facets of any
    current face. Pulling uses one global vertex order across all cells.
    """
    first = vertices & -vertices
    if first == vertices:
        yield (first.bit_length() - 1,)
        return
    faces = {vertices & face for face in boundaries}
    faces.discard(vertices)
    faces.discard(0)
    maximal = []
    for face in sorted(faces, key=int.bit_count, reverse=True):
        if not any(face & other == face for other in maximal):
            maximal.append(face)
    for face in maximal:
        if not face & first:
            for simplex in _pulling_polytope(face, boundaries):
                yield (first.bit_length() - 1, *simplex)


def _disk_image(v):
    return v if v in INNER else 0


def _pullback_cell(factors, missing):
    """Triangulate one boundary product cell over its image in a pair sheet."""
    points = tuple(product(*(sorted(face) for face in factors)))
    full = (1 << len(points)) - 1
    active = tuple(i for i in range(3) if i != missing)
    images = [tuple(_disk_image(v[i]) for i in active) for v in points]
    by_image = {}
    for i, point in enumerate(images):
        by_image[point] = by_image.get(point, 0) | (1 << i)
    pair_faces = tuple(tuple(sorted({v[i] for v in images})) for i in range(2))
    coordinate_boundary = [full ^ sum(1 << j for j, p in enumerate(points) if p[i] == v)
                           for i, face in enumerate(factors) for v in face]
    for simplex in _pair_cell(*pair_faces):
        vertex_mask = sum(by_image[v] for v in simplex)
        # A target barycentric coordinate vanishes exactly off that image.
        boundaries = coordinate_boundary + [full ^ by_image[v] for v in simplex]
        for pulling_face in _pulling_polytope(vertex_mask, boundaries):
            yield tuple(points[i] for i in pulling_face)


def _orientation(simplex, factors):
    """Degree of its coordinate chart in the oriented product cell."""
    coordinates = [(i, v) for i, face in enumerate(factors) for v in face[1:]]
    origin, *rest = simplex
    matrix = [[int(p[i] == v) - int(origin[i] == v) for p in rest] for i, v in coordinates]
    determinant = 0
    for order in permutations(range(len(coordinates))):
        term = _sign(order)
        for i, j in enumerate(order):
            term *= matrix[i][j]
        determinant += term
    return determinant


def triple_whitehead_block():
    """Return S⁵ facets, its vertex map to F, and an oriented boundary facet.

    The underlying sphere is the boundary of D²×D²×D². On each sector
    with one boundary factor it projects to the other two quotient spheres.
    Every pullback of a simplex of the two-factor triangulation is convex.
    Its vertices are original product vertices above the target simplex:
    lift the barycentric weights of a target point by distributing each
    coordinate independently in its fiber according to the source marginal.
    Thus these polytopes and global pulling give a common subdivision, also
    on overlaps of sectors, which map into a single axis without refinement.
    """
    triangles, edges = _disk()
    vertices = [v for v in product(sorted(INNER + OUTER), repeat=3) if any(a in OUTER for a in v)]
    names = {v: i for i, v in enumerate(vertices)}
    facets = set()
    chosen = None
    for missing in range(3):
        for cell in product(*(edges if i == missing else triangles for i in range(3))):
            for simplex in _pullback_cell(cell, missing):
                facet = tuple(names[v] for v in simplex)
                facets.add(facet)
                if chosen is None:
                    direction = _orientation(simplex, cell)
                    if not direction:
                        raise AssertionError("a maximal pullback simplex must have full dimension")
                    # Moving ∂ past any earlier disk has positive sign.
                    chosen = facet if direction > 0 else (facet[1], facet[0], *facet[2:])
    f_names = _fat_names()
    attaching = {i: f_names[tuple(_disk_image(a) for a in v)] for i, v in enumerate(vertices)}
    return _maximal_faces(facets), attaching, chosen
