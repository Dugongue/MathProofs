"""Assemble dimension-bounded extension instances from explicit pairing data."""

from collections import Counter
from itertools import combinations
import json

from generic_cells import degree_cylinder_data, fat_wedge, maximal, product_attaching, sphere, vertices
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
    return [(key, 1 if coeff > 0 else -1) for key, coeff in terms.items()
            for _ in range(abs(coeff) * exponent)]


def compile_system(data, system):
    """Return exact facets for a system in the original, unquotiented pairing.

    The certificate provides a common top boundary block, its map to the
    standard fat wedge, a map for every pairing output, a certified scaling
    degree for inputs, and a common annihilator for relations among outputs.
    """
    dims = data["degrees"]
    blocks = [sphere(n) for n in dims]
    exposed, fat_names = fat_wedge(blocks)
    block, into_fat = data["top"], dict(data["top_map"])
    orientation = data["orientation"]
    rhs = {(i, j): dict(mapping) for i, j, mapping in data["outputs"]}
    axes = [{v: fat_names[tuple(v if j == k else 0 for j in range(len(dims)))]
             for v in vertices(blocks[k])} for k in range(len(dims))]
    name = Names()
    faces, boundary, pins, assigned = [], [], {}, {}

    for k, all_variables in enumerate((system["left_variables"], system["right_variables"])):
        for wire in all_variables:
            raw = name.copy(blocks[k], basepoint=0)
            faces.extend(translate(blocks[k], raw))
            if data["scale"] == 1:
                assigned[k, wire] = raw
                continue
            lifted = name.copy(blocks[k], basepoint=0)
            assigned[k, wire] = lifted
            faces.extend(translate(blocks[k], lifted))
            k_input = data["input_annihilator"]
            collar, low, high = degree_cylinder_data(dims[k], k_input * data["scale"], k_input)
            names = name.copy(collar)
            faces.extend(_mapping_cylinder(collar, names, {v: raw[w] for v, w in high.items()}))
            faces.extend(_mapping_cylinder(collar, names, {v: lifted[w] for v, w in low.items()}))

    for k, (refined, last, mapping) in enumerate(data["fixed_axes"], 2):
        raw = name.copy(blocks[k], basepoint=0)
        assigned[k, None] = raw
        upper = name.copy(refined)
        boundary.extend(translate(refined, upper))
        pins.update((upper[v], w) for v, w in mapping)
        faces.extend(translate(blocks[k], raw))
        faces.extend(_mapping_cylinder(refined, upper, {v: raw[w] for v, w in last}))

    for equation in system["equations"]:
        coeffs = Counter()
        for u, v, n in equation["terms"]:
            coeffs[u, v] += n
        targets = Counter()
        for i, j, n in equation["rhs_basis"]:
            targets[i, j] -= n
        terms = []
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
            boundary.extend(translate(block, prescribed))
            pins.update((prescribed[v], w) for v, w in rhs[ij].items())
            terms.append((sign, prescribed))
        if not terms:
            continue
        manifold, rims = signed_rims(block, orientation, terms)
        internal = name.copy(manifold)
        faces.extend(translate(manifold, internal))
        for rim, mapping in rims:
            faces.extend(_mapping_cylinder(block, {v: internal[w] for v, w in rim.items()}, mapping))
    faces.extend(boundary)
    return {"X": maximal(faces), "A": maximal(boundary), "f": sorted(pins.items())}


def write_instance(data, system, output, labels):
    instance = compile_system(data, system)
    instance["f"] = [[v, labels[w]] for v, w in instance["f"]]
    json.dump(instance, output, separators=(",", ":"))
    output.write("\n")
