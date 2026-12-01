"""Exact two-site support and commutant controls for saturated networks."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import isqrt, prod


def kernel(rows, width):
    rows = [list(map(Q, row)) for row in rows]
    pivots = []
    for j in range(width):
        p = len(pivots)
        pivot = next((i for i in range(p, len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[p], rows[pivot] = rows[pivot], rows[p]
        scale = rows[p][j]
        rows[p] = [x / scale for x in rows[p]]
        for i, row in enumerate(rows):
            if i == p or not row[j]:
                continue
            scale = row[j]
            rows[i] = [x - scale*y for x, y in zip(row, rows[p])]
        pivots.append(j)
    result = []
    for k in range(width):
        if k not in pivots:
            v = [Q(0)] * width
            v[k] = Q(1)
            for i, j in enumerate(pivots):
                v[j] = -rows[i][k]
            result.append(tuple(v))
    return result


def independent(columns, width):
    return kernel(kernel(columns, width), width)


def mat_mul(x, y, n):
    return tuple(sum(x[i*n+k]*y[k*n+j] for k in range(n))
                 for i in range(n) for j in range(n))


def commutant(basis, n):
    equations = []
    for b in basis:
        for i, j in product(range(n), repeat=2):
            row = [Q(0)] * (n*n)
            for k in range(n):
                row[i*n+k] += b[k*n+j]
                row[k*n+j] -= b[i*n+k]
            equations.append(row)
    return kernel(equations, n*n)


def trace_gram(basis, n):
    return [[sum(x[i*n+j]*y[j*n+i] for i, j in product(range(n), repeat=2))
             for y in basis] for x in basis]


def pair_support(tensor, dims, u, v):
    other = [j for j in range(len(dims)) if j not in (u, v)]
    n, m = dims[u], dims[v]
    columns = []
    for co in product(*(range(dims[j]) for j in other)):
        index = [0] * len(dims)
        for j, x in zip(other, co):
            index[j] = x
        col = []
        for i, j in product(range(n), range(m)):
            index[u], index[v] = i, j
            col.append(tensor.get(tuple(index), 0))
        columns.append(col)
    return independent(columns, n*m)


def site_algebras(support, n, m):
    annihilator = kernel(support, n*m)
    equations = [tuple(sum(l[i*m+j]*v[h*m+j] for j in range(m))
                       for i, h in product(range(n), repeat=2))
                 for l, v in product(annihilator, support)]
    a = kernel(equations, n*n)
    return a, commutant(a, n)


def recognize(tensor, dims):
    widths = {}
    algebras = [[] for _ in dims]
    for u, v in combinations(range(len(dims)), 2):
        support = pair_support(tensor, dims, u, v)
        quotient, rem = divmod(dims[u]*dims[v], len(support))
        r = isqrt(quotient)
        if rem or r*r != quotient:
            return None
        if r == 1:
            continue
        widths[u, v] = r
        for i, j, s in (
            (u, v, support),
            (v, u, [tuple(t[a*dims[v]+b] for b, a in product(range(dims[v]), range(dims[u])))
                    for t in support]),
        ):
            n = dims[i]
            a, b = site_algebras(s, n, dims[j])
            c = commutant(b, n)
            center_dim = len(b) + len(c) - len(independent(b+c, n*n))
            if len(b) != r*r or len(c) != len(a) or center_dim != 1:
                return None
            if kernel(trace_gram(b, n), len(b)):
                return None
            algebras[i].append(b)
    for i, n in enumerate(dims):
        if prod(r for e, r in widths.items() if i in e) != n:
            return None
        for b, c in combinations(algebras[i], 2):
            if any(mat_mul(x, y, n) != mat_mul(y, x, n) for x, y in product(b, c)):
                return None
    return widths


def graph_state(vertex_count, widths, shear):
    incident = [[e for e in widths if i in e] for i in range(vertex_count)]
    dims = tuple(prod(widths[e] for e in edges) for edges in incident)
    tensor = {}
    for values in product(*(range(r) for r in widths.values())):
        names = dict(zip(widths, values))
        indices = []
        for edges in incident:
            index = 0
            for e in edges:
                index = index * widths[e] + names[e]
            indices.append(index)
        terms = [[(x, 1), (x-1, i+2)] if x and shear else [(x, 1)]
                 for i, x in enumerate(indices)]
        for term in product(*terms):
            index = tuple(x for x, a in term)
            tensor[index] = tensor.get(index, 0) + prod(a for x, a in term)
    return tensor, dims


if __name__ == "__main__":
    for widths in ({(0, 1): 2, (1, 2): 2}, {(0, 1): 2, (0, 2): 2, (1, 2): 2}):
        for shear in (False, True):
            tensor, dims = graph_state(3, widths, shear)
            assert recognize(tensor, dims) == widths
    ghz = {(i, i, i): 1 for i in range(4)}
    assert all(len(pair_support(ghz, (4, 4, 4), u, v)) == 4
               for u, v in combinations(range(3), 2))
    assert recognize(ghz, (4, 4, 4)) is None
    print("Recovered two weighted graphs before and after invertible site shears.")
    print("Rejected a rank-matching GHZ tensor by its edge algebras.")
