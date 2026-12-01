from itertools import combinations, product
from random import Random
from linear3 import combine, det, elimination, eye, inverse
from path_signs import OutsideClass, evaluate, readout, signs


def model(a, b, c, d):
    m = a+b+c+d
    left = list(range(a+b, m))
    right = list(range(a, a+b)) + list(range(a+b+c, m))
    n = 1+m+len(left)*len(right)
    basis = eye(n)
    t = [[[0]*n for _ in basis] for _ in basis]
    for i in range(n):
        t[0][i] = t[i][0] = basis[i]
    for i, x in enumerate(left):
        for j, y in enumerate(right):
            t[1+x][1+y] = basis[1+m+i*len(right)+j]
    return t


def frame(n, rng):
    rows = eye(n)
    for _ in range(4*n):
        if n > 1:
            i, j = rng.sample(range(n), 2)
            rows[i] = [(x+y) % 3 for x, y in zip(rows[i], rows[j])]
    if rng.randrange(2):
        rows[0] = [2*x % 3 for x in rows[0]]
    return rows


def rectangular_example(m):
    # X has basis 0,...,m-1. L is its last line. Kill a rectangular
    # space of products on the first m-2 coordinates on both sides.
    kept = [(i,j) for i in range(m-1) for j in range(m)
            if i >= m-2 or j >= m-2]
    n = 1+m+len(kept)
    basis = eye(n)
    t = [[[0]*n for _ in basis] for _ in basis]
    for i in range(n):
        t[0][i] = t[i][0] = basis[i]
    for k, (i,j) in enumerate(kept):
        t[1+i][1+j] = basis[1+m+k]
    return t


def transport(t, f, g, h):
    return [[combine(evaluate(t, x, y), h) for y in inverse(g)] for x in inverse(f)]


def exact_small():
    # Enumerate all grade maps on the five-dimensional asymmetric example.
    t = model(0, 1, 0, 1)
    gl = [[[a,b],[c,d]] for a,b,c,d in product(range(3), repeat=4) if (a*d-b*c) % 3]
    allowed = []
    for g in gl:
        for h in gl:
            if all(combine(t[1+i][1+j][3:], h) ==
                   evaluate(t, [0]+g[i]+[0,0], [0]+g[j]+[0,0])[3:]
                   for i,j in product(range(2), repeat=2)):
                allowed.append(det(g)*det(h) % 3)
    assert len(allowed) == 12 and set(allowed) == {1}
    return len(gl)**2


def relation_sweep():
    # All possible relation spaces in X tensor X for dim X = 2.
    subspaces = []
    for rank in range(5):
        for pivots in combinations(range(4), rank):
            slots = [(i,j) for i,pivot in enumerate(pivots) for j in range(pivot+1,4)
                     if j not in pivots]
            for values in product(range(3), repeat=len(slots)):
                basis = [[int(j == pivot) for j in range(4)] for pivot in pivots]
                for (i,j), value in zip(slots, values):
                    basis[i][j] = value
                subspaces.append((pivots,basis))
    gl = [[[a,b],[c,d]] for a,b,c,d in product(range(3), repeat=4) if (a*d-b*c) % 3]
    changes = [(det(g), [[g[i][k]*g[j][l] % 3 for k,l in product(range(2),repeat=2)]
                          for i,j in product(range(2),repeat=2)]) for g in gl]
    passed = 0
    for pivots, basis in subspaces:
        keep = [i for i in range(4) if i not in pivots]
        def project(row):
            row = row[:]
            for pivot, v in zip(pivots,basis):
                factor = row[pivot]
                row = [(x-factor*y) % 3 for x,y in zip(row,v)]
            return [row[i] for i in keep]
        n = 3+len(keep)
        t = [[[0]*n for _ in range(n)] for _ in range(n)]
        for i, v in enumerate(eye(n)):
            t[0][i] = t[i][0] = v
        for i,j in product(range(2),repeat=2):
            t[1+i][1+j] = [0]*3+project(eye(4)[2*i+j])
        try:
            profile = signs(t,t)
        except OutsideClass:
            continue
        direct = set()
        for dg, action in changes:
            if any(any(project(combine(v,action))) for v in basis):
                continue
            dz = det([project(action[i]) for i in keep])
            direct.add(dg*dz % 3)
        assert {a*b*c % 3 for a,b,c in profile} == direct
        passed += 1
    assert len(subspaces) == 212
    return passed


def checks():
    rng = Random(72901)
    comparisons = 0
    for dims in [(0,0,0,0), (2,0,0,0), (0,1,0,1), (0,3,0,1),
                 (0,1,1,0), (0,0,0,2), (1,1,1,0), (0,0,1,2)]:
        t = model(*dims)
        base = signs(t, t)
        assert (1,1,1) in base
        for _ in range(4):
            maps = [frame(len(t), rng) for _ in range(3)]
            shifted = transport(t, *maps)
            expected = {tuple(s*det(m) % 3 for s,m in zip(row, maps)) for row in base}
            assert signs(t, shifted) == expected
            assert signs(shifted, t) == expected
            comparisons += 2
    t = model(0,1,0,1)
    assert len(signs(t,t)) == 4
    assert {a*b*c % 3 for a,b,c in signs(t,t)} == {1}
    assert len(signs(model(2,0,0,0),model(2,0,0,0))) == 8
    for m in [3,4,6]:
        t = rectangular_example(m)
        reference = signs(t,t)
        if m % 2 == 0:
            assert len(t) == 4*m-3 and {a*b*c % 3 for a,b,c in reference} == {1}
        maps = [frame(len(t), rng) for _ in range(3)]
        assert signs(t,transport(t,*maps)) == {
            tuple(s*det(g) % 3 for s,g in zip(triple,maps)) for triple in reference}
        comparisons += 1
    # A two-dimensional nondegenerate form into a line has a proper
    # three-dimensional relation space inside its four-dimensional support.
    bad = [[[0]*4 for _ in range(4)] for _ in range(4)]
    for i, v in enumerate(eye(4)):
        bad[0][i] = bad[i][0] = v
    bad[1][1][3] = bad[2][2][3] = 1
    try:
        readout(bad)
    except OutsideClass as exc:
        assert "relations" in str(exc)
    else:
        raise AssertionError("accepted a nonzero kernel on the reduced factors")
    print(f"{exact_small()} grade-map pairs and {comparisons} raw frame comparisons passed.")
    print(f"All 212 binary-factor relation spaces tested; {relation_sweep()} in class, each checked against GL(2,3).")


if __name__ == "__main__":
    checks()
