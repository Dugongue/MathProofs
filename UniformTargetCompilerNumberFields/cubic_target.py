"""Build and verify a finite simplicial target with cubic center residue field."""

import argparse
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, count, product
import json
from math import gcd, lcm

from bilinear import analyze_pairing
from generic_cells import fat_wedge, maximal, product_attaching, sphere
from junction import _orient_block, _shell
from order_quotient import residue_factor
from rational_tensor import _relation_kernel, polarize
from recognize import SparseBasis, add_scaled, cohomology, cup_products, ordered_faces
from sphere_facets import _mapping_cylinder
from whitehead import whitehead_block


def _check_radicand(m):
    if type(m) is not int or m < 2:
        raise ValueError("m must be a cube-free integer greater than 1")
    for divisor in count(2):
        cube = divisor ** 3
        if cube > m:
            return
        if m % cube == 0:
            raise ValueError("m must be a cube-free integer greater than 1")


def _field_product(m):
    # The output coordinates of multiplication in the basis (1, θ, θ²).
    return [
        [[1, 0, 0], [0, 0, m], [0, m, 0]],
        [[0, 1, 0], [1, 0, 0], [0, 0, m]],
        [[0, 0, 1], [0, 1, 0], [1, 0, 0]],
    ]


def _cup_rows(m):
    # Cup rows annihilate x0² + 2m x1x2, 2 x0x1 + m x2², and
    # x1² + 2 x0x2. Their polarization spans the field multiplication.
    return [
        [[-2 * m, 0, 0], [0, 0, 1], [0, 1, 0]],
        [[0, m, 0], [m, 0, 0], [0, 0, -2]],
        [[0, 0, 1], [0, -2, 0], [1, 0, 0]],
    ]


def _axes():
    return [(0, 1 + 3 * i, 2 + 3 * i, 3 + 3 * i) for i in range(3)]


def _terms(matrix):
    # A Whitehead square has Hopf invariant 2. Scale an output row if its
    # diagonal has an odd entry. This leaves the integral adjoint unchanged.
    scale = 2 if any(matrix[i][i] % 2 for i in range(3)) else 1
    for i in range(3):
        for j in range(i, 3):
            coefficient = matrix[i][j] * scale // (2 if i == j else 1)
            for _ in range(abs(coefficient)):
                yield i, j, 1 if coefficient > 0 else -1


def _pinched_sphere(terms):
    """Form one attaching sphere by connected sum at constant inner holes."""
    block, image, orientation = whitehead_block()
    labels, faces, signs = _orient_block(block, orientation)
    holes = [f for f in faces if any(image[labels[v]][0] < 0 for v in f)][:2]
    numbers = count()
    sphere, mapping, rename = [], {}, {}
    previous = None
    for piece, (left, right, sign) in enumerate(terms):
        names = [next(numbers) for _ in labels]
        for v, label in enumerate(labels):
            side, index = image[label]
            mapping[names[v]] = 0 if side < 0 else 3 * (left, right)[side] + index
        for face in faces:
            outside = tuple(names[v] for v in face)
            incoming = piece > 0 and face == holes[0]
            outgoing = piece + 1 < len(terms) and face == holes[1]
            if not (incoming or outgoing):
                sphere.append(outside)
                continue
            inside = tuple(next(numbers) for _ in outside)
            sphere.extend(_shell(outside, inside))
            mapping.update(dict.fromkeys(inside, 0))
            direction = sign * signs[face]
            if outgoing:
                previous = inside, direction
            else:
                partner, old_direction = previous
                if direction == old_direction:
                    partner = (partner[1], partner[0], *partner[2:])
                rename.update(zip(inside, partner, strict=True))
    refined = sorted({tuple(sorted(rename.get(v, v) for v in f)) for f in sphere})
    return refined, {v: mapping[v] for v in {a for f in refined for a in f}}


def cubic_target(m=2):
    """Return maximal facets of the model for Q(³√m), with cube-free m > 1."""
    _check_radicand(m)
    facets = [face for axis in _axes() for face in combinations(axis, 3)]
    new = count(10)
    for matrix in _cup_rows(m):
        rim, image = _pinched_sphere(tuple(_terms(matrix)))
        at_rim = {v: next(new) for v in sorted(image)}
        apex = next(new)
        facets.extend(tuple(at_rim[v] for v in face) + (apex,) for face in rim)
        facets.extend(_mapping_cylinder(rim, at_rim, image))
    return [list(face) for face in maximal(facets)]


