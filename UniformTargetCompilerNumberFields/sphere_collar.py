"""Attach a prescribed triangulated sphere to the tetrahedral hard-instance rim."""

from sphere_facets import _mapping_cylinder, _maximal


def _top_sphere(P, oriented_triangle, first_vertex):
    """Insert an inner triangle, with q to P and p to the tetrahedral sphere."""
    a, b, c = oriented_triangle
    selected = tuple(sorted(oriented_triangle))
    faces = {tuple(sorted(face)) for face in P}
    if selected not in faces:
        raise ValueError("the oriented triangle must be a facet of P")
    if any(len(face) != 3 or len(set(face)) != 3 for face in faces):
        raise ValueError("P must have triangular facets")

    original = sorted({vertex for face in faces for vertex in face})
    renamed = {vertex: first_vertex + k for k, vertex in enumerate(original)}
    next_vertex = first_vertex + len(original)
    inner = {vertex: next_vertex + k for k, vertex in enumerate(oriented_triangle)}
    facets = [tuple(renamed[v] for v in face) for face in faces if face != selected]
    for v, w in ((a, b), (b, c), (c, a)):
        facets.append((renamed[v], renamed[w], inner[w]))
        facets.append((renamed[v], inner[w], inner[v]))
    facets.append(tuple(inner.values()))

    q = {new: old for old, new in renamed.items()}
    q.update({new: old for old, new in inner.items()})
    p = dict.fromkeys(renamed.values(), 0)
    p.update({new: k for k, new in enumerate(inner.values(), start=1)})
    return sorted(sorted(face) for face in facets), q, p


def collar(P, inclusion, oriented_triangle, first_vertex):
    """Return extra X facets, new A facets, and vertex pairs for the new f.

    P is a triangulated 2-sphere, and inclusion is a simplicial map given by a
    dictionary or vertex pairs. The supplied triangle order fixes the sign of
    the map to the tetrahedral sphere: its inner copy maps to (1, 2, 3).
    The old X must contain the tetrahedral sphere on (0, 1, 2, 3), with all
    its vertices below first_vertex. Drop old standalone rim facets when
    merging the output, since each becomes a face of an extra facet.
    """
    if type(first_vertex) is not int or first_vertex < 4:
        raise ValueError("first_vertex must be an integer at least 4")
    if len(oriented_triangle) != 3 or len(set(oriented_triangle)) != 3:
        raise ValueError("the oriented triangle must have three distinct vertices")
    facets, q, p = _top_sphere(P, oriented_triangle, first_vertex)
    inclusion = dict(inclusion)
    if not set(q.values()) <= inclusion.keys():
        raise ValueError("inclusion needs an image for every vertex of P")

    cylinder = _mapping_cylinder(facets, {v: v for v in p}, p)
    extra = _maximal(cylinder)
    prescribed = [[v, inclusion[q[v]]] for v in sorted(q)]
    return extra, facets, prescribed
