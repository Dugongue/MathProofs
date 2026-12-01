"""Exact finite controls for dynamic rank sampling and directional exponents."""

from itertools import product


def rank(rows, p):
    rows = [row[:] for row in rows]
    next_row = 0
    for c in range(len(rows[0])):
        pivot = next((i for i in range(next_row, len(rows)) if rows[i][c] % p), None)
        if pivot is None:
            continue
        rows[next_row], rows[pivot] = rows[pivot], rows[next_row]
        inverse = pow(rows[next_row][c], -1, p)
        rows[next_row] = [x * inverse % p for x in rows[next_row]]
        for i in range(next_row + 1, len(rows)):
            factor = rows[i][c]
            rows[i] = [(a - factor * b) % p for a, b in zip(rows[i], rows[next_row])]
        next_row += 1
    return next_row


def determinant_2(a):
    return a[0][0] * a[1][1] - a[0][1] * a[1][0]


def check_rank_branches():
    # Test Macaulay-style feasibility comparisons using all coefficient matrices
    # of size two with entries of degree at most one over the field of order 3.
    p = 3
    checked = 0
    for a, b, c, d in product(list(product(range(p), repeat=2)), repeat=4):
        entries = a, b, c, d
        generic_det = (
            a[0]*d[0] - b[0]*c[0],
            a[0]*d[1] + a[1]*d[0] - b[0]*c[1] - b[1]*c[0],
            a[1]*d[1] - b[1]*c[1],
        )
        generic_rank = 2 if any(x % p for x in generic_det) else int(any(
            x for pair in entries for x in pair))
        generic_aug = 2 if generic_rank == 2 or any(x for pair in (c, d) for x in pair) else 1
        for s in range(p):
            x, y, z, w = [(v + t*s) % p for v, t in entries]
            mat = [[x, y], [z, w]]
            mat_aug = [[x, y, 1], [z, w, 0]]
            r, rr = rank(mat, p), rank(mat_aug, p)
            assert r <= generic_rank and rr <= generic_aug
            if r == generic_rank and rr == generic_aug:
                assert (r != rr) == (generic_rank != generic_aug)
            if generic_rank == generic_aug and r != rr and generic_rank == 2:
                assert determinant_2(mat) % p == 0
            checked += 1
    return checked


def check_lex_exponents():
    checked = 0
    for bound in range(1, 4):
        for count in range(1, 5):
            vectors = list(product(range(-bound, bound + 1), repeat=count))
            base = 2*bound + 1
            values = [sum(value*base**(count-i-1) for i, value in enumerate(v))
                      for v in vectors]
            assert values == sorted(set(values))
            assert values[vectors.index((0,)*count)] == 0
            checked += len(vectors)
    return checked


if __name__ == "__main__":
    print(f"PASS: {check_rank_branches()} rank cases and {check_lex_exponents()} exponent vectors.")
