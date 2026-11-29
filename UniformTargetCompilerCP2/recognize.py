"""Recognize the rational H-space branch under the simple-connectivity promise.

Input is a JSON object with an ordered "vertices" list and "maximal_simplices",
or a bare facet list using homogeneous integer or string labels in natural order.
Declared vertices absent from the facets are isolated. The program accepts
nonmaximal and repeated faces as generators of the same complex.

Disconnected input is reported component by component. H^1 detects some
failures of simple connectivity. A vanishing H^1 is only a necessary condition.
"""

import argparse
from fractions import Fraction
from itertools import combinations
import json
from pathlib import Path
import sys


def add_scaled(vector, other, scale):
    """Add a multiple of a sparse vector in place."""
    for index, coefficient in other.items():
        total = vector.get(index, 0) + scale * coefficient
        if total:
            vector[index] = total
        else:
            vector.pop(index, None)


class SparseBasis:
    """An echelon basis with additional coordinate or preimage labels."""

    def __init__(self):
        self.rows = {}

    def reduce(self, vector):
        remainder = dict(vector)
        labels = {}
        while remainder:
            pivot = min(remainder)
            row = self.rows.get(pivot)
            if row is None:
                break
            scale = remainder[pivot]
            values, coordinates = row
            add_scaled(remainder, values, -scale)
            add_scaled(labels, coordinates, scale)
        return remainder, labels

    def add(self, vector, labels):
        remainder, used_labels = self.reduce(vector)
        residual_labels = dict(labels)
        add_scaled(residual_labels, used_labels, -1)
        if not remainder:
            return False, residual_labels
        pivot = min(remainder)
        inverse = Fraction(1) / remainder[pivot]
        self.rows[pivot] = (
            {index: value * inverse for index, value in remainder.items()},
            {index: value * inverse for index, value in residual_labels.items()},
        )
        return True, residual_labels


def parse_complex(data):
    if isinstance(data, dict):
        if "maximal_simplices" not in data:
            raise ValueError('missing "maximal_simplices"')
        declared = data.get("vertices")
        facets = data["maximal_simplices"]
    else:
        declared = None
        facets = data
    if not isinstance(facets, list) or any(not isinstance(face, list) for face in facets):
        raise ValueError("maximal simplices must be a list of vertex lists")
    if declared is not None and not isinstance(declared, list):
        raise ValueError("vertices must be an ordered list")
    used = [label for face in facets for label in face]
    labels = used if declared is None else used + declared
    if any(type(label) not in (int, str) for label in labels):
        raise ValueError("vertex labels must be integers or strings")
    if declared is None:
        if len({type(label) for label in used}) > 1:
            raise ValueError("mixed types require an explicit vertex order")
        declared = sorted(set(used))
    index = {label: position for position, label in enumerate(declared)}
    if len(index) != len(declared):
        raise ValueError("vertices must be distinct")
    normalized = set()
    for face in facets:
        if len(set(face)) != len(face):
            raise ValueError("a simplex repeats a vertex")
        if any(label not in index for label in face):
            raise ValueError("a simplex uses an undeclared vertex")
        if face:
            normalized.add(tuple(sorted(index[label] for label in face)))
    normalized.update((vertex,) for vertex in range(len(declared)))
    return declared, sorted(normalized)


def component_facets(facets, vertex_count):
    parents = list(range(vertex_count))

    def find(vertex):
        while parents[vertex] != vertex:
            parents[vertex] = parents[parents[vertex]]
            vertex = parents[vertex]
        return vertex

    for facet in facets:
        root = find(facet[0])
        for vertex in facet[1:]:
            parents[find(vertex)] = root

    groups = {}
    for facet in facets:
        groups.setdefault(find(facet[0]), []).append(facet)
    return sorted(groups.values(), key=lambda group: min(facet[0] for facet in group))


def ordered_faces(facets):
    faces = [set() for _ in range(max(map(len, facets)))]
    for facet in facets:
        for degree in range(len(facet)):
            faces[degree].update(combinations(facet, degree + 1))
    return [sorted(layer) for layer in faces]


def coboundary_columns(faces, indices, degree):
    """Columns of the coboundary C^degree -> C^(degree+1)."""
    columns = [{} for _ in faces[degree]]
    if degree + 1 < len(faces):
        for row, simplex in enumerate(faces[degree + 1]):
            for dropped in range(len(simplex)):
                face = simplex[:dropped] + simplex[dropped + 1 :]
                columns[indices[degree][face]][row] = (-1) ** dropped
    return columns


def cohomology(faces, indices):
    """Cohomology representatives and projections modulo coboundaries."""
    incoming = []
    representatives = []
    projections = []
    for degree in range(len(faces)):
        outgoing = coboundary_columns(faces, indices, degree)
        projection = SparseBasis()
        for column in incoming:
            projection.add(column, {})
        column_space = SparseBasis()
        classes = []
        for location, column in enumerate(outgoing):
            independent, dependency = column_space.add(column, {location: 1})
            if independent:
                continue
            independent, _ = projection.add(dependency, {len(classes): 1})
            if independent:
                classes.append(dependency)
        representatives.append(classes)
        projections.append(projection)
        incoming = outgoing
    return representatives, projections


