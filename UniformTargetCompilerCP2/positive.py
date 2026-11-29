"""Finite subdivision stages of the positive extension semidecision."""

from collections import deque
from functools import lru_cache
from itertools import permutations


def _incidence(facets):
    incidence = {}
    for number, face in enumerate(facets):
        for vertex in face:
            incidence.setdefault(vertex, []).append(number)
    return incidence


def _can_extend(incidence, facet_count, prescribed, values, is_simplex):
    masks = [0] * facet_count
    for vertex, value in prescribed.items():
        for face in incidence[vertex]:
            masks[face] |= value
    if any(not is_simplex(mask) for mask in masks):
        return False
    free = sorted(
        (vertex for vertex in incidence if vertex not in prescribed),
        key=lambda vertex: (-len(incidence[vertex]), vertex),
    )
    if not prescribed:
        return not free or bool(values)

    choices = [0] * len(free)
    undo = [[] for _ in free]
    depth = 0
    while depth >= 0:
        if depth == len(free):
            return True
        index = choices[depth]
        if index == len(values):
            choices[depth] = 0
            depth -= 1
            if depth >= 0:
                for face, previous in undo[depth]:
                    masks[face] = previous
            continue
        choices[depth] += 1
        value = values[index]
        incident = incidence[free[depth]]
        if all(is_simplex(masks[face] | value) for face in incident):
            undo[depth] = [(face, masks[face]) for face in incident]
            for face in incident:
                masks[face] |= value
            depth += 1
    return False


def _contiguity_component(facets, vertices, start, values, is_simplex):
    """Yield the start map first, then its reachable maps by single changes."""
    yield start
    positions = {vertex: index for index, vertex in enumerate(vertices)}
    faces = [tuple(positions[vertex] for vertex in face) for face in facets]
    incidence = _incidence(faces)
    queue = deque([start])
    visited = {start}
    while queue:
        state = queue.popleft()
        masks = []
        for face in faces:
            mask = 0
            for position in face:
                mask |= state[position]
            masks.append(mask)
        for position, old in enumerate(state):
            for value in values:
                if value == old:
                    continue
                candidate = state[:position] + (value,) + state[position + 1 :]
                if candidate in visited:
                    continue
                if all(is_simplex(masks[face] | value) for face in incidence[position]):
                    visited.add(candidate)
                    queue.append(candidate)
                    yield candidate


def _subdivide(facets, names):
    chains = set()
    for facet in facets:
        for order in permutations(facet):
            chain = []
            for length in range(1, len(order) + 1):
                face = tuple(sorted(order[:length]))
                chain.append(names.setdefault(face, len(names)))
            chains.add(tuple(sorted(chain)))
    return tuple(sorted(chains))


def _subdivide_pair(X, A, f):
    names = {}
    subdivided_x = _subdivide(X, names)
    subdivided_a = _subdivide(A, names)
    boundary_vertices = {vertex for face in subdivided_a for vertex in face}
    subdivided_f = {
        code: f[face[-1]] for face, code in names.items() if code in boundary_vertices
    }
    return subdivided_x, subdivided_a, subdivided_f


def positive_stages(Y, X, A, f):
    """Yield extension-witness existence at each subdivision, starting at zero.

    Input is a valid instance in the facet format of Spec.lean, with f a list
    of vertex pairs. Subdivision vertices use dense names shared by X and A.
    This relabeling may change the choice of last vertex, which is immaterial
    for the finite contiguity component: any two choices are contiguous.
    """
    target_vertices = sorted({vertex for face in Y for vertex in face})
    bits = {vertex: 1 << index for index, vertex in enumerate(target_vertices)}
    target_masks = [sum(bits[vertex] for vertex in face) for face in Y]
    values = tuple(bits.values())

    @lru_cache(maxsize=16384)
    def is_simplex(mask):
        return not mask or any(mask & ~target == 0 for target in target_masks)

    X = tuple(map(tuple, X))
    A = tuple(map(tuple, A))
    boundary = {source: bits[target] for source, target in f}
    while True:
        incidence = _incidence(X)
        boundary_vertices = tuple(sorted(boundary))
        start = tuple(boundary[vertex] for vertex in boundary_vertices)
        # The first yielded boundary map is exact, before any BFS expansion.
        candidates = _contiguity_component(A, boundary_vertices, start, values, is_simplex)
        success = any(
            _can_extend(
                incidence, len(X), dict(zip(boundary_vertices, images)), values, is_simplex
            )
            for images in candidates
        )
        yield success
        X, A, boundary = _subdivide_pair(X, A, boundary)