def _vertex_colors(facets, size):
    incident = [[] for _ in range(size)]
    for i, facet in enumerate(facets):
        for vertex in facet:
            incident[vertex].append(i)
    colors = [0] * size
    while True:
        signatures = [tuple(sorted(colors[v] for v in facet)) for facet in facets]
        rank = {signature: i for i, signature in enumerate(sorted(set(signatures)))}
        facet_colors = [rank[signature] for signature in signatures]
        signatures = [(colors[v], tuple(sorted(facet_colors[i] for i in group)))
                      for v, group in enumerate(incident)]
        rank = {signature: i for i, signature in enumerate(sorted(set(signatures)))}
        refined = [rank[signature] for signature in signatures]
        if refined == colors:
            return colors
        colors = refined


@lru_cache(maxsize=4)
def _canonical_labeled_model(m):
    facets = tuple(map(tuple, cubic_target(m)))
    size = max(v for facet in facets for v in facet) + 1
    colors = _vertex_colors(facets, size)
    return facets, colors


def _vertex_count(m):
    # Ten wedge vertices, 27 per block, four per seam, and three apices.
    blocks = 2 * m + 4
    return 10 + 27 * blocks + 4 * (blocks - 3) + 3


def cubic_target_labels(facets, m=2):
    """Return canonical-to-input labels for an isomorphic target, or None."""
    _check_radicand(m)
    facets = list(map(tuple, facets))
    labels = list(dict.fromkeys(v for facet in facets for v in facet))
    if len(labels) != _vertex_count(m):
        return None
    canonical, canonical_colors = _canonical_labeled_model(m)
    names = {label: i for i, label in enumerate(labels)}
    presented = maximal(tuple(names[v] for v in facet) for facet in facets)
    if len(presented) != len(canonical):
        return None
    colors = _vertex_colors(presented, len(labels))
    if len(set(colors)) != len(labels):
        return None
    # Compare all maximal facets to check the proposed bijection.
    at_color = {color: i for i, color in enumerate(colors)}
    matching = [at_color[color] for color in canonical_colors]
    if sorted(tuple(sorted(matching[v] for v in facet)) for facet in canonical) != presented:
        return None
    return [labels[v] for v in matching]


def match_cubic_target(facets, parameters=(2, 3, 5)):
    """Match one of the selected radicands and return (m, vertex labels)."""
    facets = list(map(tuple, facets))
    vertex_count = len({v for facet in facets for v in facet})
    m, remainder = divmod(vertex_count - _vertex_count(0), _vertex_count(1) - _vertex_count(0))
    if remainder or m not in parameters:
        return None
    labels = cubic_target_labels(facets, m)
    return (m, labels) if labels is not None else None


def cubic_certificate(labels=None, m=2):
    """Return exact geometry data, optionally with relabeled target vertices."""
    _check_radicand(m)
    degrees = [2, 2]
    _, names = fat_wedge([sphere(2), sphere(2)])
    points = {v: coords for coords, v in names.items()}
    standard = {v: v for v in range(4)}
    domain, into_fat, orientation = product_attaching(degrees, names, [standard, standard])
    axes = _axes()
    outputs = []
    for i, j in product(range(3), repeat=2):
        mapping = []
        for v, label in sorted(into_fat.items()):
            left, right = points[label]
            value = axes[i][left] if left else axes[j][right]
            mapping.append((v, value if labels is None else labels[value]))
        outputs.append((i, j, mapping))

    # The six Hopf/Whitehead coordinates in π₃ of the wedge are free.
    # Each attaching row occupies its own two-coordinate block. Their
    # coefficients are the diagonal Hopf and off-diagonal cup entries.
    rows = _cup_rows(m)
    supports = [{(i, j) for i in range(3) for j in range(i, 3) if matrix[i][j]}
                for matrix in rows]
    if any(left & right for left, right in combinations(supports, 2)):
        raise ArithmeticError("the explicit torsion calculation requires disjoint supports")
    exponent = lcm(*(gcd(*(row[i][j] for i, j in support))
                     for support, row in zip(supports, rows, strict=True)))
    return {"input_annihilator": 1, "tensor": _field_product(m), "top": domain,
            "orientation": orientation, "top_map": sorted(into_fat.items()),
            "scale": 1, "degrees": degrees, "exponent": exponent,
            "outputs": outputs, "fixed_axes": []}


