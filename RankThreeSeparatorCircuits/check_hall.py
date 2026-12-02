"""Exact finite-field Jacobian controls for the punctured biclique rank rule."""

from itertools import product
from random import Random


RANK = 3
PRIME = 1_000_003


def pattern(boundary_rows, boundary_columns, footprints):
    """Return the disjoint private edge sets and the full separator grid."""
    row_count, column_count = boundary_rows, boundary_columns
    private_edges = []
    footprints = list(footprints)
    for shared_rows, shared_columns in footprints:
        rows = tuple(shared_rows) + tuple(range(row_count, row_count + 4 - len(shared_rows)))
        columns = tuple(shared_columns) + tuple(range(column_count, column_count + 4 - len(shared_columns)))
        row_count += 4 - len(shared_rows)
        column_count += 4 - len(shared_columns)
        private_edges.append(set(product(rows, columns)) - set(product(shared_rows, shared_columns)))
    separator = set(product(range(boundary_rows), range(boundary_columns)))
    return row_count, column_count, private_edges, separator


def matching_rank(supports):
    """Compute maximum bipartite matching size by augmenting paths."""
    owner = {}

    def augment(token, seen):
        for port in sorted(supports[token]):
            if port in seen:
                continue
            seen.add(port)
            if port not in owner or augment(owner[port], seen):
                owner[port] = token
                return True
        return False

    return sum(augment(token, set()) for token in range(len(supports)))


def expected_rank(edges, pieces, footprints, separator):
    supports = [
        set(product(rows, columns))
        for piece, (rows, columns) in zip(pieces, footprints)
        if piece <= edges
    ]
    supports.extend({port} for port in sorted(edges & separator))
    return len(edges) - len(supports) + matching_rank(supports)


def jacobian(row_count, column_count, edges, rng, prime):
    rows = [[rng.randrange(prime) for _ in range(RANK)] for _ in range(row_count)]
    columns = [[rng.randrange(prime) for _ in range(RANK)] for _ in range(column_count)]
    result = {}
    for i, j in sorted(edges):
        row = [0] * (RANK * (row_count + column_count))
        row[RANK * i:RANK * (i + 1)] = columns[j]
        row[RANK * (row_count + j):RANK * (row_count + j + 1)] = rows[i]
        result[i, j] = row
    return result


def modular_rank(matrix, prime):
    if not matrix:
        return 0
    rows = [row[:] for row in matrix]
    rank = 0
    for j in range(len(rows[0])):
        pivot = next((i for i in range(rank, len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        inverse = pow(rows[rank][j], -1, prime)
        for i in range(rank + 1, len(rows)):
            factor = rows[i][j] * inverse % prime
            if factor:
                rows[i][j:] = [(a - factor * b) % prime for a, b in zip(rows[i][j:], rows[rank][j:])]
        rank += 1
        if rank == len(rows):
            return rank
    return rank


def check_circuit(footprints, boundary_rows, boundary_columns, rng):
    row_count, column_count, pieces, separator = pattern(boundary_rows, boundary_columns, footprints)
    edges = set.union(*pieces)
    jac = jacobian(row_count, column_count, edges, rng, PRIME)
    rank = modular_rank([jac[e] for e in sorted(edges)], PRIME)
    assert rank == len(edges) - 1 == expected_rank(edges, pieces, footprints, separator)
    for removed in sorted(edges):
        reduced = edges - {removed}
        assert modular_rank([jac[e] for e in sorted(reduced)], PRIME) == len(reduced)
    return len(edges), rank


def control_random_patterns(rng):
    checks = 0
    for _ in range(80):
        a, b = rng.randint(0, 3), rng.randint(0, 6)
        footprints = []
        for _ in range(rng.randint(1, 8)):
            rows = sorted(rng.sample(range(a), rng.randint(0, a)))
            cols = sorted(rng.sample(range(b), rng.randint(0, min(3, b))))
            footprints.append((rows, cols))
        nr, nc, pieces, separator = pattern(a, b, footprints)
        all_edges = separator | set.union(*pieces)
        jac = jacobian(nr, nc, all_edges, rng, PRIME)
        for keep_probability in (0.55, 0.8, 1.0):
            edges = {edge for edge in sorted(all_edges) if rng.random() < keep_probability}
            expected = expected_rank(edges, pieces, footprints, separator)
            observed = modular_rank([jac[e] for e in sorted(edges)], PRIME)
            assert observed == expected, (footprints, sorted(edges), observed, expected)
            checks += 1
    return checks


def main():
    rng = Random(1701)
    for rows, cols, leaves in [(1, 2, 3), (3, 3, 10)]:
        size, rank = check_circuit([(range(rows), range(cols))] * leaves, rows, cols, rng)
        print(f"boundary {rows}x{cols}, leaves {leaves}, edges {size}, rank {rank}, all single-edge deletions independent")
    print(f"Randomized finite-field Jacobian cross-checks with exact modular elimination: {control_random_patterns(rng)} passed")


if __name__ == "__main__":
    main()
