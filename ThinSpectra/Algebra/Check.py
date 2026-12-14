"""Finite checks for the support construction and countable-choice recurrence.

These are examples only. No finite calculation checks the spectrum theorem.
Run with Python 3, without optimizations.
"""

from itertools import combinations, product


def rank(matrix, prime):
    rows = [row.copy() for row in matrix]
    n = len(rows)
    r = 0
    for col in range(n):
        pivot = next((i for i in range(r, n) if rows[i][col] % prime), None)
        if pivot is None:
            continue
        rows[r], rows[pivot] = rows[pivot], rows[r]
        inv = pow(rows[r][col], -1, prime)
        for i in range(r + 1, n):
            multiplier = inv * rows[i][col] % prime
            if multiplier:
                rows[i] = [(x - multiplier * y) % prime
                           for x, y in zip(rows[i], rows[r])]
        r += 1
    return r


def verify_relation_space(size, edges, prime, sign):
    """Use simple graphs of minimum degree two directly, without padding."""
    dimension = size + 2 * len(edges)
    rank_four_supports = set()
    for coefficients in product(range(prime), repeat=len(edges)):
        matrix = [[0] * dimension for _ in range(dimension)]
        support_size = 0
        for index, ((u, v), value) in enumerate(zip(edges, coefficients)):
            if value == 0:
                continue
            support_size += 1
            private = size + 2 * index
            for a, b in [(u, v), (private, private + 1)]:
                matrix[a][b] = value
                matrix[b][a] = (sign * value) % prime
        total = rank(matrix, prime)
        vertex_rank = rank([row[:size] for row in matrix[:size]], prime)
        assert total == 2 * support_size + vertex_rank
        assert (total == 4) == (support_size == 1)
        if total == 4:
            rank_four_supports.add(frozenset(i for i, row in enumerate(matrix)
                                             if any(row)))

    assert len(rank_four_supports) == len(edges)
    intersections = {a & b for a, b in combinations(rank_four_supports, 2) if a & b}
    assert intersections == {frozenset([i]) for i in range(size)}
    decoded = {tuple(sorted(i for block in intersections if block <= support
                            for i in block)) for support in rank_four_supports}
    assert decoded == set(edges)
    return prime ** len(edges)


def verify_choice():
    for index in range(100):
        hits = [int(j == index) for j in range(index + 4)]
        active = [int(j <= index) for j in range(index + 5)]
        values = [(3 ** max(index - j + 1, 0) - 1) // 2
                  for j in range(index + 5)]
        for j, hit in enumerate(hits):
            assert active[j + 1] + hit == active[j]
            assert values[j] == active[j] + 3 * values[j + 1]
    # If no hit occurs in the first n rows, 2s_0+1 is divisible by 3^n.
    # This directly excludes every initial s_0 in the indicated test range.
    for start in range(-10000, 10001):
        assert (2 * start + 1) % (3 ** 10) != 0


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Please enable Python assertions")
    cases = [
        (3, list(combinations(range(3), 2))),
        (4, [(0, 1), (1, 2), (2, 3), (0, 3)]),
        (4, list(combinations(range(4), 2))),
        (6, [(0, 1), (1, 2), (0, 2), (3, 4), (4, 5), (3, 5)]),
    ]
    count = 0
    for p, sign in [(2, -1), (3, -1), (3, 1), (5, -1), (5, 1)]:
        for size, edges in cases:
            count += verify_relation_space(size, edges, p, sign)
    verify_choice()
    print(f"{count} relation matrices checked, all incidence graphs recovered.")
    print("100 hit indices and 20001 no-hit initial values checked.")
