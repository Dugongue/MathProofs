"""Exact examples for the quadratic chart and its short Laurent maps. Python 3.10+."""
from collections import defaultdict
from itertools import product

U, V, S = 1, 2, 3
I = tuple(range(1, 7))


def partner(i):
    return i + 3 if i <= 3 else i - 3


def equations(c, l, q):
    # Each term is (coefficient, t-exponent, left index, right index).
    rows = []
    rows.append([(1, 0, V, U), (-1, 0, U, V)])
    for i, j in product(I, repeat=2):
        if i not in (S, partner(S)) and j not in (S, partner(S)):
            rows.append([(1, 0, i, j), (-1, 0, j, i)])
    for i in (U, V, S):
        rows.append([(1, 0, i, U), (-1, 0, partner(i), U)])
        rows.append([(1, 0, U, i), (-1, 0, U, partner(i))])
    rows.extend([
        [(c, 0, U, U), (l, 0, V, U), (q, 0, V, V), (-c, 1, S, S)],
        [(1, 0, S, U), (-1, 1, S, S)],
        [(1, 0, U, S), (-1, 0, S, S)],
    ])
    for i, j in product(I, repeat=2):
        rows.append([(1, 0, i, j), (-1, 0, partner(i), partner(j))])
    return dict(enumerate(rows, 7))


def chart(coeff):
    rows = equations(*coeff)
    c, l, q = coeff
    for m in (2, 3, 4, 5, 7, 8, 9):
        points = []
        for left, right, a, b in product(range(m), repeat=4):
            x = dict(zip(I, (1, left, a)*2))
            y = dict(zip(I, (1, right, b)*2))
            ok = all(sum(v*x[i]*y[j] for v, e, i, j in row if e == 0) % m == 0
                     for row in rows.values())
            if ok:
                points.append((left, right, a, b))
        assert points == [(x, x, 0, 0) for x in range(m) if (c+l*x+q*x*x) % m == 0]
        if coeff == (-2, 0, 1) and m in (2, 3, 4, 7):
            assert len(points) == {2: 1, 3: 0, 4: 0, 7: 2}[m]


def clean(values):
    return {key: v for key, v in values.items() if v}


def laurent(coeff):
    rows = equations(*coeff)
    # Store matrices as {(t exponent, row, column): integer}.
    X = {U: 0, partner(U): 0, S: 0, partner(S): 0}
    Y = {U: 0, partner(U): 0, S: -1, partner(S): -1}
    special = {(e+f, i, j): 1 for i, e in {0: 0, **X}.items()
               for j, f in {0: 0, **Y}.items()}
    D = {(0, 0, 0): 1, (0, U, 0): 1, (0, 0, U): 1}
    products = {}
    alpha = defaultdict(int)
    for i, j in product(I, repeat=2):
        M = defaultdict(int)
        for r in (i, *rows):
            M[0, r, j] += 1
            for h, row in rows.items():
                for v, e, ii, jj in row:
                    if (i, j) == (ii, jj):
                        M[e, r, h] -= v
        products["P", i, j] = clean(M)
        if i in X and j in Y:
            alpha[("P", i, j), X[i]+Y[j]] += 1
            for h, row in rows.items():
                alpha[("E", h, j), Y[j]] -= 1
                for v, e, ii, jj in row:
                    if (i, j) == (ii, jj):
                        alpha[("E", i, h), X[i]+Y[j]+e] += v
    for i in I:
        if i in X and i != U:
            alpha[("E", i, 0), X[i]] += 1
        if i in Y and i != U:
            alpha[("E", 0, i), Y[i]] += 1
    alpha = clean(alpha)
    assert all(e in (-1, 0) for name, e in alpha)
    assert [name for name, M in products.items() if any(e for e, i, j in M)] == [("P", S, S)]
    check = defaultdict(int, special)
    for (name, exp), value in alpha.items():
        typ, i, j = name
        if typ == "E":
            assert i != j
            products[name] = {(0, i, j): 1}
        for (e, r, col), v in products[name].items():
            check[e+exp, r, col] -= value*v
    assert clean(check) == D

    # Independent parameters for the second map and the third-mode shear.
    # Contract the output at the special slice. A nonseparable matrix
    # functional tests all its entries in a single scalar polynomial.
    for seed in (0, 1, 2):
        def weight(i, j):
            return ((i+2)*(j+3)+seed*(i-j)) % 17 - 5

        poly = defaultdict(int)
        for (e, i, j), value in special.items():
            poly[e, 0] += weight(i, j)*value
        for (name, exp), value in alpha.items():
            for (e, i, j), v in products[name].items():
                poly[e, exp] -= weight(i, j)*value*v
        power = {(0, 0): 1}
        base = sum(weight(i, j)*v for (_, i, j), v in D.items())
        for n in range(1, 9):
            nxt = defaultdict(int)
            for (i, j), x in power.items():
                for (u, v), y in poly.items():
                    nxt[i+u, j+v] += x*y
            power = clean(nxt)
            assert sum(power.get((j, -j), 0) for j in range(n+1)) == base**n


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    for coeff in ((-2, 0, 1), (1, 0, 0), (0, 0, 1), (1, 1, 1)):
        chart(coeff)
        laurent(coeff)
    print("Passed 4 charts over 7 rings, Laurent slice identities and scalar power checks through 8.")
