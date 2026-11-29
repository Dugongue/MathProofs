"""Extract and polarize first relations in exact rational simplicial cohomology."""

from collections import Counter
from fractions import Fraction
from itertools import groupby, product
from math import factorial, gcd, lcm

from recognize import (
    SparseBasis, add_scaled, cohomology, component_facets, cup_products,
    free_hilbert, ordered_faces, parse_complex,
)


def _indecomposable_generators(faces, classes, decomposables, labels, relation_degree):
    generators = []
    coordinates = []
    for degree in range(1, min(len(classes), relation_degree)):
        span = decomposables[degree]
        for index, representative in enumerate(classes[degree]):
            independent, _ = span.add({index: 1}, {})
            if not independent:
                continue
            scale = lcm(*(Fraction(value).denominator for value in representative.values()))
            cocycle = [
                [[labels[v] for v in faces[degree][row]], int(scale * value)]
                for row, value in sorted(representative.items())
            ]
            generators.append({"id": len(generators), "degree": degree, "cocycle": cocycle})
            coordinates.append({index: scale})
    return generators, coordinates


def _words(degrees, limit):
    words = [[] for _ in range(limit + 1)]
    words[0].append(())
    for index, degree in enumerate(degrees):
        # Ascending admits further even copies. Descending uses each odd factor once.
        degrees_to_fill = (range(limit, degree - 1, -1) if degree % 2
                           else range(degree, limit + 1))
        for total in degrees_to_fill:
            words[total].extend(prefix + (index,) for prefix in words[total - degree])
    return sorted(words[limit])


def _graded_product(left, ld, right, rd, products):
    result = {}
    for i, a in left.items():
        for j, b in right.items():
            lhs, rhs = (ld, i), (rd, j)
            sign = 1
            if lhs > rhs:
                lhs, rhs = rhs, lhs
                if ld % 2 and rd % 2:
                    sign = -1
            add_scaled(result, products.get((lhs, rhs), {}), sign * a * b)
    return result


