"""Determinant triples of raw bilinear maps with flag-shaped relations over F3."""
from itertools import product
from linear3 import combine, det, elimination, eye, multiply, null
from path_signs import OutsideClass, supplement


def canonical_flag(relations, duals, width, other):
    equations = []
    for x, z in product(relations, duals):
        equations.append([sum(x[a*other+j]*z[b*other+j] for j in range(other)) % 3
                          for a,b in product(range(width),repeat=2)])
    vectors = null(equations, width**2)
    mats = [[row[i*width:(i+1)*width] for i in range(width)] for row in vectors]
    gram = [[sum(x[i][j]*y[j][i] for i,j in product(range(width),repeat=2)) % 3
             for y in mats] for x in mats]
    radical = []
    for coeff in null(gram, len(mats)):
        row = combine(coeff, vectors)
        radical.append([row[i*width:(i+1)*width] for i in range(width)])
    layers = [eye(width)]
    while layers[-1]:
        previous = layers[-1]
        image = supplement([], [v for matrix in radical for v in multiply(previous,matrix)], width)
        if len(image) >= len(previous):
            raise OutsideClass("trace radical does not give a decreasing flag")
        layers.append(image)
    adapted, blocks = [], []
    for layer in reversed(layers[:-1]):
        block = supplement(adapted, layer, width)
        blocks.append(block)
        adapted.extend(block)
    expected_dimension = sum(len(b)*sum(map(len, blocks[:i+1])) for i,b in enumerate(blocks))
    if expected_dimension != len(mats):
        raise OutsideClass("one-sided preserving algebra is smaller than a full flag algebra")
    return blocks


def read_flags(table):
    u = len(table)
    v = len(table[0]) if u else 0
    n = len(table[0][0]) if v else 0
    if not n or any(len(row)!=v or any(len(z)!=n for z in row) for row in table):
        raise OutsideClass("positive rectangular dimensions required")
    columns = [z for row in table for z in row]
    eq = list(zip(*columns))
    if len(elimination(eq,u*v)[1]) != n:
        raise OutsideClass("output must be spanned by the products")
    k = null(eq, u*v)
    def swap(rows):
        return [[x[i*v+j] for j in range(v) for i in range(u)] for x in rows]
    left = canonical_flag(k, eq, u, v)
    right = canonical_flag(swap(k),swap(eq),v,u)
    shape, words = [], []
    for a in left:
        row = []
        for b in right:
            outputs = [combine([s*t % 3 for s in x for t in y], columns) for x,y in product(a,b)]
            keep = any(any(z) for z in outputs)
            row.append(keep)
            if keep:
                words.extend(outputs)
        shape.append(tuple(row))
    if len(words) != n or not det(words):
        raise OutsideClass("surviving products do not form the output basis")
    dims_l, dims_r = tuple(map(len,left)), tuple(map(len,right))
    signature = (dims_l, dims_r, tuple(shape))
    frame = det(sum(left,[])), det(sum(right,[])), det(words)
    gens = [(2,1,pow(2,sum(w for w,h in zip(dims_r,row) if h),3)) for row in shape]
    gens += [(1,2,pow(2,sum(dims_l[i] for i,row in enumerate(shape) if row[j]),3))
             for j in range(len(right))]
    return signature, frame, gens


def signs(source, target):
    key, a, generators = read_flags(source)
    try:
        other, b, _ = read_flags(target)
    except OutsideClass:
        return set()
    if key != other:
        return set()
    group = {tuple(x*y % 3 for x,y in zip(a,b))}
    for g in generators:
        group |= {tuple(x*y % 3 for x,y in zip(s,g)) for s in group}
    return group
