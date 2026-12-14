"""Small extension fields, edge tangents and trace descent. Standard library."""
from itertools import combinations, product
from functools import reduce
from operator import xor


def arithmetic(p, s, t):
    q = p ** s
    if p == 2 and s == 3:
        add = xor
        def mul(i, j):
            w = 0
            for _ in range(3):
                if j & 1:
                    w ^= i
                j >>= 1
                i <<= 1
                if i & 8:
                    i ^= 11  # x^3+x+1
            return w
    elif p == 3 and s == 2:
        def add(i, j):
            return (i+j) % 3 + 3*((i//3+j//3) % 3)
        def mul(i, j):
            return (i*j-(i//3)*(j//3)) % 3 + 3*((i*(j//3)+j*(i//3)) % 3)
    else:
        assert s == 1
        add = lambda x, y: (x+y) % p
        mul = lambda x, y: x*y % p
    elements = range(q)
    plus = lambda v: reduce(add, v, 0)
    power = lambda x, j: reduce(mul, [x]*j, 1)
    assert {power(t, i) for i in range(q-1)} == set(range(1, q))
    neg = lambda x: mul(p-1, x)
    inv = lambda x: power(x, q-2)
    sub = lambda x, y: add(x, neg(y))

    def rank(rows):
        pivots = {}
        for row in rows:
            while any(row):
                i = next(j for j, x in enumerate(row) if x)
                if i not in pivots:
                    pivots[i] = [mul(inv(row[i]), x) for x in row]
                    break
                row = [sub(x, mul(row[i], y)) for x, y in zip(row, pivots[i])]
        return len(pivots)

    # Test the trace via multiplication matrices, separately from the
    # conjugate-coordinate formula. One coefficient tests a trilinear term.
    basis = [p**i for i in range(s)]
    embeddings = [[power(x, p**j) for j in range(s)] for x in elements]
    assert rank([embeddings[b] for b in basis]) == s
    for c in elements:
        for x, y, z in product(basis, repeat=3):
            a = reduce(mul, (c, x, y, z))
            trace = sum((mul(a, b)//b) % p for b in basis) % p
            assert trace == plus(reduce(mul, row) for row in zip(
                *(embeddings[v] for v in (c, x, y, z))))

    def weight(i, j):
        return t if i < j else inv(t)

    # All support sizes through five, with every coordinate nonzero.
    for w in range(1, min(q-2, 5)+1):
        count = 0
        for rest in product(range(1, q), repeat=w-1):
            u = (1,)+rest
            count += all(u[i] == plus(mul(weight(i, j), u[j])
                         for j in range(w) if i != j) for i in range(w))
        assert count == int(w == 2)

    # One symbol per part. Exhaust all graphs on three or four symbols
    # when t has adequate order. Differentiate the actual constraints.
    cases = 0
    for k in range(3, min(4, q-2)+1):
        vertices = range(1, k+1)
        pairs = list(combinations(vertices, 2))
        D = {i: sub(1, plus(weight(i,j) for j in vertices if j != i))
             for i in vertices}
        for mask in range(1 << len(pairs)):
            edges = {e for j, e in enumerate(pairs) if mask >> j & 1}
            def equations(M):
                for x in vertices:
                    yield sub(M(0, x), M(0, 0))
                    rhs = [mul(D[x], M(0, x))]
                    for y in vertices:
                        if x == y:
                            continue
                        if tuple(sorted((x, y))) in edges:
                            rhs.append(mul(weight(x, y), M(x, y)))
                        else:
                            yield M(x, y)
                    yield sub(M(x, x), plus(rhs))
            if len(edges) == len(pairs):
                assert not any(equations(lambda x, y: 1))
            for i, j in edges:
                z = [0]*(k+1)
                z[i], z[j] = t, 1
                assert not any(equations(lambda x, y: mul(z[x], z[y])))
                cols = []
                for h in range(k+1):
                    if h != j:
                        cols.append(list(equations(lambda x, y: add(
                            z[x] if y == h else 0, z[y] if x == h else 0))))
                assert rank(zip(*cols)) == k
                cases += 1
    print("Field size", q, "trace and supports passed, edge tangent tests", cases)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    for data in ((2, 3, 2), (3, 2, 4), (5, 1, 2), (7, 1, 3)):
        arithmetic(*data)
