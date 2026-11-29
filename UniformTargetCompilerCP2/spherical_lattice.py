"""Certify the integral image lattice of spherical cohomology evaluation.

Inputs are Y (natural-labeled facets), j >= 2, and integral cocycles as sparse
dictionaries on increasing j-simplices. On a simply connected finite Y the
search terminates if their evaluation map is rationally onto. When that map
has torsion kernel, the returned basis is for the free quotient of pi_j(Y).

Representatives are simplicial maps on subdivided standard spheres. Each
basis map is an integer linear combination of these representatives,
realized by oriented pinch and degree maps. An optional finite Kan probe
certifies the upper bound by matching the cocycles modulo one fixed modulus.
Integral cycles give a faster upper certificate when that bound is sharp.
"""

from itertools import combinations, product
from math import prod

from finite_kan import _simplex_maps, is_kan_coskeleton, subdivision, truncated_candidates
from positive import _subdivide
from spherical_class import _bezout, _parity, _simplicial_maps


def _faces(facets, cardinality):
    return sorted({face for facet in facets for face in combinations(facet, cardinality)})


def _facets(Y):
    target = sorted({tuple(sorted(face)) for face in Y})
    if not target or any(not face or len(face) != len(set(face)) or
                         any(type(v) is not int or v < 0 for v in face) for face in target):
        raise ValueError("expected a nonempty natural-labeled complex")
    return target


def _check_cocycles(target, j, cocycles):
    if type(j) is not int or j < 2:
        raise ValueError("the sphere dimension must be at least two")
    faces = set(_faces(target, j + 1))
    higher = _faces(target, j + 2)
    for cocycle in cocycles:
        if any(face not in faces or type(value) is not int for face, value in cocycle.items()):
            raise ValueError("cocycles must use increasing target faces and integer values")
        if any(sum((-1) ** i * cocycle.get(face[:i] + face[i + 1:], 0)
                   for i in range(j + 2)) for face in higher):
            raise ValueError("a supplied cochain is not a cocycle")


def _combine(a, x, b, y):
    return tuple(x * i + y * k for i, k in zip(a, b))