def cup_products(faces, indices, representatives, projections, include_table):
    """Take Alexander–Whitney products on representatives and project exactly."""
    dimensions = len(faces)
    decomposables = [SparseBasis() for _ in faces]
    table = []
    for left_degree in range(1, dimensions):
        left_classes = representatives[left_degree]
        if not left_classes:
            continue
        for right_degree in range(left_degree, dimensions - left_degree):
            right_classes = representatives[right_degree]
            target_degree = left_degree + right_degree
            if not right_classes or not representatives[target_degree]:
                continue
            split = [
                (
                    indices[left_degree][simplex[: left_degree + 1]],
                    indices[right_degree][simplex[left_degree:]],
                )
                for simplex in faces[target_degree]
            ]
            for left_index, left in enumerate(left_classes):
                first_right = left_index if left_degree == right_degree else 0
                for right_index in range(first_right, len(right_classes)):
                    right = right_classes[right_index]
                    cochain = {}
                    for row, (front, back) in enumerate(split):
                        value = left.get(front, 0) * right.get(back, 0)
                        if value:
                            cochain[row] = value
                    rest, coordinates = projections[target_degree].reduce(cochain)
                    if rest:
                        raise ArithmeticError("cup of cocycles did not project to cohomology")
                    if coordinates:
                        decomposables[target_degree].add(coordinates, {})
                        if include_table:
                            table.append(
                                {
                                    "left": [left_degree, left_index],
                                    "right": [right_degree, right_index],
                                    "value": [
                                        [index, str(value)]
                                        for index, value in sorted(coordinates.items())
                                    ],
                                }
                            )
    return [len(basis.rows) for basis in decomposables], table


def free_hilbert(indecomposables, limit):
    counts = [1] + [0] * limit
    for degree, number in enumerate(indecomposables[1:], 1):
        for _ in range(number):
            if degree % 2:
                # One copy of an odd generator at most.
                indices = range(limit, degree - 1, -1)
            else:
                # Ascending updates count all powers of an even generator.
                indices = range(degree, limit + 1)
            for index in indices:
                counts[index] += counts[index - degree]
    return counts


def recognize_component(facets, vertex_labels, include_table):
    faces = ordered_faces(facets)
    indices = [{face: i for i, face in enumerate(layer)} for layer in faces]
    representatives, projections = cohomology(faces, indices)
    betti = [len(layer) for layer in representatives]
    decomposables, table = cup_products(
        faces, indices, representatives, projections, include_table
    )
    indecomposables = [0] + [
        betti[degree] - decomposables[degree] for degree in range(1, len(faces))
    ]
    top = max(degree for degree, rank in enumerate(betti) if rank)
    limit = 2 * top
    dimensions = free_hilbert(indecomposables, limit)
    first_relation = None
    for degree, free_rank in enumerate(dimensions):
        cohomology_rank = betti[degree] if degree < len(betti) else 0
        if free_rank < cohomology_rank:
            raise ArithmeticError("graded free algebra failed to surject onto cohomology")
        if free_rank > cohomology_rank:
            first_relation = degree
            break

    rational_h1_obstruction = len(betti) > 1 and betti[1] > 0
    branch = None
    first_failure = None
    if not rational_h1_obstruction:
        branch = "rational_h_space" if first_relation is None else "non_rational_h_space"
        if first_relation is not None:
            first_failure = first_relation - 1

    result = {
        "vertices": [vertex_labels[face[0]] for face in faces[0]],
        "dimension": len(faces) - 1,
        "face_counts": [len(layer) for layer in faces],
        "betti_numbers": betti,
        "indecomposable_dimensions": indecomposables,
        "top_rational_cohomology_degree": top,
        "comparison_degree_limit": limit,
        "first_relation_degree": first_relation,
        "rational_h1_obstruction": rational_h1_obstruction,
        "branch_if_simply_connected": branch,
        "first_failing_postnikov_degree_if_simply_connected": first_failure,
    }
    if first_relation is not None:
        result["free_dimension_at_first_relation"] = dimensions[first_relation]
        result["cohomology_dimension_at_first_relation"] = (
            betti[first_relation] if first_relation < len(betti) else 0
        )
    if include_table:
        result["cup_products"] = table
    return result


def recognize(data, include_cup_table=False):
    """Return an exact report. A connected input has its summary at top level."""
    vertices, facets = parse_complex(data)
    groups = component_facets(facets, len(vertices))
    summaries = [
        recognize_component(group, vertices, include_cup_table) for group in groups
    ]
    result = {"connected": len(groups) == 1, "component_count": len(groups)}
    if len(groups) == 1:
        result.update(summaries[0])
    else:
        result["components"] = summaries
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", help="path to a JSON complex, or - for standard input")
    parser.add_argument(
        "--cup-table",
        action="store_true",
        help="include nonzero positive-degree basis products in one factor order",
    )
    args = parser.parse_args()
    try:
        source = sys.stdin.read() if args.input == "-" else Path(args.input).read_text(
            encoding="utf-8-sig"
        )
        report = recognize(json.loads(source), include_cup_table=args.cup_table)
    except (OSError, ValueError) as exc:
        parser.error(str(exc))
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
