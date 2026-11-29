"""Search for a common-multiple map from the universal simplicial fat wedge."""

from collections import defaultdict
from itertools import permutations

from generic_cells import fat_wedge, sphere, subdivision
from spherical_class import _parity, _simplicial_maps
from spherical_lattice import _evaluate


def _bouquet(degree, rank):
    faces = sphere(degree)
    maps = [{v: 0 if not v else j * (degree + 1) + v for v in range(degree + 2)}
            for j in range(rank)]
    return [tuple(mapping[v] for v in face) for mapping in maps for face in faces], maps


def _axis_map(factor_map, number, arity, product_names):
    return {v: product_names[(0,) * number + (w,) + (0,) * (arity - number - 1)]
            for v, w in factor_map.items()}


def _sphere_chain(degree, facets):
    return {face: (-1) ** next(v for v in range(degree + 2) if v not in face) for face in facets}


def _subdivide_chain(chain, names):
    result = {}
    for face, sign in chain.items():
        for order in permutations(face):
            flag = tuple(names[tuple(sorted(order[:k]))] for k in range(1, len(face) + 1))
            result[tuple(sorted(flag))] = sign * _parity(order) * _parity(flag)
    return result


def _anchor(chain):
    first = min(chain)
    return first if chain[first] > 0 else (first[1], first[0], *first[2:])


def _multiple(values, expected):
    pivot = next(i for i, entry in enumerate(expected) if entry)
    scale, remainder = divmod(values[pivot], expected[pivot])
    if scale > 0 and not remainder and all(a == scale * b for a, b in zip(values, expected, strict=True)):
        return scale
    return None


def _axis_candidates(facets, chain, local_basepoint, cocycles, target, expected, base, scale):
    for mapping in _simplicial_maps(facets, target):
        if base is not None and mapping[local_basepoint] != base:
            continue
        multiple = _multiple(_evaluate(mapping, chain, cocycles), expected)
        if multiple is not None and (scale is None or multiple == scale):
            yield mapping, multiple


def _axis_assignments(slots, sphere_data, target):
    # An axis has no free overlap with another axis beyond the common vertex.
    def candidates(position, base=None, scale=None):
        degree, _, _, cocycles, column = slots[position]
        facets, chain, local_basepoint = sphere_data[degree]
        return _axis_candidates(facets, chain, local_basepoint, cocycles, target, column, base, scale)

    choices = [candidates(0)]
    selected = []
    while choices:
        candidate = next(choices[-1], None)
        if candidate is None:
            choices.pop()
            if selected:
                selected.pop()
            continue
        mapping, scale = candidate
        selected.append(mapping)
        if len(selected) == len(slots):
            yield list(selected), scale
            selected.pop()
        else:
            degree = slots[len(selected) - 1][0]
            base = mapping[sphere_data[degree][2]]
            choices.append(candidates(len(selected), base, scale))


def _extend_mapping(facets, target, partial):
    target_stars = defaultdict(int)
    for index, face in enumerate(target):
        for vertex in face:
            target_stars[vertex] |= 1 << index
    incidence = defaultdict(list)
    for index, face in enumerate(facets):
        for vertex in face:
            incidence[vertex].append(index)
    support = [(1 << len(target)) - 1] * len(facets)
    for vertex, value in partial.items():
        for face in incidence[vertex]:
            support[face] &= target_stars[value]
            if not support[face]:
                return None
    free = sorted(set(incidence) - partial.keys(), key=lambda v: (-len(incidence[v]), v))
    values = sorted(target_stars)
    choices = [iter(values) for _ in free]
    undo = [[] for _ in free]
    mapping = dict(partial)
    depth = 0
    while depth >= 0:
        if depth == len(free):
            return mapping
        vertex = free[depth]
        value = next(choices[depth], None)
        if value is None:
            choices[depth] = iter(values)
            depth -= 1
            if depth >= 0:
                for face, former in undo[depth]:
                    support[face] = former
            continue
        affected = incidence[vertex]
        available = target_stars[value]
        if all(support[face] & available for face in affected):
            undo[depth] = [(face, support[face]) for face in affected]
            for face in affected:
                support[face] &= available
            mapping[vertex] = value
            depth += 1
    return None


