"""Exact raw determinant triples on the one-vertex product class over F3.

A table T uses T[left][right][output]. Entries use residues 0, 1, 2.
"""
from dataclasses import dataclass
from linear3 import combine, det, elimination, eye, inverse, null


class OutsideClass(ValueError):
    pass


def evaluate(table, x, y):
    n = len(table)
    result = [0] * n
    for i, xi in enumerate(x):
        if xi:
            for j, yj in enumerate(y):
                if yj:
                    for k, coefficient in enumerate(table[i][j]):
                        result[k] += xi * yj * coefficient
    return [a % 3 for a in result]


def supplement(initial, candidates, width):
    rows = list(initial) + list(candidates)
    if not rows:
        return []
    assert all(len(row) == width for row in rows)
    _, columns, _ = elimination(list(zip(*rows)), len(rows))
    return [rows[i] for i in columns if i >= len(initial)]


def intersection(a, b, width):
    # The union of the two annihilator bases cuts out the intersection.
    return null(null(a, width) + null(b, width), width)


def rectangle(products, x_basis, n, left_eq, right_eq):
    m = len(x_basis)
    left_kernel, right_kernel = null(left_eq, m), null(right_eq, m)
    left = supplement(left_kernel, eye(m), m)
    right = supplement(right_kernel, eye(m), m)
    l, r = len(left), len(right)
    def value(x, y):
        out = [0]*n
        for i, xi in enumerate(x):
            for j, yj in enumerate(y):
                if xi and yj:
                    out = [(z + xi*yj*t) % 3 for z,t in zip(out, products[i][j])]
        return out
    columns = [value(x, y) for x in left for y in right]
    relations = null(list(zip(*columns)) if columns else [], l*r)
    left_support, right_support = [], []
    for rel in relations:
        matrix = [rel[i*r:(i+1)*r] for i in range(l)]
        left_support.extend(list(col) for col in zip(*matrix))
        right_support.extend(matrix)
    p_basis = supplement([], left_support, l)
    q_basis = supplement([], right_support, r)
    p, q = len(p_basis), len(q_basis)
    if len(relations) != p*q:
        raise OutsideClass("relations do not fill their two-factor support")
    left_flag = (left_kernel, left_kernel+[combine(v, left) for v in p_basis], eye(m))
    right_flag = (right_kernel, right_kernel+[combine(v, right) for v in q_basis], eye(m))
    cells = {}
    for i in range(3):
        for j in range(3):
            lower = [v for (a,b), basis in cells.items() if a <= i and b <= j for v in basis]
            cells[i,j] = supplement(lower, intersection(left_flag[i], right_flag[j], m), m)
    def exponent(i, j):
        return 1+(i>=1)*r+(j>=1)*l-(i==1)*q-(j==1)*p
    free = any(basis and exponent(i,j) % 2 for (i,j),basis in cells.items())
    xs = [combine(v, x_basis) for basis in cells.values() for v in basis]
    zs = [value(x,y) for (i,_), first in cells.items() if i >= 1
          for x in first for (_,j), second in cells.items() if j >= 1 and (i,j) != (1,1)
          for y in second]
    return tuple(map(len, cells.values())), xs+zs, free


@dataclass
class Readout:
    blocks: tuple
    frame: int
    free: bool
    first: int
    second: int
    dimension: int


def readout(table):
    n = len(table)
    if not n or any(len(s) != n or any(len(v) != n for v in s) for s in table):
        raise OutsideClass("a positive-dimensional cube is required")
    units = eye(n)
    left = next(((i, rows) for i, rows in enumerate(table) if det(rows)), None)
    right = next(((j, rows) for j in range(n)
                  if det(rows := [s[j] for s in table])), None)
    if left is None or right is None:
        raise OutsideClass("no invertible basis slice in a required mode")
    i, k2 = left
    j, k1 = right
    e = table[i][j]
    k1_inv, k2_inv = inverse(k1), inverse(k2)
    normalized = [[evaluate(table, x, y) for y in k2_inv] for x in k1_inv]

    def prod(x, y):
        return evaluate(normalized, x, y)

    if any(prod(e, v) != v or prod(v, e) != v for v in units):
        raise OutsideClass("failed unit identities")
    pivot = next(k for k, a in enumerate(e) if a)
    residue = []
    for v in units:
        cube = prod(prod(v, v), v)
        c = cube[pivot] * e[pivot] % 3
        if cube != [c * a % 3 for a in e]:
            raise OutsideClass("a basis cube is outside the unit line")
        residue.append(c)
    if sum(a*b for a, b in zip(residue, e)) % 3 != 1:
        raise OutsideClass("invalid residue functional")
    radical = null([residue], n)
    square = supplement([], [prod(x, y) for x in radical for y in radical], n)
    if any(sum(a*b for a, b in zip(residue, z)) % 3 for z in square):
        raise OutsideClass("radical is not an ideal")
    if any(any(prod(x, z)) or any(prod(z, x)) for x in radical for z in square):
        raise OutsideClass("radical products of length three survive")
    x_basis = supplement(square, radical, n)
    m = len(x_basis)
    products = [[prod(x, y) for y in x_basis] for x in x_basis]
    left_eq = [[products[i][j][k] for i in range(m)] for j in range(m) for k in range(n)]
    right_eq = [[products[i][j][k] for j in range(m)] for i in range(m) for k in range(n)]
    blocks, basis, free = rectangle(products, x_basis, n, left_eq, right_eq)
    frame = det([e] + basis)
    assert frame
    return Readout(blocks, frame, free, det(k1), det(k2), n)


def signs(source, target):
    """Raise OutsideClass for an ineligible source, return empty for ordinary NO."""
    a = readout(source)
    try:
        b = readout(target)
    except OutsideClass:
        return set()
    if a.blocks != b.blocks:
        return set()
    possible = (1, 2) if a.free else (a.frame*b.frame % 3,)
    units = (1, 2) if a.dimension % 2 else (1,)
    return {(a.first*b.first*s*h % 3, a.second*b.second*t*h % 3, s*t*h % 3)
            for h in possible for s in units for t in units}
