"""Extract the finite witnesses used by the integral extension reduction."""

from itertools import count, product

from bilinear import _lattice_split, analyze_pairing
from generic_cells import degree_cylinder_data, fat_wedge, maximal, product_attaching, sphere, subdivide_map, subdivision
from generic_facets import glued_sum, Names, translate
from sphere_facets import _mapping_cylinder
from positive import positive_stages


def _lift_orientation(facet, refinement):
    ordered = sorted(facet)
    lifts = [refinement[tuple(ordered[:k])] for k in range(1, len(ordered) + 1)]
    inversions = sum(v > w for i, v in enumerate(facet) for w in facet[i + 1:])
    if inversions % 2:
        lifts[0], lifts[1] = lifts[1], lifts[0]
    return tuple(lifts)


def _axis_data(dim, witness, k, index):
    original = witness["factor_axis_maps"][k][index]
    block = sphere(dim)
    inclusion = {v: witness["product_names"][tuple(original[v] if j == k else 0
                                                   for j in range(len(witness["axes"])))]
                 for v in range(dim + 2)}
    last = {v: v for v in inclusion}
    for names in witness["subdivisions"]:
        _, local_names = subdivision(block)
        block, inclusion = subdivide_map(block, inclusion, names)
        last = {v: last[max(face)] for face, v in local_names.items()}
    return block, sorted(last.items()), sorted((v, witness["map"][w]) for v, w in inclusion.items())


def _input_instance(dim, scale, annihilator, axis):
    base = sphere(dim)
    refinement, last, prescribed = axis
    names = Names()
    raw = names.copy(base)
    exposed = names.copy(base)
    boundary = names.copy(refinement)
    collar, low, high = degree_cylinder_data(dim, scale * annihilator, annihilator)
    middle = names.copy(collar)
    faces = translate(base, raw) + translate(base, exposed)
    boundary_facets = translate(refinement, boundary)
    faces.extend(boundary_facets)
    faces.extend(_mapping_cylinder(refinement, boundary, {v: exposed[w] for v, w in last}))
    faces.extend(_mapping_cylinder(collar, middle, {v: exposed[w] for v, w in low.items()}))
    faces.extend(_mapping_cylinder(collar, middle, {v: raw[w] for v, w in high.items()}))
    return {"X": maximal(faces), "A": maximal(boundary_facets),
            "f": sorted((boundary[v], w) for v, w in prescribed)}


def _input_annihilator(target, degrees, witness):
    scale = witness["multiple"]
    if scale == 1:
        return 1
    axes = [(dim, _axis_data(dim, witness, k, i))
            for k, dim in enumerate(degrees[:2])
            for i in range(len(witness["axes"][k]))]

    def instances(candidate):
        return [_input_instance(dim, scale, candidate, data) for dim, data in axes]

    return _find_common_exponent(target, instances)


def _find_common_exponent(target, instances):
    active = {}
    for exponent in count(1):
        active[exponent] = [positive_stages(target, i["X"], i["A"], i["f"])
                            for i in instances(exponent)]
        for candidate, pending in active.items():
            pending[:] = [search for search in pending if not next(search)]
            if not pending:
                return candidate


def _torsion_exponent(target, tensor, block, orientation, maps):
    rows = [[entry for row in matrix for entry in row] for matrix in tensor]
    _, relations = _lattice_split(len(maps), rows)
    if not relations:
        return 1
    def instances(exponent):
        output = []
        for relation in relations:
            terms = [(1 if a > 0 else -1, dict(mapping))
                     for a, mapping in zip(relation, maps, strict=True)
                     for _ in range(abs(a) * exponent)]
            output.append(glued_sum(block, orientation, terms, Names()))
        return output

    return _find_common_exponent(target, instances)


