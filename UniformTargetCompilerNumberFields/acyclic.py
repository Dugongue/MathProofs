"""Exact integral acyclicity of finite abstract simplicial complexes."""

from itertools import combinations


def _swap_columns(matrix, first, second):
    for row in matrix:
        row[first], row[second] = row[second], row[first]


def _isolate_pivot(matrix, index):
    """Clear a pivot row and column with integer Euclidean operations."""
    height = len(matrix)
    width = len(matrix[0])
    while True:
        pivot_row = matrix[index]
        pivot = pivot_row[index]
        for row_index in range(index + 1, height):
            row = matrix[row_index]
            quotient = row[index] // pivot
            if quotient:
                for column in range(index, width):
                    row[column] -= quotient * pivot_row[column]
            if row[index]:
                matrix[index], matrix[row_index] = row, pivot_row
                break
        else:
            for column in range(index + 1, width):
                quotient = pivot_row[column] // pivot
                if quotient:
                    for row_index in range(index, height):
                        row = matrix[row_index]
                        row[column] -= quotient * row[index]
                if pivot_row[column]:
                    _swap_columns(matrix, index, column)
                    break
            else:
                return abs(pivot)


def _saturated_image_rank(matrix):
    """Return the rank of an integer matrix, or None if its cokernel has torsion.

    The matrix is consumed by unimodular row and column operations. Once
    isolated, a nonunit pivot gives a nontrivial cyclic summand of the
    cokernel. Divisibility ordering of the diagonal is unnecessary.
    """
    if not matrix:
        return 0
    height = len(matrix)
    width = len(matrix[0])
    for index in range(min(height, width)):
        entry = next(
            ((row, column) for row in range(index, height)
             for column in range(index, width) if matrix[row][column]),
            None,
        )
        if entry is None:
            return index
        row, column = entry
        matrix[index], matrix[row] = matrix[row], matrix[index]
        _swap_columns(matrix, index, column)
        if _isolate_pivot(matrix, index) != 1:
            return None
    return min(height, width)


def is_integrally_acyclic(facets):
    """Test whether all reduced integral homology groups vanish.

    Facets use labels from one totally ordered set. A connected,
    rationally acyclic complex passes exactly when every integral
    boundary matrix has torsion-free cokernel.
    """
    facets = [tuple(sorted(face)) for face in facets if face]
    if not facets:
        return False
    faces = [set() for _ in range(max(map(len, facets)))]
    for facet in facets:
        for degree in range(len(facet)):
            faces[degree].update(combinations(facet, degree + 1))

    rank_below = 0
    for degree in range(1, len(faces)):
        lower = {face: i for i, face in enumerate(sorted(faces[degree - 1]))}
        higher = sorted(faces[degree])
        boundary = [[0] * len(higher) for _ in lower]
        for column, face in enumerate(higher):
            for dropped in range(len(face)):
                row = lower[face[:dropped] + face[dropped + 1 :]]
                boundary[row][column] = (-1) ** dropped
        rank = _saturated_image_rank(boundary)
        if rank is None or rank != len(lower) - rank_below - int(degree == 1):
            return False
        rank_below = rank

    return rank_below == len(faces[-1]) - int(len(faces) == 1)
