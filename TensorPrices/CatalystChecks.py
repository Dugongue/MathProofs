"""Small exact checks for multiplicative catalysts over finite fields. Python 3.10+."""
from itertools import product


def mm(a, b, p):
    return tuple(tuple(sum(i*j for i, j in zip(row, col)) % p
                       for col in zip(*b)) for row in a)


def rank(a, p):
    rows = [list(row) for row in a]
    i = 0
    for j in range(len(a[0])):
        for h in range(i, len(rows)):
            if rows[h][j] % p:
                rows[h], rows[i] = rows[i], rows[h]
                break
        else:
            continue
        inv = pow(rows[i][j], -1, p)
        rows[i] = [v*inv % p for v in rows[i]]
        for k in range(i+1, len(rows)):
            c = rows[k][j]
            rows[k] = [(x-c*y) % p for x, y in zip(rows[k], rows[i])]
        i += 1
    return i


def check(p, c):
    # The algebra has basis (1,z), with z^2=c. The regular slices are
    # I and J. This also checks a split algebra and a nonreduced algebra.
    pairs = list(product(range(p), repeat=2))

    def regular(a):
        x, y = a
        return ((x, c*y % p), (y, x))

    def mul(a, b):
        (x,), (y,) = mm(regular(a), ((b[0],), (b[1],)), p)
        return x, y

    # Evaluate the action on multiplication at every triple of coefficients
    # on both input bases. Acting on a dual factor means precomposing.
    basis = [(1, 0), (0, 1)]
    for a, b, w in product(pairs, repeat=3):
        coeff = mul(mul(a, b), w)
        for x, y in product(basis, repeat=2):
            assert mul(a, mul(mul(b, x), mul(w, y))) == mul(coeff, mul(x, y))

    # Directly test the family of normalized rank-one charts at three copies.
    # In a single copy the distinguished coordinates are (1,1,z) at (0,u,i).
    # All other slack coordinates vanish. The Schur factor in each block is
    # the regular multiplication matrix for a product of these entries.
    roots = [a for a in pairs if mul(a, a) == (c % p, 0)]
    assert (0, 1) in roots
    for a in roots:
        def value(word):
            out = (1, 0)
            for i in word:
                if i == 2:
                    out = mul(out, a)
            return out

        words = list(product(range(3), repeat=3))
        matrices = [regular(value(word)) for word in words]
        full = []
        for x, r in zip(words, matrices):
            blocks = [regular(value(x+y)) for y in words]
            assert blocks == [mm(r, q, p) for q in matrices]
            for i in range(2):
                full.append([u for b in blocks for u in b[i]])
        assert rank(full, p) == 2

    # Dimensions of the subspaces spanned by low-rank slices.
    ranks = {a: rank(regular(a), p) for a in pairs}
    profile = [rank([a for a in pairs if ranks[a] <= l], p) for l in (0, 1, 2)]
    count = sum(i*i % p == c for i in range(p))
    expected = {0: [0, 0, 2], 1: [0, 1, 2], 2: [0, 2, 2]}[count]
    assert profile == expected
    if count == 2:
        for i in (i for i in range(p) if i*i % p == c):
            assert any(ranks[x, y] == 1 and (x+i*y) % p for x, y in pairs)
    print("p, c, base roots, algebra roots, rank filtration", p, c, count,
          len(roots), profile)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for p, c in ((3, 2), (3, 1), (3, 0), (2, 0), (2, 1)):
        check(p, c)
