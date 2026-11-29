"""Assemble signed triple Whitehead products into CP² extension instances."""

import argparse
from functools import lru_cache
from itertools import combinations
import json
from pathlib import Path
import sys

from cp2_geometry import cp2_model, fat_wedge, triple_whitehead_block
from generic_cells import maximal
from junction import junction
from sphere_cw import compile_circuit
from sphere_facets import _mapping_cylinder, _terms


@lru_cache(maxsize=1)
def geometry():
    target, axis, to_target = cp2_model()
    fat_facets, _, axes = fat_wedge()
    sphere, attaching_map, orientation = triple_whitehead_block()
    axis_vertices = sorted(to_target)
    basepoints = set(axes[0].values()) & set(axes[1].values())
    if len(basepoints) != 1:
        raise ArithmeticError("The axes must share one basepoint")
    basepoint = next(key for key in axis_vertices if axes[0][key] in basepoints)
    axis_vertices.remove(basepoint)
    axis_vertices.insert(0, basepoint)
    axis_ids = {vertex: index for index, vertex in enumerate(axis_vertices)}
    return (target, axis_ids, axis, to_target, fat_facets, axes, sphere, attaching_map,
            orientation)


def standard_target():
    return geometry()[0]


def prescribed_boundary():
    _, ids, axis, to_target, *_ = geometry()
    width = len(ids) - 1
    boundaries, pins = [], {}
    for block in range(3):
        rim = {v: 0 if i == 0 else block * width + i for v, i in ids.items()}
        boundaries.extend(sorted(rim[v] for v in face) for face in axis)
        pins.update((rim[v], to_target[v]) for v in rim)
    return sorted(boundaries), sorted(pins.items())


@lru_cache(maxsize=24)
def cell_template(shape):
    _, ids, _, _, fat_facets, axes, sphere, attaching_map, orientation = geometry()
    width = len(ids) - 1
    local_end = 1 + width * (1 + max(max(left, right) for left, right, _ in shape))
    next_vertex = local_end
    classes = []
    faces = []
    axis = geometry()[2]
    fat_verts = sorted(set(v for f in fat_facets for v in f))
    for left, right, _ in shape:
        # In each fat wedge the three axes have geometrically independent
        # roles, even if two refer to the same sphere in the master wedge.
        # Use axis cylinders to keep all internal faces of this copy distinct.
        names = {v: next_vertex + i for i, v in enumerate(fat_verts)}
        next_vertex += len(names)
        faces.extend([[names[v] for v in face] for face in fat_facets])
        for slot, summand in enumerate((left, right, 0)):
            exposed = {v: names[axes[slot][v]] for v in ids}
            into_master = {v: 0 if label == 0 else summand * width + label
                           for v, label in ids.items()}
            faces.extend(_mapping_cylinder(axis, exposed, into_master))
        classes.append({v: names[attaching_map[v]] for v in attaching_map})

    manifold, rims = junction(sphere, orientation, len(shape), [sign for _, _, sign in shape])
    faces.extend([[next_vertex + v for v in face] for face in manifold])
    for rim, into_fat in zip(rims, classes, strict=True):
        at_rim = {v: next_vertex + w for v, w in rim.items()}
        faces.extend(_mapping_cylinder(sphere, at_rim, into_fat))
    next_vertex += 1 + max(max(face) for face in manifold)

    maximal_faces = maximal(faces)
    covered = {triangle for face in maximal_faces for triangle in combinations(
        (v for v in face if v < local_end), 3)}
    return maximal_faces, covered, next_vertex - local_end


def _facet_groups(circuit):
    diagram = compile_circuit(circuit)
    fixed_axis, fixed_left, fixed_right = (object() for _ in range(3))
    _, ids, axis, *_ = geometry()
    width = len(ids) - 1
    next_vertex = 1
    spheres = {}
    leftover = set()
    for label in [fixed_axis, fixed_left, fixed_right, *diagram["X"]["two_spheres"]]:
        vertices = [0, *range(next_vertex, next_vertex + width)]
        next_vertex += width
        spheres[label] = vertices
        leftover.update(tuple(sorted(vertices[ids[v]] for v in face)) for face in axis)
    for cell in diagram["X"]["four_cells"]:
        terms = [(fixed_left, fixed_right, sign) if left is fixed_axis else (left, right, sign)
                 for left, right, sign in _terms(diagram, cell["attaching"], fixed_axis)]
        if not terms:
            continue
        local_spheres = {fixed_axis: 0}
        shape = tuple((local_spheres.setdefault(left, len(local_spheres)),
                       local_spheres.setdefault(right, len(local_spheres)), sign)
                      for left, right, sign in terms)
        build = cell_template if len(shape) <= 8 else cell_template.__wrapped__
        faces, covered, size = build(shape)
        labels = [0] + [v for name in local_spheres for v in spheres[name][1:]]
        leftover.difference_update(tuple(sorted(labels[v] for v in face)) for face in covered)
        labels.extend(range(next_vertex, next_vertex + size))
        next_vertex += size
        yield [sorted(labels[v] for v in face) for face in faces]
    yield [list(face) for face in sorted(leftover)]


def write_instance(circuit, output, original_labels=None, certificate=None):
    """Stream a dimension-six extension instance with a prescribed CP¹."""
    boundary, f = prescribed_boundary()
    bridge = []
    offset = 0
    pin_vertices = {v for v, _ in f}
    if certificate is not None:
        from cp2_transport import telescope
        bridge, new_boundary, new_f, offset = telescope(certificate)
        # The input-side target is a separate copy of CP10.
        bridge = maximal(
            bridge + list(_mapping_cylinder(boundary, {v: v + offset for v in pin_vertices}, dict(f)))
        )
        offset += len(pin_vertices)
        boundary, f = new_boundary, new_f
    if original_labels is not None:
        f = [(v, original_labels[w]) for v, w in f]
    output.write('{"X":[')
    first = True
    for group in _facet_groups(circuit):
        for face in group:
            if offset:
                if set(face) <= pin_vertices:
                    continue
                # The pinned vertices occupy the last part of the bridge.
                face = sorted(v + offset - len(pin_vertices) if v in pin_vertices else v + offset
                              for v in face)
            if not first:
                output.write(",")
            output.write(json.dumps(face, separators=(",", ":")))
            first = False
    for face in bridge:
        if not first:
            output.write(",")
        output.write(json.dumps(face, separators=(",", ":")))
        first = False
    output.write('],"A":' + json.dumps([sorted(face) for face in boundary]))
    output.write(',"f":' + json.dumps(f) + '}\n')



def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", nargs="?", type=Path)
    parser.add_argument("--target", action="store_true", help="emit the triangulated target")
    args = parser.parse_args()
    if args.target:
        print(json.dumps(standard_target()))
        return
    data = args.input.read_bytes() if args.input else sys.stdin.read()
    write_instance(json.loads(data), sys.stdout)


if __name__ == "__main__":
    main()
