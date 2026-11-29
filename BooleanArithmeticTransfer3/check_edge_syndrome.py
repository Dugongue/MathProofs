from collections import Counter
from itertools import permutations
from random import Random


def make_graph(m):
    edges = set()
    for i in range(m):
        a, b, c, d, t = range(5 * i, 5 * i + 5)
        edges.update(((a, b), (a, a), (a, c), (b, c), (b, d), (c, d),
                      (d, c), (c, t), (d, t)))
        edges.update((t, 5 * j) for j in range(min(i + 2, m)))
    return edges


def count_cycles(perm):
    pending = set(range(len(perm)))
    groups = 0
    while pending:
        groups += 1
        cursor = min(pending)
        while cursor in pending:
            pending.remove(cursor)
            cursor = perm[cursor]
    return groups


def determinant(matrix, p):
    work = [row[:] for row in matrix]
    size = len(work)
    value = 1
    for i in range(size):
        pivot = next((j for j in range(i, size) if work[j][i]), None)
        if pivot is None:
            return 0
        if pivot != i:
            work[i], work[pivot] = work[pivot], work[i]
            value = -value
        diagonal = work[i][i]
        value = value * diagonal % p
        inverse = pow(diagonal, -1, p)
        for j in range(i + 1, size):
            factor = work[j][i] * inverse % p
            for k in range(i + 1, size):
                work[j][k] = (work[j][k] - factor * work[i][k]) % p
    return value % p


def rooted_walks(m, mask):
    word = []
    for i in range(m):
        a, b, c, d, t = range(5 * i, 5 * i + 5)
        word.extend((a, a if mask & (1 << i) else b, c, d, t))
    counts = Counter(zip(word, word[1:] + word[:1]))
    assert counts.keys() <= make_graph(m)
    defects = Counter(word)
    assert {v for v in range(5 * m) if defects[v] % 2 == 0} == {
        5 * i + offset for i in range(m) if mask & (1 << i) for offset in (0, 1)
    }
    adjacency = {v: [u for w, u in counts if w == v] for v in word}

    def count(start, v, left):
        if left == 0:
            return int(start == v)
        total = 0
        for u in adjacency[v]:
            if counts[v, u]:
                counts[v, u] -= 1
                total += count(start, u, left - 1)
                counts[v, u] += 1
        return total

    return sum(count(v, v, len(word)) for v in adjacency)


def check_layered_matchings():
    distinct_rows = 0
    identity_entries = 0
    for r in range(2, 6):
        matchings = list(permutations(range(r)))
        rows = {tuple(count_cycles(tuple(tau[i] for i in sigma)) == 1
                      for tau in matchings) for sigma in matchings}
        assert len(rows) == len(matchings)
        distinct_rows += len(rows)
    for m in range(2, 7):
        size = 3 * m
        cycle = tuple((i + 1) % size for i in range(size))
        switches = []
        for mask in range(1 << m):
            swap = list(range(size))
            for j in range(m):
                if mask & (1 << j):
                    swap[3 * j], swap[3 * j + 2] = swap[3 * j + 2], swap[3 * j]
            switches.append(swap)
        for s in switches:
            for t in switches:
                assert (count_cycles(tuple(cycle[t[i]] for i in s)) == 1) == (s == t)
                identity_entries += 1
    return distinct_rows, identity_entries


def main():
    rng = Random(17)
    numeric_checks = 0
    walk_checks = 0
    cut_checks = 0
    for m in range(2, 8):
        size = 5 * m
        supported = [perm for perm in permutations(range(m))
                     if all(j <= i + 1 for i, j in enumerate(perm))]
        for perm in supported:
            assert (count_cycles(perm) == 1) == (perm[-1] == 0)
        assert sum(count_cycles(perm) == 1 for perm in supported) == 1
        edges = make_graph(m)
        for p in (2, 5, 7, 101):
            for _ in range(6):
                matrix = [[rng.randrange(p) if (i, j) in edges else 0
                           for j in range(size)] for i in range(size)]
                hamiltonian = 1
                for i in range(m):
                    a, b, c, d, t = range(5 * i, 5 * i + 5)
                    routes = (matrix[b][c] * matrix[c][d] * matrix[d][t]
                              + matrix[b][d] * matrix[d][c] * matrix[c][t])
                    hamiltonian = (hamiltonian * matrix[a][b] * routes
                                   * matrix[t][(a + 5) % size]) % p
                full = determinant(matrix, p)
                matrix[-1][0] = 0
                assert (-1) ** (size - 1) * (full - determinant(matrix, p)) % p == hamiltonian
                numeric_checks += 1
        for mask in range(1 << m):
            assert rooted_walks(m, mask) == size
            walk_checks += 1
        for q in range(1 << (m - 1)):
            assert sum((-1) ** b.bit_count() for b in range(1 << (m - 1))
                       if b & q == b) == int(q == 0)
            cut_checks += 1
    print(f"{numeric_checks} determinant controls, {walk_checks} exact rotation counts, "
          f"and {cut_checks} Boolean cut rows passed.")
    distinct_rows, identity_entries = check_layered_matchings()
    print(f"{distinct_rows} distinct matching rows and {identity_entries} identity entries passed.")


if __name__ == "__main__":
    main()
