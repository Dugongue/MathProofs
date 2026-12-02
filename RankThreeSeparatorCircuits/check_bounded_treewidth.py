"""Cross-check the paired-assignment recurrence with direct Jacobian expansion."""

from collections import defaultdict
from itertools import combinations
from random import Random


def slots(vertices, rank):
    return tuple((vertex, c) for vertex in sorted(vertices) for c in range(rank))


def choices(edge, rank):
    u, v = edge
    return tuple(((u, c), (v, c)) for c in range(rank)) + tuple(
        ((v, c), (u, c)) for c in range(rank)
    )


def direct_squares(edges, rank):
    """Accumulate each minor coefficient from individual determinant terms."""
    squares = [1]
    for count in range(1, len(edges) + 1):
        total = 0
        for rows in combinations(edges, count):
            coefficients = defaultdict(int)

            def extend(row, selected, variables, sign):
                if row == count:
                    key = tuple(sorted(selected)), tuple(sorted(variables))
                    coefficients[key] += sign
                    return
                for position, variable in choices(rows[row], rank):
                    if position not in selected:
                        inversions = sum(previous > position for previous in selected)
                        extend(
                            row + 1,
                            selected + (position,),
                            variables + (variable,),
                            -sign if inversions % 2 else sign,
                        )

            extend(0, (), (), 1)
            total += sum(coefficient**2 for coefficient in coefficients.values())
        squares.append(total)
    return squares


def summarize(arcs):
    following = dict(arcs)
    incoming = set(following.values())
    paths = []
    for source in sorted(following.keys() - incoming):
        sink = source
        while sink in following:
            sink = following.pop(sink)
        paths.append((source, sink))
    cycles = 0
    while following:
        vertex = next(iter(following))
        while vertex in following:
            vertex = following.pop(vertex)
        cycles += 1
    return tuple(paths), (-1 if cycles % 2 else 1)


def zeros(positions):
    return (0,) * len(positions)


def start(positions):
    z = zeros(positions)
    return {(0, z, z, z, ()): 1}


def process(table, positions, edge, rank):
    result = defaultdict(int, table)
    indexes = {position: index for index, position in enumerate(positions)}
    options = [
        (slot, indexes[slot], indexes[variable])
        for slot, variable in choices(edge, rank)
    ]
    for (count, out, inc, delta, paths), weight in table.items():
        for a, a_index, a_variable in options:
            if out[a_index]:
                continue
            for b, b_index, b_variable in options:
                if inc[b_index]:
                    continue
                out_next, inc_next, delta_next = list(out), list(inc), list(delta)
                out_next[a_index] = 1
                inc_next[b_index] = 1
                delta_next[a_variable] += 1
                delta_next[b_variable] -= 1
                paths_next, cycle_sign = summarize(paths + ((a, b),))
                state = (
                    count + 1,
                    tuple(out_next),
                    tuple(inc_next),
                    tuple(delta_next),
                    paths_next,
                )
                result[state] -= cycle_sign * weight
    return result


def forget(table, positions, retained):
    preserve = tuple(i for i, slot in enumerate(positions) if slot in retained)
    remove = tuple(i for i, slot in enumerate(positions) if slot not in retained)
    result = defaultdict(int)
    for (count, out, inc, delta, paths), weight in table.items():
        if any(delta[i] or out[i] != inc[i] for i in remove):
            continue
        state = (
            count,
            tuple(out[i] for i in preserve),
            tuple(inc[i] for i in preserve),
            tuple(delta[i] for i in preserve),
            paths,
        )
        result[state] += weight
    return result


def join(table_one, table_two):
    result = defaultdict(int)
    for (k1, out1, inc1, delta1, paths1), weight1 in table_one.items():
        for (k2, out2, inc2, delta2, paths2), weight2 in table_two.items():
            out = tuple(map(sum, zip(out1, out2)))
            inc = tuple(map(sum, zip(inc1, inc2)))
            if any(bit == 2 for bit in out + inc):
                continue
            delta = tuple(map(sum, zip(delta1, delta2)))
            paths, cycle_sign = summarize(paths1 + paths2)
            result[k1 + k2, out, inc, delta, paths] += cycle_sign * weight1 * weight2
    return result


def recurrence_squares(edges, shared, rank):
    """Use a join of column branches, all sharing the specified rows."""
    shared_positions = slots(shared, rank)
    table = start(shared_positions)
    for col in sorted({col for _, col in edges}):
        branch_edges = [edge for edge in edges if edge[1] == col]
        branch_positions = slots(shared | {col}, rank)
        branch = start(branch_positions)
        for edge in branch_edges:
            branch = process(branch, branch_positions, edge, rank)
        table = join(table, forget(branch, branch_positions, shared_positions))
    root = forget(table, shared_positions, ())
    return [root.get((count, (), (), (), ()), 0) for count in range(len(edges) + 1)]


def main():
    rng = Random(322512)
    checked = 0
    pattern = [(row, col) for row in range(2) for col in range(2, 5)]
    for edge_count in range(len(pattern) + 1):
        for edge_tuple in combinations(pattern, edge_count):
            for rank in [1, 2]:
                expected = direct_squares(edge_tuple, rank)
                actual = recurrence_squares(edge_tuple, {0, 1}, rank)
                assert actual == expected, (rank, edge_tuple, actual, expected)
                checked += 1
    for _ in range(12):
        pattern = [(row, col) for row in range(3) for col in range(3, 7)]
        edge_tuple = sorted(rng.sample(pattern, 6))
        for rank in [2, 3]:
            expected = direct_squares(edge_tuple, rank)
            actual = recurrence_squares(edge_tuple, {0, 1, 2}, rank)
            assert actual == expected, (rank, edge_tuple, actual, expected)
            checked += 1
    cycle = tuple((row, col) for row in range(2) for col in range(2, 4))
    assert recurrence_squares(cycle, {0, 1}, 1) == [1, 8, 20, 16, 0]
    print(f"Exact coefficient-square agreement on {checked} graph/rank combinations.")


if __name__ == "__main__":
    main()