def _lattice_inputs(degrees, lattices):
    factors, factor_maps, slots, sphere_data = [], [], [], {}
    for slot, degree in enumerate(degrees):
        lattice = lattices[degree]
        columns = lattice["basis"]
        cocycles = lattice["cocycles"]
        if not columns or len(columns) != len(cocycles):
            raise ValueError("each slot needs a nonempty full-rank spherical lattice")
        if any(len(col) != len(cocycles) or not any(col) for col in columns):
            raise ValueError("lattice columns must be nonzero and use the cocycle coordinates")
        factor, maps = _bouquet(degree, len(columns))
        factors.append(factor)
        factor_maps.append(maps)
        if degree not in sphere_data:
            facets = sphere(degree)
            sphere_data[degree] = (facets, _sphere_chain(degree, facets), 0)
        slots.extend((degree, slot, j, cocycles, col) for j, col in enumerate(columns))
    return factors, factor_maps, slots, sphere_data


def find_fat_witness(Y, degrees, lattices):
    """Find one map of the subdivided fat wedge realizing a shared multiple.

    Lattices are indexed by degree. Each value contains `basis` columns and
    the integral `cocycles` that evaluate those columns, as in spherical_lattice.
    On each axis the orientation comes from the standard simplex boundary.
    The critical fat-wedge hypotheses guarantee existence. For other input
    this search can continue indefinitely.

    The result retains raw product and subdivision name maps. Use them in
    order to subdivide arbitrary maps into the original fat wedge. The axes
    expose actual maps on a shared standard subdivided sphere in each degree.
    """
    degrees = tuple(degrees)
    if len(degrees) < 2 or any(type(degree) is not int or degree < 2 for degree in degrees):
        raise ValueError("the fat wedge needs at least two sphere slots of dimensions at least two")
    target = sorted({tuple(sorted(face)) for face in Y if face})
    if not target or any(len(facet) != len(set(facet)) or
                         any(type(v) is not int or v < 0 for v in facet) for facet in target):
        raise ValueError("expected a nonempty natural-labeled target")

    factors, factor_maps, slots, sphere_data = _lattice_inputs(degrees, lattices)
    facets, product_names = fat_wedge(factors)
    inclusions = [_axis_map(factor_maps[slot][j], slot, len(degrees), product_names)
                  for _, slot, j, _, _ in slots]
    basepoint = product_names[(0,) * len(degrees)]
    subdivisions = []
    while True:
        for maps, multiple in _axis_assignments(slots, sphere_data, target):
            partial = {inclusion[v]: w for inclusion, mapping in zip(inclusions, maps, strict=True)
                       for v, w in mapping.items()}
            witness = _extend_mapping(facets, target, partial)
            if witness is not None:
                axes = [[] for _ in degrees]
                for (degree, slot, _, _, _), inclusion, mapping in zip(slots, inclusions, maps, strict=True):
                    sphere_facets, chain, local_basepoint = sphere_data[degree]
                    axes[slot].append({"facets": sphere_facets, "inclusion": inclusion,
                                       "map": mapping, "orientation": _anchor(chain),
                                       "basepoint": local_basepoint})
                return {"multiple": multiple, "facets": facets, "map": witness,
                        "basepoint": basepoint, "target_basepoint": witness[basepoint],
                        "factor_facets": factors, "factor_axis_maps": factor_maps,
                        "product_names": product_names, "subdivisions": subdivisions, "axes": axes}

        facets, names = subdivision(facets)
        subdivisions.append(names)
        basepoint = names[(basepoint,)]
        updated = {degree: (*subdivision(sphere_facets), chain, local_basepoint)
                   for degree, (sphere_facets, chain, local_basepoint) in sphere_data.items()}
        inclusions = [{local: names[tuple(sorted(inclusion[v] for v in face))]
                       for face, local in updated[degree][1].items()}
                      for (degree, _, _, _, _), inclusion in zip(slots, inclusions, strict=True)]
        sphere_data = {degree: (sphere_facets, _subdivide_chain(chain, local_names),
                                local_names[(local_basepoint,)])
                       for degree, (sphere_facets, local_names, chain, local_basepoint) in updated.items()}