def _axis_coordinates(representatives, triangles):
    basis = SparseBasis()
    for i, cocycle in enumerate(representatives):
        values = {}
        for j, axis in enumerate(_axes()):
            value = sum((-1) ** k * cocycle.get(triangles[axis[:k] + axis[k+1:]], 0)
                        for k in range(4))
            if value:
                values[j] = value
        basis.add(values, {i: 1})
    if len(basis.rows) != 3:
        raise ArithmeticError("the three distinguished spheres do not span H₂ over Q")
    # The axes are the 2-cells of a CW model with only 4-cell attachments.
    # Their dual lattice is therefore the primitive integral cohomology lattice.
    return [basis.reduce({i: 1})[1] for i in range(3)]


def _product_rows(table, axis_classes):
    known = {(item["left"][1], item["right"][1]):
             {i: Fraction(v) for i, v in item["value"]} for item in table}
    rows = [[[Fraction(0) for _ in range(3)] for _ in range(3)] for _ in range(3)]
    for i, j in product(range(3), repeat=2):
        vector = {}
        for r, a in axis_classes[i].items():
            for s, b in axis_classes[j].items():
                add_scaled(vector, known.get(tuple(sorted((r, s))), {}), a * b)
        for row, value in vector.items():
            rows[row][i][j] = value
    return rows


def _row_basis(rows):
    result = SparseBasis()
    for matrix in rows:
        result.add({3*i+j: v for i, row in enumerate(matrix) for j, v in enumerate(row) if v}, {})
    return result


def verify_target(facets, m=2):
    """Compute the Alexander–Whitney product and the critical tensor's residue."""
    _check_radicand(m)
    faces = ordered_faces([tuple(face) for face in facets])
    indices = [{face: i for i, face in enumerate(layer)} for layer in faces]
    representatives, projections = cohomology(faces, indices)
    betti = [len(layer) for layer in representatives]
    if betti != [1, 0, 3, 0, 3]:
        raise ArithmeticError(f"unexpected Betti numbers {betti}")
    ranks, table = cup_products(faces, indices, representatives, projections, include_table=True)
    axis_coordinates = _axis_coordinates(representatives[2], indices[2])
    rows = _product_rows(table, axis_coordinates)
    expected = _row_basis(_cup_rows(m))
    actual = _row_basis(rows)
    for row, _ in actual.rows.values():
        if expected.reduce(row)[0]:
            raise ArithmeticError("the actual cup row space differs from the attaching words")
    if len(actual.rows) != len(expected.rows) or ranks[4] != 3:
        raise ArithmeticError("the cubic cup row space is not full rank")

    products = {((2, i), (2, j)): {k: row[i][j] for k, row in enumerate(rows) if row[i][j]}
                for i in range(3) for j in range(i, 3)}
    relations = _relation_kernel([2, 2, 2], [{i: 1} for i in range(3)], products, 4)
    tensor, = polarize(relations, [2, 2, 2], 2)
    pairing = [[[0] * 3 for _ in range(3)] for _ in relations]
    for entry in tensor["entries"]:
        i, j = entry["indices"]
        for row, value in zip(pairing, entry["values"], strict=True):
            row[i][j] = value
    field = _row_basis(_field_product(m))
    normalized = _row_basis(pairing)
    if len(normalized.rows) != len(field.rows) or any(field.reduce(row)[0] for row, _ in normalized.rows.values()):
        raise ArithmeticError("the actual critical tensor does not span cubic multiplication")

    facts = analyze_pairing(pairing)
    residue = residue_factor(facts)
    if facts["factor"] is not None or len(residue["polynomial"]) != 4 or residue["kernel"]:
        raise ArithmeticError("the computed adjoint center is not a cubic field order")
    scale = lcm(*(v.denominator for matrix in rows for row in matrix for v in row))
    cup = [[[int(scale*v) for v in row] for row in matrix] for matrix in rows]
    return {"betti_numbers": betti, "face_counts": [len(layer) for layer in faces],
            "first_relation_degree": 4, "cup_numerators": cup, "cup_denominator": scale,
            "relations": relations, "critical_pairing": pairing,
            "field_polynomial": [1, 0, 0, -m], "computed_residue": residue}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--m", type=int, default=2, help="cube-free radicand greater than one (default 2)")
    parser.add_argument("--verify", action="store_true", help="verify the actual cup pairing instead of printing facets")
    args = parser.parse_args()
    try:
        facets = cubic_target(args.m)
        result = verify_target(facets, args.m) if args.verify else facets
    except ValueError as error:
        parser.error(str(error))
    print(json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
