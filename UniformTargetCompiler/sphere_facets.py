"""Compile an integer circuit to a triangulated extension instance for the tetrahedral 2-sphere."""

import argparse
from collections import Counter
from functools import lru_cache
from itertools import combinations
import json
from pathlib import Path
import sys

from junction import junction
from sphere_cw import compile_circuit
from whitehead import whitehead_block


TARGET = [list(face) for face in combinations(range(4), 3)]


def _maximal(simplices):
    """Filter simplices using their faces; all dimensions here are at most four."""
    hidden = set()
    facets = []
    for simplex in sorted({tuple(sorted(set(s))) for s in simplices}, key=lambda s: (-len(s), s)):
        if simplex in hidden:
            continue
        facets.append(list(simplex))
        for size in range(1, len(simplex)):
            hidden.update(combinations(simplex, size))
    return sorted(facets)


def _terms(diagram, word, fixed):
    products = Counter()
    for term in word:
        coefficient = term["coefficient"]
        if "whitehead" in term:
            products[tuple(term["whitehead"])] += coefficient
        else:
            hopf = diagram["f"]["eta_coefficients"][term["sphere"]]
            assert hopf % 2 == 0
            products[fixed, fixed] += coefficient * (hopf // 2)
    return [(left, right, 1 if coefficient > 0 else -1)
            for (left, right), coefficient in products.items() for _ in range(abs(coefficient))]


def _mapping_cylinder(facets, at_rim, image):
    """A simplicial cofibration replacement of a vertex map, relative to both ends."""
    for facet in facets:
        vertices = sorted(facet)
        for cut in range(len(vertices)):
            yield ([at_rim[v] for v in vertices[:cut + 1]] +
                   [image[v] for v in vertices[cut:]])


def _cell_template(terms):
    """Construct one row on locally numbered sphere summands."""
    block, labels, orientation = whitehead_block()
    local_end = 1 + 3 * (1 + max(max(left, right) for left, right, _ in terms))
    manifold, rims = junction(block, orientation, len(terms))
    manifold_size = 1 + max(max(face) for face in manifold)
    simplices = [[v + local_end for v in face] for face in manifold]
    for (left, right, sign), local_rim in zip(terms, rims, strict=True):
        rim = {v: local_end + w for v, w in local_rim.items()}
        image = {}
        for v, (side, index) in labels.items():
            if side == -1:
                image[v] = 0
            else:
                if side == 0 and sign < 0 and index in (1, 2):
                    index = 3 - index
                image[v] = 3 * (left, right)[side] + index
        simplices.extend(_mapping_cylinder(block, rim, image))
    facets = []
    covered = set()
    for face in _maximal(simplices):
        on_wedge = [v for v in face if v < local_end]
        if len(on_wedge) < len(face):
            facets.append(face)
            covered.update(combinations(on_wedge, 3))
    return facets, covered, manifold_size


_cached_cell = lru_cache(maxsize=32)(_cell_template)


def _facet_groups(circuit):
    diagram = compile_circuit(circuit)
    fixed = object()
    spheres = {}
    wedge_triangles = set()
    next_vertex = 1
    for name in [fixed, *diagram["X"]["two_spheres"]]:
        vertices = (0, next_vertex, next_vertex + 1, next_vertex + 2)
        next_vertex += 3
        spheres[name] = vertices
        wedge_triangles.update(combinations(vertices, 3))

    for cell in diagram["X"]["four_cells"]:
        terms = _terms(diagram, cell["attaching"], fixed)
        if not terms:
            continue
        indices = {}
        shape = tuple((indices.setdefault(a, len(indices)), indices.setdefault(b, len(indices)), sign)
                      for a, b, sign in terms)
        build = _cached_cell if len(terms) <= 8 else _cell_template
        faces, covered, size = build(shape)
        labels = [0] + [v for name in indices for v in spheres[name][1:]]
        wedge_triangles.difference_update(tuple(sorted(labels[v] for v in face)) for face in covered)
        labels.extend(range(next_vertex, next_vertex + size))
        next_vertex += size
        yield [sorted(labels[v] for v in face) for face in faces]
    yield [list(face) for face in sorted(wedge_triangles)]


def triangulate(circuit):
    return {"X": [facet for group in _facet_groups(circuit) for facet in group],
            "A": TARGET, "f": [[v, v] for v in range(4)]}


def write_instance(circuit, output, labels, transport=None):
    """Stream the diagram a cell at a time, retaining the boundary map labels."""
    boundary = TARGET
    boundary_map = list(enumerate(labels))
    extra = []
    shift = 0
    if transport is not None:
        from sphere_collar import collar
        certificate, original_labels = transport
        extra, boundary, pairs = collar(certificate["P"], certificate["i"],
                                        certificate["orientation"], 4)
        boundary_map = [[v, original_labels[w]] for v, w in pairs]
        shift = 1 + max(max(f) for f in boundary) - 4
    output.write('{"X":[')
    first = True
    for group in _facet_groups(circuit):
        for face in group:
            if shift:
                if face[-1] < 4:
                    continue
                face = [v if v < 4 else v + shift for v in face]
            if not first:
                output.write(",")
            output.write(json.dumps(face, separators=(",", ":")))
            first = False
    for face in extra:
        if not first:
            output.write(",")
        output.write(json.dumps(face, separators=(",", ":")))
        first = False
    output.write('],"A":' + json.dumps(boundary) + ',"f":' + json.dumps(boundary_map) + '}\n')



def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", nargs="?", type=Path, help="circuit JSON (default stdin)")
    args = parser.parse_args()
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    try:
        data = sys.stdin.read() if args.input is None else args.input.read_bytes()
        write_instance(json.loads(data), sys.stdout, range(4))
    except (ValueError, OSError) as error:
        parser.exit(1, str(error) + "\n")


if __name__ == "__main__":
    main()
