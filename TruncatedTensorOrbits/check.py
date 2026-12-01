"""Independent finite checks for multiplication tensor orbits. Python 3.9+."""
from itertools import product
from math import comb, gcd


def determinant(columns, p):
    """Gaussian elimination on the transpose, modulo the prime p."""
    rows = [list(col) for col in columns]
    value = 1
    for j in range(len(rows)):
        pivot = next((i for i in range(j, len(rows)) if rows[i][j] % p), None)
        if pivot is None:
            return 0
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], rows[j]
            value = -value
        leading = rows[j][j] % p
        value = value * leading % p
        inv = pow(leading, -1, p)
        for i in range(j + 1, len(rows)):
            scale = rows[i][j] * inv % p
            if scale:
                for k in range(j + 1, len(rows)):
                    rows[i][k] = (rows[i][k] - scale * rows[j][k]) % p
    return value % p


def dual_numbers(p):
    """Enumerate unrestricted pairs of GL maps, recovering C from the unit."""
    vectors = list(product(range(p), repeat=2))
    maps = [(u, v) for u in vectors for v in vectors if determinant((u, v), p)]

    def mul(u, v):
        return (u[0]*v[0] % p, (u[0]*v[1] + u[1]*v[0]) % p)

    image = set()
    symmetries = 0
    for a in maps:
        for b in maps:
            c = (mul(a[0], b[0]), mul(a[0], b[1]))
            dc = determinant(c, p)
            if dc and mul(a[1], b[0]) == c[1] and mul(a[1], b[1]) == (0, 0):
                symmetries += 1
                image.add((determinant(a, p), determinant(b, p), dc))
    expected = {(u*u*h % p, v*v*h % p, (u*v)**2*h % p)
                for u, v, h in product(range(1, p), repeat=3)}
    assert image == expected
    print(f"dual numbers F{p}: {len(maps)**2} GL pairs, {symmetries} isotopies, "
          f"{(p-1)**3 // len(image)} SL classes")


def six_dimensional(r, d):
    """Enumerate every candidate generator tuple and every unit over F3."""
    p = 3
    monomials = sorted((m for m in product(range(d+1), repeat=r) if sum(m) <= d),
                       key=lambda m: (sum(m), tuple(-x for x in m)))
    n = len(monomials)
    index = {m: i for i, m in enumerate(monomials)}
    table = []
    for i, a in enumerate(monomials):
        for j, b in enumerate(monomials):
            c = tuple(s+t for s, t in zip(a, b))
            if c in index:
                table.append((i, j, index[c]))

    def mul(a, b):
        out = [0]*n
        for i, j, k in table:
            out[k] += a[i]*b[j]
        return tuple(v % p for v in out)

    basis = [tuple(int(i == j) for i in range(n)) for j in range(n)]
    units = [x for x in product(range(p), repeat=n) if x[0]]
    unit_dets = {determinant([mul(x, e) for e in basis], p) for x in units}
    radical = [(0,) + u for u in product(range(p), repeat=n-1)]
    predecessors = []
    for m in monomials[1:]:
        j = next(k for k, exponent in enumerate(m) if exponent)
        parent = list(m)
        parent[j] -= 1
        predecessors.append((index[tuple(parent)], j))

    aut_dets = set()
    automorphisms = 0
    for images in product(radical, repeat=r):
        cols = [basis[0]]
        for parent, j in predecessors:
            cols.append(mul(cols[parent], images[j]))
        h = determinant(cols, p)
        if h:
            automorphisms += 1
            aut_dets.add(h)
    image = {(u*h % p, v*h % p, u*v*h % p)
             for u, v, h in product(unit_dets, unit_dets, aut_dets)}
    classes = (p-1)**3 // len(image)
    assert n == 6
    assert classes == gcd(n, p-1)**2 * gcd(comb(r+d, d-1), p-1)
    if r == 2:
        assert (2, 1, 2) not in image
        assert image == {(1, 1, 1)}
    print(f"F3 with {r} generator(s), degree {d}: {len(units)} units, "
          f"{automorphisms} automorphisms, {classes} SL classes")


if __name__ == "__main__":
    dual_numbers(3)
    dual_numbers(5)
    six_dimensional(1, 5)
    six_dimensional(2, 2)
