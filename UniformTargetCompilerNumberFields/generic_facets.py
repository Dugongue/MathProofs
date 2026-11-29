"""Assemble dimension-bounded extension instances from explicit pairing data."""

from collections import Counter
from itertools import chain
import json
import os
import shutil
import tempfile

from generic_cells import degree_cylinder_data, fat_wedge, maximal, sphere, vertices
from junction import junction
from sphere_facets import _mapping_cylinder


def signed_rims(block, oriented_facet, terms):
    """Take a punctured sphere with one appropriately oriented rim per term."""
    junction_faces, rims = junction(block, oriented_facet, len(terms), [sign for sign, _ in terms])
    return junction_faces, [(rim, target_map) for rim, (_, target_map) in zip(rims, terms, strict=True)]


class Names:
    def __init__(self):
        self.next = 1

    def copy(self, facets, basepoint=None):
        labels = {}
        for v in vertices(facets):
            if v == basepoint:
                labels[v] = 0
            else:
                labels[v] = self.next
                self.next += 1
        return labels


def translate(facets, names):
    return [[names[v] for v in face] for face in facets]


def glued_sum(block, orientation, summands, names):
    """A null test for a sum of already prescribed sphere maps."""
    if not summands:
        return {"X": [], "A": [], "f": []}
    faces, rims = signed_rims(block, orientation, summands)
    labels = names.copy(faces)
    boundary = []
    f = []
    for rim, image in rims:
        local = {v: labels[w] for v, w in rim.items()}
        boundary.extend(translate(block, local))
        f.extend((local[v], value) for v, value in image.items())
    return {"X": maximal(translate(faces, labels)), "A": maximal(boundary),
            "f": sorted(f)}


def _repetitions(terms, exponent):
    for key, coefficient in terms.items():
        sign = 1 if coefficient > 0 else -1
        for _ in range(abs(coefficient) * exponent):
            yield key, sign


def _assembly(data, system):
    """Build the shared base and a lazy sequence of private row complexes."""
    dims = data["degrees"]
    blocks = [sphere(n) for n in dims]
    exposed, fat_names = fat_wedge(blocks)
    block, into_fat = data["top"], dict(data["top_map"])
    orientation = data["orientation"]
    rhs = {(i, j): dict(mapping) for i, j, mapping in data["outputs"]}
    axes = [{v: fat_names[tuple(v if j == k else 0 for j in range(len(dims)))]
             for v in vertices(blocks[k])} for k in range(len(dims))]
    name = Names()
    base, boundary, pins, assigned = [], [], {}, {}

    for k, all_variables in enumerate((system["left_variables"], system["right_variables"])):
        for wire in all_variables:
            raw = name.copy(blocks[k], basepoint=0)
            base.extend(translate(blocks[k], raw))
            if data["scale"] == 1:
                assigned[k, wire] = raw
                continue
            lifted = name.copy(blocks[k], basepoint=0)
            assigned[k, wire] = lifted
            base.extend(translate(blocks[k], lifted))
            k_input = data["input_annihilator"]
            collar, low, high = degree_cylinder_data(dims[k], k_input * data["scale"], k_input)
            names = name.copy(collar)
            base.extend(_mapping_cylinder(collar, names, {v: raw[w] for v, w in high.items()}))
            base.extend(_mapping_cylinder(collar, names, {v: lifted[w] for v, w in low.items()}))

    for k, (refined, last, mapping) in enumerate(data["fixed_axes"], 2):
        raw = name.copy(blocks[k], basepoint=0)
        assigned[k, None] = raw
        upper = name.copy(refined)
        boundary.extend(translate(refined, upper))
        pins.update((upper[v], w) for v, w in mapping)
        base.extend(translate(blocks[k], raw))
        base.extend(_mapping_cylinder(refined, upper, {v: raw[w] for v, w in last}))

    def row(equation):
        coeffs = Counter()
        for u, v, n in equation["terms"]:
            coeffs[u, v] += n
        targets = Counter()
        for i, j, n in equation["rhs_basis"]:
            targets[i, j] -= n

        faces, rim_faces, rim_pins, terms = [], [], {}, []
        for (u, v), sign in _repetitions(coeffs, data["exponent"]):
            # Separate internal copies, even for repeated terms.
            internal = name.copy(exposed, basepoint=0)
            faces.extend(translate(exposed, internal))
            for k, wire in enumerate((u, v, *(None for _ in dims[2:]))):
                attached = {w: internal[z] for w, z in axes[k].items()}
                faces.extend(_mapping_cylinder(blocks[k], attached, assigned[k, wire]))
            terms.append((sign, {v: internal[w] for v, w in into_fat.items()}))
        for ij, sign in _repetitions(targets, data["exponent"]):
            prescribed = name.copy(block)
            rim_faces.extend(translate(block, prescribed))
            rim_pins.update((prescribed[v], w) for v, w in rhs[ij].items())
            terms.append((sign, prescribed))
        if terms:
            manifold, rims = signed_rims(block, orientation, terms)
            internal = name.copy(manifold)
            faces.extend(translate(manifold, internal))
            for rim, mapping in rims:
                faces.extend(_mapping_cylinder(block, {v: internal[w] for v, w in rim.items()}, mapping))
        return maximal(chain(faces, rim_faces)), maximal(rim_faces), sorted(rim_pins.items())

    shared = name.next
    return shared, maximal(chain(base, boundary)), maximal(boundary), sorted(pins.items()), (
        row(equation) for equation in system["equations"]
    )