def _primitive_integer_terms(dependency, words):
    coefficients = [(i, Fraction(c)) for i, c in sorted(dependency.items())]
    denominator = lcm(*(c.denominator for _, c in coefficients))
    integers = [int(c * denominator) for _, c in coefficients]
    divisor = gcd(*integers)
    if integers[0] < 0:
        divisor = -divisor
    return [[list(words[i]), value // divisor] for (i, _), value in zip(coefficients, integers)]


def _relation_kernel(degrees, generator_coordinates, products, degree):
    words = _words(degrees, degree)
    basis = SparseBasis()
    dependencies = []
    for i, word in enumerate(words):
        first, *others = word
        image, total = generator_coordinates[first], degrees[first]
        for j in others:
            image = _graded_product(image, total, generator_coordinates[j], degrees[j], products)
            total += degrees[j]
            if not image:
                break
        independent, dependency = basis.add(image, {i: 1})
        if not independent:
            dependencies.append({"id": len(dependencies),
                                 "terms": _primitive_integer_terms(dependency, words)})
    return dependencies


def _distinct_permutations(values):
    counts = Counter(values)
    choices = sorted(counts)
    paths = [()]
    for _ in values:
        paths = [prefix + (v,) for prefix in paths for v in choices if prefix.count(v) < counts[v]]
    return paths


def _koszul(indices, degrees):
    odd = [index for index in indices if degrees[index] % 2]
    inv = sum(left > right for j, right in enumerate(odd) for left in odd[:j])
    return (-1) ** inv


def polarize(relations, generator_degrees, arity):
    """Polarize the prescribed word-length component, with graded signs.

    A relation has the `terms` format returned by `critical_tensors`.
    Each word lists generator IDs in nondecreasing order, and their
    degrees are in nondecreasing order by ID. Slots are ordered by degree.
    Repeated even factors contribute their factorial multiplicities.
    """
    blocks = {}
    for relation_index, relation in enumerate(relations):
        for word, coefficient in relation["terms"]:
            if len(word) != arity or not coefficient:
                continue
            degrees = tuple(generator_degrees[i] for i in word)
            multiplicity = 1
            for i, count in Counter(word).items():
                if generator_degrees[i] % 2 and count > 1:
                    raise ValueError("an odd generator cannot repeat in a nonzero word")
                multiplicity *= factorial(count)
            by_degree = [_distinct_permutations(tuple(indices))
                         for _, indices in groupby(word, key=generator_degrees.__getitem__)]
            tensor = blocks.setdefault(degrees, {})
            for slots in product(*by_degree):
                indices = tuple(i for group in slots for i in group)
                values = tensor.setdefault(indices, [0] * len(relations))
                values[relation_index] += coefficient * multiplicity * _koszul(indices, generator_degrees)

    tensors = []
    for degrees, entries in sorted(blocks.items()):
        active = [{"indices": list(indices), "values": values}
                  for indices, values in sorted(entries.items()) if any(values)]
        if active:
            tensors.append({"degrees": list(degrees), "entries": active})
    return tensors


def tensor_for_degrees(result, degrees):
    """Return the nonzero block in the desired slot order, or None."""
    degrees = list(degrees)
    places = sorted(range(len(degrees)), key=degrees.__getitem__)
    ordered_degrees = [degrees[p] for p in places]
    block = next((t for t in result["tensors"] if t["degrees"] == ordered_degrees), None)
    if block is None or degrees == ordered_degrees:
        return block
    positions = sorted(range(len(places)), key=places.__getitem__)
    sign = _koszul(positions, ordered_degrees)
    entries = [{"indices": [entry["indices"][i] for i in positions],
                "values": [sign * c for c in entry["values"]]} for entry in block["entries"]]
    return {"degrees": degrees, "entries": sorted(entries, key=lambda entry: entry["indices"])}


def evaluate_tensor(tensor, vectors):
    """Evaluate one sparse block on generator-coordinate maps, slot by slot."""
    if len(vectors) != len(tensor["degrees"]):
        raise ValueError("one coordinate map is required for each tensor slot")
    value = [0] * len(tensor["entries"][0]["values"])
    for entry in tensor["entries"]:
        scale = 1
        for vector, index in zip(vectors, entry["indices"]):
            scale *= vector.get(index, 0)
            if not scale:
                break
        if scale:
            for i, coefficient in enumerate(entry["values"]):
                value[i] += scale * coefficient
    return value


def critical_tensors(data):
    """Return cocycles, integral kernel relations, and minimum-arity tensors.

    The input syntax is `recognize`'s and assumes a simply connected target.
    A relation-free input returns None. The result is JSON serializable.
    Relation coefficients use the returned integral generator cocycles.
    """
    labels, facets = parse_complex(data)
    if len(component_facets(facets, len(labels))) != 1:
        raise ValueError("the target must be connected and nonempty")
    faces = ordered_faces(facets)
    indices = [{face: i for i, face in enumerate(layer)} for layer in faces]
    classes, projections = cohomology(faces, indices)
    betti = [len(layer) for layer in classes]
    if len(betti) > 1 and betti[1]:
        raise ValueError("the target must satisfy the simple-connectivity promise")
    ranks, table = cup_products(faces, indices, classes, projections, include_table=True)
    indecomposables = [0] + [betti[d] - ranks[d] for d in range(1, len(faces))]
    top = max(d for d, rank in enumerate(betti) if rank)
    free = free_hilbert(indecomposables, 2 * top)
    relation_degree = next((d for d, dimension in enumerate(free)
                            if dimension > (betti[d] if d < len(betti) else 0)), None)
    if relation_degree is None:
        return None

    products = {}
    decomposables = [SparseBasis() for _ in faces]
    for row in table:
        left, right = tuple(row["left"]), tuple(row["right"])
        value = {i: Fraction(entry) for i, entry in row["value"]}
        products[left, right] = value
        decomposables[left[0] + right[0]].add(value, {})
    generators, coordinates = _indecomposable_generators(
        faces, classes, decomposables, labels, relation_degree,
    )
    degrees = [generator["degree"] for generator in generators]
    relations = _relation_kernel(degrees, coordinates, products, relation_degree)
    rank = betti[relation_degree] if relation_degree < len(betti) else 0
    if len(relations) != free[relation_degree] - rank:
        raise ArithmeticError("inconsistent first-relation kernel dimension")
    arity = min(len(word) for relation in relations for word, _ in relation["terms"])
    return {"relation_degree": relation_degree, "arity": arity,
            "generators": generators, "relations": relations,
            "tensors": polarize(relations, degrees, arity)}
