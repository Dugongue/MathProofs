"""Find a sphere mapping to a primitive free integral class in a 2- or 3-complex.

For a simply connected finite target with positive b2, the universal
coefficient theorem supplies a class paired to 1 by an integral 2-cocycle.
The Hurewicz theorem represents this class by a map from S². Simplicial
approximation on successive barycentric subdivisions makes the fallback
search terminate. Embedded spheres provide a faster first search.

find_class(Y) returns a dict with P (sphere facets), i (vertex map),
orientation (ordered reference triangle), and c (a sparse integral
cocycle on increasingly ordered target triangles).
"""

from collections import defaultdict
from itertools import combinations, permutations


def _facets(raw, sizes):
    rows = set()
    for face in raw:
        if (len(face) not in sizes or any(type(v) is not int or v < 0 for v in face)
                or len(set(face)) != len(face)):
            raise ValueError("invalid simplex")
        rows.add(tuple(sorted(face)))
    return sorted(rows)


def _parity(order):
    return (-1) ** sum(a > b for j, a in enumerate(order) for b in order[j + 1:])


def _boundary(face):
    return {face[:index] + face[index + 1:]: (-1) ** index for index in range(len(face))}


def _components(faces, edges):
    neighbors = defaultdict(set)
    for adjacent in edges.values():
        if adjacent:
            first = adjacent[0]
            neighbors[first].update(adjacent[1:])
            for other in adjacent[1:]:
                neighbors[other].add(first)
    remaining = set(faces)
    while remaining:
        first = min(remaining)
        component = [first]
        pending = [first]
        remaining.remove(first)
        while pending:
            face = pending.pop()
            for neighbor in neighbors[face] & remaining:
                remaining.remove(neighbor)
                pending.append(neighbor)
                component.append(neighbor)
        yield sorted(component)


def _edge_incidence(faces):
    edges = defaultdict(list)
    for face in faces:
        for edge in _boundary(face):
            edges[edge].append(face)
    return edges


def _sphere_orientation(faces, anchor):
    """Check that the connected surface has Euler characteristic 2, then orient it."""
    anchor = tuple(anchor)
    if tuple(sorted(anchor)) not in faces:
        return None
    edges = _edge_incidence(faces)
    if any(len(incident) != 2 for incident in edges.values()):
        return None
    links = defaultdict(lambda: defaultdict(set))
    neighbors = defaultdict(list)
    for face in faces:
        for vertex in face:
            first, second = (v for v in face if v != vertex)
            links[vertex][first].add(second)
            links[vertex][second].add(first)
    if len(links) - len(edges) + len(faces) != 2:
        return None
    for link in links.values():
        if any(len(adjacent) != 2 for adjacent in link.values()):
            return None
        seen = {next(iter(link))}
        pending = list(seen)
        while pending:
            for vertex in link[pending.pop()] - seen:
                seen.add(vertex)
                pending.append(vertex)
        if len(seen) != len(link):
            return None
    for edge, (first, second) in edges.items():
        flip = -_boundary(first)[edge] * _boundary(second)[edge]
        neighbors[first].append((second, flip))
        neighbors[second].append((first, flip))
    start = tuple(sorted(anchor))
    signs = {start: _parity(anchor)}
    pending = [start]
    while pending:
        face = pending.pop()
        for other, flip in neighbors[face]:
            required = signs[face] * flip
            if other not in signs:
                signs[other] = required
                pending.append(other)
            elif signs[other] != required:
                return None
    return signs if len(signs) == len(faces) else None


def _linear(first, a, second, b):
    result = {key: coefficient * a for key, coefficient in first.items()} if a else {}
    if b:
        for key, coefficient in second.items():
            value = result.get(key, 0) + coefficient * b
            if value:
                result[key] = value
            else:
                result.pop(key, None)
    return result


def _dot(first, second):
    if len(first) > len(second):
        first, second = second, first
    return sum(value * second.get(key, 0) for key, value in first.items())


def _bezout(a, b):
    """Return the nonnegative gcd and coefficients for signed integers."""
    old, current = abs(a), abs(b)
    x, x_next, y, y_next = 1, 0, 0, 1
    while current:
        quotient, remainder = divmod(old, current)
        old, current = current, remainder
        x, x_next = x_next, x - quotient * x_next
        y, y_next = y_next, y - quotient * y_next
    return old, -x if a < 0 else x, -y if b < 0 else y