def _uncovered(common, covered):
    """Return the common facets which remain maximal after all row attachments."""
    incidence = {}
    for face in covered:
        containing = frozenset(face)
        for vertex in face:
            incidence.setdefault(vertex, []).append(containing)
    for face in common:
        choices = min((incidence.get(vertex, ()) for vertex in face), key=len)
        if not choices or not any(frozenset(face) <= larger for larger in choices):
            yield face


def _parts(data, system):
    shared, base, boundary, pins, rows = _assembly(data, system)
    yield (), boundary, pins
    pure, covered = set(), set()
    for faces, boundary, pins in rows:
        private = []
        for face in faces:
            if face[-1] < shared:
                pure.add(face)
                continue
            common = tuple(v for v in face if v < shared)
            if common:
                covered.add(common)
            private.append(face)
        # A facet with a private vertex cannot be contained in another row.
        # The prescribed rim vertices are private too, so A has no cross-row
        # inclusions to check.
        yield private, boundary, pins
    common_facets = maximal(chain(base, pure)) if pure else base
    yield _uncovered(common_facets, covered), (), ()


def compile_system(data, system):
    """Return sorted maximal facets and the map for the original pairing system."""
    x, a, f = [], [], []
    for faces, boundary, pins in _parts(data, system):
        x.extend(faces)
        a.extend(boundary)
        f.extend(pins)
    return {"X": sorted(x), "A": sorted(a), "f": sorted(f)}


def _write_rows(output, rows, first):
    for row in rows:
        if not first:
            output.write(",")
        output.write(json.dumps(row, separators=(",", ":")))
        first = False
    return first


def write_instance(data, system, output, labels, *, scratch_dir=None):
    """Write exact facets row by row, with two temporary boundary streams.

    Set scratch_dir or MATHPROOF_GEOMETRY_SCRATCH to place the temporary
    files on a chosen volume. X facets are in deterministic row order,
    followed by any shared facets untouched by the attachments.
    """
    if scratch_dir is None:
        scratch_dir = os.environ.get("MATHPROOF_GEOMETRY_SCRATCH")
    files = {"mode": "w+", "encoding": "utf-8", "dir": scratch_dir}
    with tempfile.TemporaryFile(**files) as boundary_out, tempfile.TemporaryFile(**files) as map_out:
        output.write('{"X":[')
        first_x = first_a = first_f = True
        for faces, boundary, pins in _parts(data, system):
            first_x = _write_rows(output, faces, first_x)
            first_a = _write_rows(boundary_out, boundary, first_a)
            first_f = _write_rows(map_out, ((v, labels[w]) for v, w in pins), first_f)
        output.write('],"A":[')
        boundary_out.seek(0)
        shutil.copyfileobj(boundary_out, output)
        output.write('],"f":[')
        map_out.seek(0)
        shutil.copyfileobj(map_out, output)
        output.write("]}\n")