def _triangularize(vectors, rank, track):
    """Apply integer unimodular operations to the columns."""

    columns = [tuple(v) + (tuple(int(i == k) for k in range(len(vectors))) if track else ())
               for i, v in enumerate(vectors)]
    pos = 0
    for row in range(rank):
        pivot = next((i for i in range(pos, len(columns)) if columns[i][row]), None)
        if pivot is None:
            continue
        columns[pos], columns[pivot] = columns[pivot], columns[pos]
        for i in range(pos + 1, len(columns)):
            a, b = columns[pos][row], columns[i][row]
            if b:
                g, x, y = _bezout(a, b)
                left, right = columns[pos], columns[i]
                columns[pos] = _combine(left, x, right, y)
                columns[i] = _combine(left, -b // g, right, a // g)
        if columns[pos][row] < 0:
            columns[pos] = tuple(-x for x in columns[pos])
        pos += 1
    return columns, pos


def _basis(vectors, rank, track=False):
    columns, size = _triangularize(vectors, rank, track)
    return columns[:size]


def _homology_upper(target, j, cocycles):
    """Evaluate every integral cycle to bound the spherical lattice from above."""
    faces = _faces(target, j + 1)
    positions = {face: i for i, face in enumerate(_faces(target, j))}
    boundary = []
    for face in faces:
        column = [0] * len(positions)
        for i in range(j + 1):
            column[positions[face[:i] + face[i + 1:]]] = (-1) ** i
        boundary.append(column)
    columns, pivot_count = _triangularize(boundary, len(positions), True)
    values = []
    for column in columns[pivot_count:]:
        coordinates = column[len(positions):]
        values.append(tuple(sum(a * c.get(face, 0) for a, face in zip(coordinates, faces))
                            for c in cocycles))
    return _basis(values, len(cocycles))


def _contains(basis, value):
    remainder = list(value)
    for column in basis:
        pivot = next(i for i, x in enumerate(column[:len(remainder)]) if x)
        quotient, extra = divmod(remainder[pivot], column[pivot])
        if extra:
            return False
        for i, coordinate in enumerate(column[:len(remainder)]):
            remainder[i] -= quotient * coordinate
    return not any(remainder)


def _index(basis):
    return prod(column[i] for i, column in enumerate(basis))


def _sphere(j, stage):
    facets = list(combinations(range(j + 2), j + 1))
    for _ in range(stage):
        facets = _subdivide(facets, {})
    return facets


def _orientation(facets):
    incidence = {}
    neighbors = {face: [] for face in facets}
    for face in facets:
        for i in range(len(face)):
            ridge = face[:i] + face[i + 1:]
            sign = (-1) ** i
            if ridge in incidence:
                other, other_sign = incidence[ridge]
                neighbors[face].append((other, -sign * other_sign))
                neighbors[other].append((face, -sign * other_sign))
            else:
                incidence[ridge] = face, sign
    first = facets[0]
    orientations = {first: 1}
    pending = [first]
    while pending:
        face = pending.pop()
        for neighbor, flip in neighbors[face]:
            if neighbor not in orientations:
                orientations[neighbor] = flip * orientations[face]
                pending.append(neighbor)
    return orientations


def _evaluate(mapping, orientations, cocycles):
    values = [0] * len(cocycles)
    for facet, sign in orientations.items():
        image = tuple(mapping[v] for v in facet)
        ordered = tuple(sorted(image))
        if len(set(image)) == len(image):
            coefficient = sign * _parity(image)
            for i, cocycle in enumerate(cocycles):
                values[i] += coefficient * cocycle.get(ordered, 0)
    return tuple(values)


def _positive_maps(target, j, cocycles):
    facets, stage = _sphere(j, 0), 0
    while True:
        orientations = _orientation(facets)
        for mapping in _simplicial_maps(facets, target):
            values = _evaluate(mapping, orientations, cocycles)
            if any(values):
                yield values, {"stage": stage, "facets": facets, "map": mapping,
                               "orientation": facets[0]}
            else:
                yield None
        facets = _subdivide(facets, {})
        stage += 1


def _mod_columns(rank, modulus):
    return [tuple(modulus if i == k else 0 for i in range(rank)) for k in range(rank)]


def _sd_data(target, j, cocycles, modulus):
    layers = subdivision(target, j + 1)
    faces = layers[j] if j < len(layers) else ()
    lower = layers[j - 1] if j - 1 < len(layers) else ()
    positions = {face: i for i, face in enumerate(lower)}
    columns = [[0] * len(faces) for _ in lower]
    pullbacks = [[] for _ in cocycles]
    for index, face in enumerate(faces):
        for i in range(j + 1):
            columns[positions[face[:i] + face[i + 1:]]][index] += (-1) ** i
        image = tuple(max(vertex) for vertex in face)
        for cocycle, pullback in zip(cocycles, pullbacks):
            value = cocycle.get(image, 0) if len(set(image)) == len(image) else 0
            pullback.append(value % modulus)
    bounds = _basis(columns + _mod_columns(len(faces), modulus), len(faces))
    return layers, faces, pullbacks, bounds


def _normalized(candidate, j, cochain):
    degenerate = {value for row in candidate.degeneracies[j - 1] for value in row}
    return (len(cochain) == candidate.sizes[j]
            and not any(cochain[value] for value in degenerate))


def _is_cocycle(candidate, j, cochain, modulus):
    return _normalized(candidate, j, cochain) and all(
        sum((-1) ** i * cochain[candidate.faces[j + 1][i][q]]
            for i in range(j + 2)) % modulus == 0
        for q in range(candidate.sizes[j + 1])
    )


def _cochains(candidate, j, modulus):
    degenerate = {value for row in candidate.degeneracies[j - 1] for value in row}
    support = [q for q in range(candidate.sizes[j]) if q not in degenerate]
    for values in product(range(modulus), repeat=len(support)):
        cochain = [0] * candidate.sizes[j]
        for q, value in zip(support, values):
            cochain[q] = value
        if _is_cocycle(candidate, j, cochain, modulus):
            yield tuple(cochain)


def _upper_basis(candidate, j, modulus, image, cochains, base_vertex):
    point = image[(frozenset({base_vertex}),)]
    for degree in range(j - 1):
        point = candidate.degeneracies[degree][0][point]
    loops = [q for q in range(candidate.sizes[j])
             if all(row[q] == point for row in candidate.faces[j])]
    residues = [tuple(cochain[q] for cochain in cochains) for q in loops]
    return _basis(_mod_columns(len(cochains), modulus) + residues, len(cochains))


def _upper_probes(target, j, cocycles, modulus):
    layers, faces, pullbacks, bounds = _sd_data(target, j, cocycles, modulus)
    base_vertex = min(v for face in target for v in face)
    for candidate in truncated_candidates(j + 1):
        yield None
        if not candidate.sizes[0] or not is_kan_coskeleton(candidate):
            continue
        choices = tuple(_cochains(candidate, j, modulus))
        for image in _simplex_maps(layers, candidate):
            yield None
            compatible = [[] for _ in cocycles]
            for cochain in choices:
                values = tuple(cochain[image[face]] for face in faces)
                for different, known in zip(compatible, pullbacks):
                    residual = tuple(a - b for a, b in zip(known, values))
                    if _contains(bounds, residual):
                        different.append(cochain)
            for cochains in product(*compatible):
                upper = _upper_basis(candidate, j, modulus, image, cochains, base_vertex)
                yield upper, {"candidate": candidate, "image": image,
                              "cochains": cochains}


def extract_lattice(Y, j, integral_cocycles):
    """Return exact basis columns and their realization by integer map combinations."""
    target = _facets(Y)
    cocycles = tuple(integral_cocycles)
    _check_cocycles(target, j, cocycles)
    rank = len(cocycles)
    if rank == 0:
        return {"basis": [], "representatives": [], "combinations": [],
                "modulus": 1, "probe": None}
    vectors, representatives, lower = [], [], []

    def add_positive(candidate):
        if candidate is not None:
            value, representative = candidate
            if not _contains(lower, value):
                vectors.append(value)
                representatives.append(representative)
                return _basis(vectors, rank)
        return lower

    def result(modulus, probe):
        tracked = _basis(vectors, rank, track=True)
        return {"basis": [column[:rank] for column in tracked],
                "representatives": representatives,
                "combinations": [column[rank:] for column in tracked],
                "modulus": modulus, "probe": probe}

    positive = _positive_maps(target, j, cocycles)
    while len(lower) < rank:
        lower = add_positive(next(positive))
    modulus = _index(lower)
    if modulus == 1:
        return result(1, None)

    homology = _homology_upper(target, j, cocycles)
    negative = _upper_probes(target, j, cocycles, modulus)
    # Ordinary homology bounds the image before any finite Kan searches.
    # A single upper probe of the true image exists, so intersections
    # among the various bounds are unnecessary.
    upper_index, witness = _index(homology), {"kind": "homology"}
    while _index(lower) != upper_index:
        lower = add_positive(next(positive))
        if _index(lower) == upper_index:
            break
        check = next(negative)
        if check is not None:
            upper, probe = check
            index = _index(upper)
            if index > upper_index:
                upper_index, witness = index, probe
    return result(modulus, witness)


def verify_lattice(Y, j, integral_cocycles, result):
    """Check the positive representatives and their finite upper-lattice certificate."""
    try:
        target = _facets(Y)
        cocycles = tuple(integral_cocycles)
        _check_cocycles(target, j, cocycles)
        rank = len(cocycles)
        modulus, probe = result["modulus"], result["probe"]
        if type(modulus) is not int or modulus < 1:
            return False
        vectors = []
        target_sets = list(map(set, target))
        for representative in result["representatives"]:
            stage = representative["stage"]
            if type(stage) is not int or stage < 0:
                return False
            sphere = _sphere(j, stage)
            if list(map(tuple, representative["facets"])) != list(sphere):
                return False
            if tuple(representative["orientation"]) != sphere[0]:
                return False
            mapping = representative["map"]
            if mapping.keys() != {v for face in sphere for v in face}:
                return False
            if any(type(v) is not int for v in mapping.values()):
                return False
            if any(not any({mapping[v] for v in face} <= target_face for target_face in target_sets)
                   for face in sphere):
                return False
            vectors.append(_evaluate(mapping, _orientation(sphere), cocycles))
        tracked = _basis(vectors, rank, track=True)
        if (len(tracked) != rank
                or list(map(tuple, result["basis"])) != [column[:rank] for column in tracked]
                or list(map(tuple, result["combinations"])) != [column[rank:] for column in tracked]):
            return False
        if probe is None:
            return _index(tracked) == 1
        if probe.get("kind") == "homology":
            upper = _homology_upper(target, j, cocycles)
            return (len(upper) == rank and _index(tracked) == _index(upper)
                    and all(_contains(upper, column[:rank]) for column in tracked))
        candidate, image, cochains = (probe[key] for key in ("candidate", "image", "cochains"))
        if (candidate.degree != j + 1 or not is_kan_coskeleton(candidate)
                or len(cochains) != rank):
            return False
        for cochain in cochains:
            if (any(type(value) is not int or not 0 <= value < modulus for value in cochain)
                    or not _is_cocycle(candidate, j, cochain, modulus)):
                return False
        layers, faces, pullbacks, bounds = _sd_data(target, j, cocycles, modulus)
        if image.keys() != {face for layer in layers for face in layer}:
            return False
        for degree, layer in enumerate(layers):
            for face in layer:
                value = image[face]
                if type(value) is not int or not 0 <= value < candidate.sizes[degree]:
                    return False
                if degree and any(candidate.faces[degree][i][value] !=
                                  image[face[:i] + face[i + 1:]] for i in range(degree + 1)):
                    return False
        for cochain, known in zip(cochains, pullbacks):
            if not _contains(bounds, [value - cochain[image[face]]
                                      for value, face in zip(known, faces)]):
                return False
        base_vertex = min(v for face in target for v in face)
        upper = _upper_basis(candidate, j, modulus, image, cochains, base_vertex)
        return _index(tracked) == _index(upper) and all(
            _contains(upper, column[:rank]) for column in tracked)
    except (AttributeError, IndexError, KeyError, TypeError, ValueError):
        return False