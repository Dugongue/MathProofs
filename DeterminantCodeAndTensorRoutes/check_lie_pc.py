"""Finite controls for adjoint graph pencils and six cyclic FGS layouts."""

from dataclasses import dataclass
from itertools import permutations


PRIME = 3
ADJOINT = (
    ((0, 1, -2), (1, 2, 1)),
    ((0, 0, 2), (2, 2, -2)),
    ((1, 0, -1), (2, 1, 2)),
)


@dataclass
class Array:
    parts: list
    entries: dict

    @property
    def shape(self):
        return [sum(len(part) for part in axis) for axis in self.parts]


def anchor_parts(length):
    return [list(range(length)), [length]]


def graph_array(n, edges, add_vertices):
    coeffs = 3 * n
    offset_edges = coeffs if add_vertices else 0
    ambient = offset_edges + 9 * len(edges)
    entries = {}
    if add_vertices:
        for vertex in range(n):
            start = 3 * vertex
            for basis, action in enumerate(ADJOINT):
                for row, col, value in action:
                    entries[start + basis, start + col, start + row] = value % PRIME
    for index, (left, right) in enumerate(edges):
        start = offset_edges + 9 * index
        for basis, action in enumerate(ADJOINT):
            for row, col, value in action:
                for other in range(3):
                    entries[3 * left + basis, start + 3 * col + other,
                            start + 3 * row + other] = value % PRIME
                    entries[3 * right + basis, start + 3 * other + col,
                            start + 3 * other + row] = value % PRIME
    for index in range(ambient + 1):
        entries[coeffs, index, index] = 1
    return Array([anchor_parts(coeffs), anchor_parts(ambient), anchor_parts(ambient)],
                 entries)


def rank(rows):
    pivots = {}
    for row in rows.values():
        row = dict(row)
        while row:
            leading = min(row)
            if leading not in pivots:
                scale = pow(row[leading], -1, PRIME)
                pivots[leading] = {k: v * scale % PRIME for k, v in row.items()}
                break
            multiple = row[leading]
            for key, value in pivots[leading].items():
                residue = (row.get(key, 0) - multiple * value) % PRIME
                if residue:
                    row[key] = residue
                else:
                    row.pop(key, None)
    return len(pivots)


