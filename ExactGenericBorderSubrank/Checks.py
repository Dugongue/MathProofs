"""Independent small tests for Proof.md. Run with Python 3.10+, assertions on."""
from itertools import product, combinations, permutations
from math import comb
from Exact import chambers, coefficient_witness, codimension, exact, minimum_count, pattern


def invert(rows):
    """Integer multiple of inverse by cofactor expansion, or None."""
    def det(a):
        if len(a) == 0:
            return 1
        if len(a) == 1:
            return a[0][0]
        return sum(x*(-1)**j*det([row[:j]+row[j+1:] for row in a[1:]])
                   for j, x in enumerate(a[0]) if x)
    if not det(rows):
        return None
    return [[(-1)**(i+j)*det([row[:i]+row[i+1:] for k, row in enumerate(rows)
                              if k != j]) for j in range(len(rows))]
            for i in range(len(rows))]


def alternative(d, r):
    # Normalize each row to start at zero and eliminate the final row.
    # Every chamber with absolute values >= 1 has a vertex: its
    # recession cone has no line since the forms include all coordinates.
    h = (d-1)*(r-1)
    forms = {}
    for p in product(range(r), repeat=d):
        if len(set(p)) == 1:
            continue
        a = tuple(int(p[i] == j)-int(p[-1] == j)
                  for i in range(d-1) for j in range(1, r))
        forms[p] = a
    planes = sorted({min(a, tuple(-x for x in a)) for a in forms.values()})
    found = set()
    for basis in combinations(planes, h):
        matrix = invert(basis)
        if matrix is None:
            continue
        for signs in product((-1, 1), repeat=h):
            v = [sum(a*b for a, b in zip(row, signs)) for row in matrix]
            if not all(u < t for u, t in zip([0]+v[:r-2], v[:r-1])):
                continue
            vals = {p: sum(a*b for a, b in zip(row, v)) for p, row in forms.items()}
            if all(vals.values()):
                found.add(tuple(p for p, x in vals.items() if x < 0))
    return found


def example(ns, rows, exponent, coeff):
    r = len(rows[0])
    neg = pattern(rows)
    # Check a specific coefficient by a second expansion. Start with
    # alternating permutations rather than linear Vandermonde factors.
    def perms():
        for p in permutations(range(r)):
            sign = (-1)**sum(i > j for i, j in combinations(p, 2))
            yield p, sign
    terms = {}
    for tmp in product(perms(), repeat=len(ns)):
        powers = sum((p for p, _ in tmp), ())
        c = 1
        for _, s in tmp:
            c *= s
        terms[powers] = c
    for p in reversed(neg):
        out = {}
        for key, v in terms.items():
            for i, label in enumerate(p):
                j = i*r+label
                if key[j] < exponent[j]:
                    e = key[:j] + (key[j]+1,) + key[j+1:]
                    out[e] = out.get(e, 0)+v
        terms = out
    assert terms[exponent] == coeff and all(e < ns[j//r] for j, e in enumerate(exponent))
    assert coefficient_witness(ns, r, neg) is not None
    print("Coefficient", ns, exponent, coeff)


def run():
    for d, r, count in [(3, 2, 3), (3, 3, 60), (4, 2, 16), (5, 2, 185)]:
        patterns = [pattern(w) for w in chambers(d, r)]
        assert len(patterns) == len(set(patterns)) == count
        assert min(map(len, patterns)) == minimum_count(d, r)
        assert set(patterns) == alternative(d, r)
        print("Independent chamber enumeration", d, r, count)
    example((2, 2, 3, 3), [(0, 1)]*3+[(0, -3)], (1, 1, 1, 1, 2, 2, 1, 2), -12)
    example((2, 2, 2, 4), [(0, 3), (0, 1), (2, 0), (-2, -4)], (1, 1, 1, 1, 1, 1, 2, 3), 8)
    example((3, 3, 4), [(0, 4, 6), (3, 4, 0), (-3, -8, -6)], (2, 2, 2, 2, 2, 2, 2, 3, 3), 12)
    for n in range(2, 30):
        assert minimum_count(3, n)-3*comb(n, 2) == 2*comb(n, 3)
    for ns, answer, codim in [((2, 5), 2, 0), ((1, 3, 5), 1, 0),
                              ((2, 2, 2), 2, 0), ((3, 3, 3), 2, 2),
                              ((3, 3, 4), 3, 0), ((2, 2, 2, 2), 1, 3),
                              ((2, 2, 2, 3), 1, 1), ((2, 2, 3, 3), 2, 0),
                              ((2, 2, 2, 4), 2, 0)]:
        assert exact(ns, False)[0] == exact(ns, True)[0] == answer
        assert codimension(ns, min(ns)) == codim
        print("Format, generic value, maximal-locus codimension", ns, answer, codim)


if __name__ == "__main__":
    run()
