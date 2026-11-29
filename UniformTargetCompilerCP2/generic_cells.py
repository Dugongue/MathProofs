"""Finite products, subdivisions and signed degree maps for extension reductions."""

from functools import lru_cache
from itertools import combinations, permutations, product


def maximal(facets):
    """Deduplicate and remove contained facets using vertex incidence."""
    present = []
    by_size = {}
    for row in facets:
        if row:
            face = tuple(sorted(set(row)))
            by_size.setdefault(len(face), set()).add(face)
    incidence = {}
    for size in sorted(by_size, reverse=True):
        group = []
        for face in by_size[size]:
            over = min((incidence.get(v, ()) for v in face), key=len)
            if not (existing := frozenset(face)) or any(existing <= larger for larger in over):
                continue
            group.append((face, existing))
        for face, existing in group:
            present.append(face)
            for v in face:
                incidence.setdefault(v, []).append(existing)
    return sorted(present)


def sphere(dimension):
    return list(combinations(range(dimension + 2), dimension + 1))


@lru_cache(maxsize=None)
def _staircases(lengths):
    if not any(lengths):
        return ((tuple(0 for _ in lengths),),)
    result = []
    for axis, count in enumerate(lengths):
        if count:
            lower = list(lengths)
            lower[axis] -= 1
            for prefix in _staircases(tuple(lower)):
                result.append(prefix + (lengths,))
    return tuple(result)


def product_facets(factors):
    for faces in product(*factors):
        for path in _staircases(tuple(len(face) - 1 for face in faces)):
            yield tuple(tuple(face[i] for face, i in zip(faces, point, strict=True)) for point in path)


def fat_wedge(factors):
    basepoints = tuple((0,) for _ in factors)
    facets = set()
    for omitted in range(len(factors)):
        slices = [basepoints[i:i + 1] if i == omitted else factor
                  for i, factor in enumerate(factors)]
        facets.update(tuple(sorted(face)) for face in product_facets(slices))
    vertices = sorted({point for face in facets for point in face})
    names = {point: i for i, point in enumerate(vertices)}
    return [tuple(names[point] for point in face) for face in sorted(facets)], names


def vertices(facets):
    return sorted({v for face in facets for v in face})


def subdivision(facets, names=None):
    """A shared, face-inclusion barycentric subdivision."""
    if names is None:
        names = {}
    flags = set()
    for facet in facets:
        for order in permutations(facet):
            chain = []
            for k in range(1, len(order) + 1):
                face = tuple(sorted(order[:k]))
                chain.append(names.setdefault(face, len(names)))
            flags.add(tuple(sorted(chain)))
    return sorted(flags), names


def subdivide_map(source, mapping, target_names):
    """Domain and target face codes from the corresponding subdivisions."""
    facets, names = subdivision(source)
    lifted = {i: target_names[tuple(sorted({mapping[v] for v in face}))]
              for face, i in names.items()}
    return facets, lifted


def _shell(outer, inner):
    dim = len(outer) - 1
    for boundary in combinations(range(dim + 1), dim):
        left = tuple(outer[i] for i in boundary)
        right = tuple(inner[i] for i in boundary)
        for cut in range(dim):
            yield left[:cut + 1] + right[cut:]


def product_attaching(degrees, target_names, summand_maps):
    """Represent the top attaching map of a product of standard spheres.

    Each slot is a simplex disk with an inner simplex and a prism collar.
    The disk quotient collapses its outer boundary and has absolute degree
    one. Product staircases make the induced boundary map simplicial.
    """
    balls, boundaries, images = [], [], []
    for dim, summand in zip(degrees, summand_maps, strict=True):
        outer = tuple(range(dim + 1))
        inner = tuple(range(dim + 1, 2 * dim + 2))
        balls.append([inner, *_shell(outer, inner)])
        boundaries.append(list(combinations(outer, dim)))
        images.append({**dict.fromkeys(outer, 0),
                       **{v: summand[i + 1] for i, v in enumerate(inner)}})
    points_on_boundary = sorted(
        {point for k in range(len(degrees))
         for face in product_facets([boundaries[i] if i == k else ball
                                     for i, ball in enumerate(balls)])
         for point in face})
    names = {point: i for i, point in enumerate(points_on_boundary)}
    faces = {tuple(names[p] for p in face) for k in range(len(degrees))
             for face in product_facets([boundaries[i] if i == k else ball
                                         for i, ball in enumerate(balls)])}
    mapping = {i: target_names[tuple(image[v] for image, v in zip(images, point, strict=True))]
               for point, i in names.items()}
    facets = sorted(faces)
    return facets, mapping, facets[0]


def degree_cylinder_data(dim, degree, other=1):
    """Give a sphere with maps of the two prescribed degrees to a standard sphere."""
    if min(degree, other) < 1:
        raise ValueError("Expected a positive degree")
    faces = {f: (-1) ** next(v for v in range(dim + 2) if v not in f) for f in sphere(dim)}
    identity = {v: v for v in range(dim + 2)}
    # First create at least degree oriented facets. The eventual selected
    # disks may meet on their exterior boundaries only.
    next_v = dim + 2
    while len(faces) < max(degree, other):
        old = min(faces)
        sign = faces.pop(old)
        identity[next_v] = identity[old[-1]]
        for j in range(dim + 1):
            face = tuple(v for v in old if v != old[j]) + (next_v,)
            faces[face] = sign * (-1) ** (dim - j)
        next_v += 1

    into_degree = dict.fromkeys(identity, 0)
    into_other = dict.fromkeys(identity, 0)
    outer_faces = list(sorted(faces)[:max(degree, other)])
    # [1,...,dim+1] occurs in boundary Δ^(dim+1) with positive orientation.
    for index, old in enumerate(outer_faces):
        sign = faces.pop(old)
        inner = tuple(range(next_v, next_v + dim + 1))
        next_v += len(inner)
        image = list(range(1, dim + 2))
        if sign < 0:
            image[0], image[1] = image[1], image[0]
        identity.update((v, identity[w]) for v, w in zip(inner, old, strict=True))
        if index < degree:
            into_degree.update(zip(inner, image, strict=True))
        else:
            into_degree.update(dict.fromkeys(inner, 0))
        if index < other:
            into_other.update(zip(inner, image, strict=True))
        else:
            into_other.update(dict.fromkeys(inner, 0))
        for face in _shell(old, inner):
            faces[tuple(sorted(face))] = 0
        faces[inner] = 0
    return sorted(faces), identity if other == 1 else into_other, into_degree