def check_representations(n, edges, add_vertices):
    array = graph_array(n, edges, add_vertices)
    coeffs, ambient, _ = (size - 1 for size in array.shape)
    vectorized = {}
    rows = {}
    columns = {}
    diagonals = [[0] * ambient for _ in range(n)]
    for (basis, col, row), value in array.entries.items():
        if basis == coeffs:
            continue
        vectorized.setdefault((row, col), {})[basis] = value
        rows.setdefault((basis, row), {})[col] = value
        columns.setdefault((basis, col), {})[row] = value
        if basis % 3 == 1 and row == col:
            diagonals[basis // 3][row] = value
    assert rank(vectorized) == coeffs
    assert rank(rows) == rank(columns) == ambient
    for i in range(n):
        for j in range(i + 1, n):
            product = [x * y % PRIME for x, y in zip(diagonals[i], diagonals[j])]
            assert any(product) == ((i, j) in edges)
            if (i, j) in edges:
                block = (3 * n if add_vertices else 0) + 9 * edges.index((i, j))
                assert product[block] == 4 % PRIME


def augment(array, order):
    row, col, sl = order
    parts = [[list(part) for part in axis] for axis in array.parts]
    entries = dict(array.entries)
    row_next, col_next = array.shape[row], array.shape[col]
    unit = 1 + min(row_next, col_next)
    markers = {}
    for block, old_slice_part in enumerate(parts[sl]):
        for copy in range(unit << block):
            parts[row][0].append(row_next)
            for slice_index in old_slice_part:
                index = [0] * 3
                index[row], index[col], index[sl] = row_next, col_next, slice_index
                entries[tuple(index)] = 1
                markers[block, copy, slice_index] = row_next, col_next
                parts[col][0].append(col_next)
                col_next += 1
            row_next += 1
    parts[sl] = [list(range(array.shape[sl]))]
    return Array(parts, entries), markers


def verify_map(source, target, maps):
    assert source.shape == target.shape
    for axis, mapping in enumerate(maps):
        for left, right in zip(source.parts[axis], target.parts[axis]):
            assert sorted(mapping[index] for index in left) == sorted(right)
    translated = {tuple(mapping[index] for mapping, index in zip(maps, key)): value
                  for key, value in source.entries.items()}
    assert translated == target.entries


def extend(source, target, maps, order):
    left, left_markers = augment(source, order)
    right, right_markers = augment(target, order)
    _, col, sl = order
    extended = [values + list(range(len(values), size))
                for values, size in zip(maps, left.shape)]
    for (block, copy, slice_index), (row_index, col_index) in left_markers.items():
        new_row, new_col = right_markers[block, copy, maps[sl][slice_index]]
        assert new_row == row_index
        extended[col][col_index] = new_col
    verify_map(left, right, extended)
    return left, right, extended, left_markers


def singleton_slice(array, sl, at, positions, expected):
    found = {tuple(key[axis] for axis in positions): value
             for key, value in array.entries.items() if key[sl] == at}
    assert found == {expected: 1}


def check_layouts(n, edges, permutation, add_vertices):
    target_edges = sorted(tuple(sorted((permutation[i], permutation[j]))) for i, j in edges)
    vertex = [3 * permutation[i] + k for i in range(n) for k in range(3)]
    edge_offset = len(vertex) if add_vertices else 0
    ambient = vertex.copy() if add_vertices else []
    for i, j in edges:
        pair = permutation[i], permutation[j]
        block = target_edges.index(tuple(sorted(pair)))
        table = [3 * a + b if pair[0] < pair[1] else 3 * b + a
                 for a in range(3) for b in range(3)]
        ambient.extend(edge_offset + 9 * block + value for value in table)
    initial_maps = [vertex + [len(vertex)], ambient + [len(ambient)],
                    ambient + [len(ambient)]]
    original_source = graph_array(n, edges, add_vertices)
    original_target = graph_array(n, target_edges, add_vertices)
    verify_map(original_source, original_target, initial_maps)
    for u, v, w in permutations(range(3)):
        source, target, maps, first = extend(original_source, original_target,
                                             initial_maps, (u, v, w))
        anchors = [axis[1][0] for axis in original_source.parts]
        for block, old_part in enumerate(original_source.parts[w]):
            for j in old_part:
                a, private = first[block, 0, j]
                singleton_slice(source, v, private, (w, u), (j, a))
        anchor_coefficient = [index for index in source.entries
                              if index[v] == anchors[v] and index[u] == anchors[u]]
        assert anchor_coefficient == [tuple(anchors)]
        source, target, maps, second = extend(source, target, maps, (w, u, v))
        for part in (0, 1):
            old_index = second[part, 0, anchors[v] if part else 0]
            a, private = old_index
            singleton_slice(source, u, private, (v, w),
                            (anchors[v] if part else 0, a))
        old_u, old_v = first[1, 0, anchors[w]]
        singleton_slice(source, u, old_u, (v, w), (old_v, anchors[w]))
        anchor_row = {index[w]: value for index, value in source.entries.items()
                      if index[u] == anchors[u] and index[v] == anchors[v]}
        assert anchor_row == {anchors[w]: 1}
        extend(source, target, maps, (v, w, u))


if __name__ == "__main__":
    check_representations(4, [(0, 1), (1, 2)], True)
    check_representations(4, [(0, 1), (2, 3)], True)
    check_representations(3, [], True)
    check_representations(2, [(0, 1)], False)
    check_layouts(3, [(0, 1)], [2, 1, 0], True)
    check_layouts(2, [(0, 1)], [1, 0], False)
    print("Four faithful adjoint pencils, including an edgeless graph and unequal isolate counts.")
    print("Twelve cyclic layout checks and 36 exact FGS transporter extensions over F3.")
