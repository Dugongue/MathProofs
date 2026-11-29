"""Transport the CP² reduction across the published 15-move CP10–CP9 sequence."""

from collections import Counter
from functools import lru_cache
from itertools import combinations

from cp2_geometry import cp2_model
from sphere_facets import _mapping_cylinder, _maximal


# Bagchi and Datta, proof of Theorem 3, moves (i)–(xv).
# The vertices are x_ij in lexicographic order on 1 <= i <= j <= 4.
MOVES = (
    ((4, 7, 9), (5, 6, 8)),
    ((0, 7, 9), (2, 3, 8)),
    ((0, 4, 9), (1, 3, 6)),
    ((3, 7, 9), (1, 2, 8)),
    ((4, 8, 9), (2, 5, 6)),
    ((5, 7, 9), (1, 6, 8)),
    ((1, 4, 9), (2, 3, 6)),
    ((7, 9), (1, 2, 6, 8)),
    ((4, 9), (2, 3, 5, 6)),
    ((0, 6, 9), (1, 3, 5)),
    ((0, 2, 9), (3, 5, 8)),
    ((0, 9), (1, 3, 5, 8)),
    ((3, 6, 9), (1, 2, 5)),
    ((3, 9), (1, 2, 5, 8)),
    ((9,), (1, 2, 5, 6, 8)),
)


def _replace(facets, a, b):
    """Check a bistellar move and return the new facets and common subdivision."""
    a, b = frozenset(a), frozenset(b)
    if a & b or len(a) + len(b) != 6 or any(b <= face for face in facets):
        raise ValueError("Invalid proposed bistellar move")
    star = {face for face in facets if a <= face}
    expected = {a | (b - {v}) for v in b}
    if star != expected:
        raise ValueError("The published bistellar move failed its link test")
    exterior = facets - star
    after = exterior | {b | (a - {v}) for v in a}
    stellar = 10  # all published vertices have labels below 10
    common = exterior | {(face - {v}) | {stellar} for face in star for v in a}
    new_common = exterior | {(face - {v}) | {stellar}
                             for face in after - exterior for v in b}
    if common != new_common:
        raise ArithmeticError("The two stellar subdivisions differ")
    return after, common


@lru_cache(maxsize=1)
def layers():
    current = {frozenset(face) for face in cp2_model()[0]}
    output = [current]
    for a, b in MOVES:
        current, common = _replace(current, a, b)
        output.extend((common, current))
    return output


def _vertices(facets):
    return sorted(set().union(*facets))


def _isomorphism(source, target):
    """Return a deterministic vertex isomorphism, with partial-facet pruning."""
    source_vertices = _vertices(source)
    target_vertices = _vertices(target)
    if len(source_vertices) != len(target_vertices) or len(source) != len(target):
        return None
    incidence = {v: [face for face in source if v in face] for v in source_vertices}
    valence = Counter(v for face in target for v in face)
    subsets = {frozenset(part) for face in target for size in range(len(face) + 1)
               for part in combinations(face, size)}
    choices = {v: [w for w in target_vertices if valence[w] == len(incidence[v])]
               for v in source_vertices}
    order = sorted(source_vertices, key=lambda v: (len(choices[v]), -len(incidence[v]), v))
    mapping = {}
    used = set()

    def search(depth):
        if depth == len(order):
            return dict(mapping)
        v = order[depth]
        for w in choices[v]:
            if w in used:
                continue
            mapping[v] = w
            if all(frozenset(mapping[x] for x in face if x in mapping) in subsets
                   for face in incidence[v]):
                used.add(w)
                found = search(depth + 1)
                if found is not None:
                    return found
                used.remove(w)
            del mapping[v]
        return None

    return search(0)


def recognize_cp2(target):
    """Recognize either of the two explicit CP² triangulations up to relabeling."""
    if sorted(map(len, target)) not in ([5] * 36, [5] * 48):
        return None
    kind = "cp9" if len(target) == 36 else "cp10"
    source = layers()[-1 if kind == "cp9" else 0]
    mapping = _isomorphism(source, {frozenset(face) for face in target})
    return None if mapping is None else {"kind": kind, "map": sorted(mapping.items())}


def telescope(certificate):
    """Return facets of the transport bridge and its new prescribed end."""
    if certificate["kind"] != "cp9":
        raise ValueError("The bistellar telescope is only needed for CP9")
    extent = 0
    named = []
    for faces in layers():
        vertices = _vertices(faces)
        named.append({v: index for index, v in enumerate(vertices, extent)})
        extent += len(vertices)

    output = []
    for complex_, names in zip(layers(), named, strict=True):
        output.extend([names[v] for v in face] for face in complex_)
    for k, (a, b) in enumerate(MOVES):
        middle = 2 * k + 1
        refinement = layers()[middle]
        for end, stellar_face in ((middle - 1, a), (middle + 1, b)):
            projection = {v: named[end][min(stellar_face) if v == 10 else v]
                          for v in named[middle]}
            output.extend(_mapping_cylinder(refinement, named[middle], projection))
    last = named[-1]
    target_map = dict(certificate["map"])
    boundary = sorted(sorted(last[v] for v in face) for face in layers()[-1])
    return _maximal(output), boundary, sorted((name, target_map[v]) for v, name in last.items()), extent