def _cocycle_basis(triangles, tetrahedra):
    basis = [{face: 1} for face in triangles]
    for tetrahedron in tetrahedra:
        row = _boundary(tetrahedron)
        nonzero = [(index, value) for index, cochain in enumerate(basis)
                   if (value := _dot(cochain, row))]
        if not nonzero:
            continue
        (pivot, leading), *others = nonzero
        for index, value in others:
            gcd, u, v = _bezout(leading, value)
            first, second = basis[pivot], basis[index]
            # This change of two columns has determinant one. Its second
            # column annihilates the boundary and its first evaluates to gcd.
            basis[pivot] = _linear(first, u, second, v)
            basis[index] = _linear(first, -value // gcd, second, leading // gcd)
            leading = gcd
        basis.pop(pivot)
    return basis


def _pair_to_one(cocycles, cycle):
    gcd, partial = 0, {}
    for cochain in cocycles:
        value = _dot(cochain, cycle)
        if value:
            gcd, u, v = _bezout(gcd, value)
            partial = _linear(partial, u, cochain, v)
            if gcd == 1:
                return partial
    return None


def _push(signs, mapping):
    chain = {}
    for face, sign in signs.items():
        image = tuple(mapping[vertex] for vertex in face)
        target = tuple(sorted(image))
        if len(set(target)) == 3:
            coefficient = chain.get(target, 0) + sign * _parity(image)
            if coefficient:
                chain[target] = coefficient
            else:
                chain.pop(target, None)
    return chain


def _embedded_candidates(triangles, tetrahedra):
    incidence = defaultdict(int)
    for tetrahedron in tetrahedra:
        for triangle in _boundary(tetrahedron):
            incidence[triangle] += 1
    catalogs = [triangles]
    if tetrahedra:
        catalogs.extend([[face for face in triangles if incidence[face] <= 1],
                         [face for face in triangles if incidence[face] == 0]])
    seen = set()
    for catalog in catalogs:
        for component in _components(catalog, _edge_incidence(catalog)):
            if len(component) < 4:
                continue
            candidates = [tuple(component)]
            if len(component) <= 10:
                candidates.extend(subset for size in range(4, len(component))
                                  for subset in combinations(component, size))
            for candidate in candidates:
                if candidate not in seen:
                    seen.add(candidate)
                    yield candidate


def _subdivide(facets):
    faces = {subface for face in facets for size in (1, 2, 3)
             for subface in combinations(face, size)}
    names = {face: number for number, face in enumerate(sorted(faces))}
    return sorted(tuple(sorted([names[(a,)], names[tuple(sorted((a, b)))], names[face]]))
                  for face in facets for a, b, _ in permutations(face))


def _simplicial_maps(source, target):
    target_bits = defaultdict(int)
    for index, face in enumerate(target):
        for vertex in face:
            target_bits[vertex] |= 1 << index
    if not target_bits:
        return
    values = sorted(target_bits)
    incident = defaultdict(list)
    for index, face in enumerate(source):
        for vertex in face:
            incident[vertex].append(index)
    vertices = sorted(incident, key=lambda vertex: (-len(incident[vertex]), vertex))
    masks = [(1 << len(target)) - 1] * len(source)
    image = [None] * len(vertices)
    choices = [0] * len(vertices)
    undo = [[] for _ in vertices]
    depth = 0
    while depth >= 0:
        if depth == len(vertices):
            yield dict(zip(vertices, image))
        elif choices[depth] < len(values):
            value = values[choices[depth]]
            choices[depth] += 1
            bit = target_bits[value]
            affected = incident[vertices[depth]]
            if all(masks[index] & bit for index in affected):
                undo[depth] = [(index, masks[index]) for index in affected]
                for index in affected:
                    masks[index] &= bit
                image[depth] = value
                depth += 1
            continue
        else:
            choices[depth] = 0
        depth -= 1
        if depth >= 0:
            for index, original in undo[depth]:
                masks[index] = original


def find_class(Y):
    """Find an integral sphere/cocycle certificate on the promised target."""
    target = _facets(Y, (1, 2, 3, 4))
    triangles = sorted({face for tetrahedron in target for face in combinations(tetrahedron, 3)})
    tetrahedra = [face for face in target if len(face) == 4]
    if not triangles:
        raise ValueError("the target must have positive second Betti number")
    cocycles = _cocycle_basis(triangles, tetrahedra)
    if tetrahedra:
        vertices = {v for face in target for v in face}
        edges = {edge for face in target for edge in combinations(face, 2)}
        if len(vertices) - len(edges) + len(cocycles) <= 1:
            raise ValueError("the simply connected target must have positive second Betti number")

    def certificate(facets, mapping, anchor, cochain):
        return {"P": [list(face) for face in facets], "i": mapping,
                "orientation": anchor, "c": cochain}

    for facets in _embedded_candidates(triangles, tetrahedra):
        anchor = facets[0]
        signs = _sphere_orientation(facets, anchor)
        if signs:
            cochain = _pair_to_one(cocycles, signs)
            if cochain:
                mapping = {vertex: vertex for face in facets for vertex in face}
                return certificate(facets, mapping, anchor, cochain)

    facets = list(combinations(range(4), 3))
    while True:
        anchor = facets[0]
        signs = _sphere_orientation(facets, anchor)
        for mapping in _simplicial_maps(facets, target):
            cochain = _pair_to_one(cocycles, _push(signs, mapping))
            if cochain:
                return certificate(facets, mapping, anchor, cochain)
        facets = _subdivide(facets)


def verify_class(Y, result):
    """Check that the returned data gives a PL 2-sphere pairing to 1."""
    try:
        target = _facets(Y, (1, 2, 3, 4))
        facets = _facets(result["P"], (3,))
        signs = _sphere_orientation(facets, result["orientation"])
        mapping, cochain = result["i"], result["c"]
        if not signs or mapping.keys() != {v for face in facets for v in face}:
            return False
        if any(type(value) is not int for value in mapping.values()):
            return False
        target_sets = list(map(set, target))
        if any(not any({mapping[v] for v in face} <= enclosing for enclosing in target_sets)
               for face in facets):
            return False
        triangles = {face for cell in target for face in combinations(cell, 3)}
        if any(face not in triangles or type(value) is not int for face, value in cochain.items()):
            return False
        if any(_dot(cochain, _boundary(face)) for face in target if len(face) == 4):
            return False
        return _dot(cochain, _push(signs, mapping)) == 1
    except (AttributeError, KeyError, TypeError, ValueError):
        return False