def extract(target):
    """Compute a nonzero pairing and its geometric data from a hard target."""
    from number_field_ring import imaginary_quadratic_ideal
    from rational_tensor import critical_tensors, evaluate_tensor
    from spherical_lattice import extract_lattice

    target = [list(face) for face in target]
    obstruction = critical_tensors(target)
    if obstruction is None:
        raise ValueError("Target has rational H-space type")
    lattices = {}
    first = None
    imaginary_quadratic = None
    for block in obstruction["tensors"]:
        degrees = block["degrees"]
        for dim in set(degrees) - lattices.keys():
            records = [g for g in obstruction["generators"] if g["degree"] == dim]
            cocycles = [{tuple(face): value for face, value in g["cocycle"]} for g in records]
            lattice = extract_lattice(target, dim, cocycles)
            lattice["cocycles"] = cocycles
            lattice["ids"] = [g["id"] for g in records]
            lattices[dim] = lattice
        vectors = [[dict(zip(lattices[dim]["ids"], col, strict=True))
                    for col in lattices[dim]["basis"]] for dim in degrees]
        for fixed in product(*(range(len(row)) for row in vectors[2:])):
            constants = [row[i] for row, i in zip(vectors[2:], fixed, strict=True)]
            values = [[evaluate_tensor(block, [u, v, *constants])
                       for v in vectors[1]] for u in vectors[0]]
            if not any(c for row in values for entry in row for c in entry):
                continue
            tensor = [[[entry[i] for entry in row] for row in values]
                      for i in range(len(values[0][0]))]
            arithmetic = analyze_pairing(tensor)
            if arithmetic["factor"] is not None:
                return _build(target, degrees, fixed, tensor, lattices)
            if imaginary_quadratic is None and imaginary_quadratic_ideal(arithmetic) is not None:
                imaginary_quadratic = (degrees, fixed, tensor)
            if first is None:
                first = (degrees, fixed, tensor)
    if first is None:
        raise ArithmeticError("No nonzero polarized tensor in the first relation")
    return _build(target, *(imaginary_quadratic or first), lattices)


def _build(target, degrees, fixed, tensor, lattices):
    from fat_witness import find_fat_witness

    witness = find_fat_witness(target, degrees, lattices)
    _, target_names = fat_wedge([sphere(dim) for dim in degrees])
    standard_maps = [{v: v for v in range(dim + 2)} for dim in degrees]
    original_top, into_fat, orientation = product_attaching(degrees, target_names, standard_maps)
    top = original_top
    refinements = []
    for _ in witness["subdivisions"]:
        top, names = subdivision(top)
        refinements.append(names)
        orientation = _lift_orientation(orientation, names)
        into_fat = {v: into_fat[max(face)] for face, v in names.items()}

    maps = []
    for i, j in product(range(len(tensor[0])), range(len(tensor[0][0]))):
        summands = [witness["factor_axis_maps"][k][b] for k, b in enumerate((i, j, *fixed))]
        domain, to_universal, _ = product_attaching(degrees, witness["product_names"], summands)
        if domain != original_top:
            raise ArithmeticError("Attaching spheres use inconsistent triangulations")
        for names, upper in zip(refinements, witness["subdivisions"], strict=True):
            to_universal = {v: upper[tuple(sorted({to_universal[a] for a in face}))]
                            for face, v in names.items()}
        output = sorted((v, witness["map"][w]) for v, w in to_universal.items())
        maps.append((i, j, output))
    exponent = _torsion_exponent(target, tensor, top, orientation, [f for _, _, f in maps])
    input_annihilator = _input_annihilator(target, degrees, witness)
    return {"input_annihilator": input_annihilator, "tensor": tensor, "top": top, "orientation": orientation,
            "top_map": sorted(into_fat.items()), "scale": witness["multiple"],
            "degrees": degrees, "exponent": exponent, "outputs": maps,
            "fixed_axes": [_axis_data(dim, witness, k, fixed[k - 2])
                           for k, dim in enumerate(degrees[2:], 2)]}
