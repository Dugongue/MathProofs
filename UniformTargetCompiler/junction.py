"""Triangulate an oriented punctured 4-sphere from identical boundary blocks."""

from collections import defaultdict
from itertools import combinations, count as vertex_numbers


def _parity(order):
    inversions = sum(left > right for i, left in enumerate(order)
                     for right in order[i + 1:])
    return -1 if inversions % 2 else 1


def _orient_block(block_facets, oriented_facet):
    rows = [tuple(face) for face in block_facets]
    if not rows or any(len(face) != 4 or len(set(face)) != 4 for face in rows):
        raise ValueError("the block must have distinct four-vertex tetrahedra")
    labels = list(dict.fromkeys(vertex for face in rows for vertex in face))
    order = {label: i for i, label in enumerate(labels)}
    faces = [tuple(sorted(order[vertex] for vertex in face)) for face in rows]
    if len(set(faces)) != len(faces):
        raise ValueError("the block repeats a tetrahedron")
    try:
        initial = tuple(order[vertex] for vertex in oriented_facet)
    except KeyError as error:
        raise ValueError("the oriented facet must belong to the block") from error
    start = tuple(sorted(initial))
    if start not in faces:
        raise ValueError("the oriented facet must belong to the block")

    triangles = defaultdict(list)
    for face in faces:
        for index in range(4):
            triangle = face[:index] + face[index + 1:]
            triangles[triangle].append((face, (-1) ** index))
    if any(len(incident) != 2 for incident in triangles.values()):
        raise ValueError("each block triangle must meet two tetrahedra")
    neighbors = defaultdict(list)
    for (first, first_sign), (second, second_sign) in triangles.values():
        flip = -first_sign * second_sign
        neighbors[first].append((second, flip))
        neighbors[second].append((first, flip))
    signs = {start: _parity(initial)}
    frontier = [start]
    while frontier:
        face = frontier.pop()
        for other, flip in neighbors[face]:
            required = signs[face] * flip
            if other not in signs:
                signs[other] = required
                frontier.append(other)
            elif signs[other] != required:
                raise ValueError("the block orientation is inconsistent")
    if len(signs) != len(faces):
        raise ValueError("the block tetrahedra must be ridge-connected")
    return labels, sorted(faces), signs


def _shell(outer, inner):
    """Replace a 4-simplex by the staircase triangulation of its boundary collar."""
    for face in combinations(range(5), 4):
        outside = tuple(outer[index] for index in face)
        inside = tuple(inner[index] for index in face)
        for cut in range(4):
            yield outside[:cut + 1] + inside[cut:]


def junction(block_facets, oriented_facet, count):
    """Return (4-simplex facets, rim maps) for a 4-sphere with count open balls removed.

    The block is a triangulated PL 3-sphere, given by tetrahedra. The ordering
    of oriented_facet fixes its orientation. Each rim map takes original
    block vertices to distinct natural-number vertices of the output. Every
    exposed rim inherits the prescribed orientation from the oriented junction.
    """
    if type(count) is not int or count < 1:
        raise ValueError("the junction must have at least one rim")
    labels, block, signs = _orient_block(block_facets, oriented_facet)
    vertices = vertex_numbers()
    facets, rims = [], []
    outgoing = None
    rename = {}
    for piece in range(count):
        outer = tuple(next(vertices) for _ in labels)
        rims.append(dict(zip(labels, outer)))
        apex = next(vertices)
        has_incoming = piece > 0
        has_outgoing = piece + 1 < count
        for index, face in enumerate(block):
            simplex = tuple(outer[vertex] for vertex in face) + (apex,)
            incoming = has_incoming and index == 0
            connecting = has_outgoing and index == int(has_incoming)
            if not (incoming or connecting):
                facets.append(simplex)
                continue
            inner = tuple(next(vertices) for _ in range(5))
            facets.extend(_shell(simplex, inner))
            # The induced inner boundary is opposite to the missing simplex.
            # The outer tetrahedron and coned simplex have the same sign in
            # their allocated orders, since the apex occupies position four.
            sign = signs[face]
            if incoming:
                previous, previous_sign = outgoing
                if sign == previous_sign:
                    previous = (previous[1], previous[0], *previous[2:])
                rename.update(zip(inner, previous))
            else:
                outgoing = inner, sign

    return [tuple(sorted(rename.get(vertex, vertex) for vertex in facet)) for facet in facets], rims