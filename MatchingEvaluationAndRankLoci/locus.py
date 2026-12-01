"""Recover all ternary label vectors of rank at most r with a degree certificate.

Matrices of the pencil are lists of rows. The routine returns None when the
leading-degree test fails. For fixed r,D it has polynomial arithmetic cost.
"""
from itertools import combinations, combinations_with_replacement, permutations


def subtract(target, source, scale):
    for m, c in source.items():
        value = (target.get(m, 0) - scale*c) % 3
        if value:
            target[m] = value
        else:
            target.pop(m, None)


def multiply(a, b):
    result = {}
    for m, v in a.items():
        for n, w in b.items():
            key = tuple(sorted(m+n))
            result[key] = (result.get(key, 0)+v*w) % 3
    return {m:v for m,v in result.items() if v}


def minors(slices, size):
    y, x = len(slices[0]), len(slices[0][0])
    forms = [[{(k,):a[i][j] for k,a in enumerate(slices) if a[i][j]}
              for j in range(x)] for i in range(y)]
    for rows in combinations(range(y), size):
        for columns in combinations(range(x), size):
            polynomial = {}
            for perm in permutations(range(size)):
                inversions = sum(perm[i] > perm[j] for i,j in combinations(range(size),2))
                term = {():1}
                for i,j in enumerate(perm):
                    term = multiply(term, forms[rows[i]][columns[j]])
                subtract(polynomial,term,-((-1)**inversions))
            if polynomial:
                yield polynomial


def pivot_table(equations):
    pivots = {}
    for equation in equations:
        row = dict(equation)
        while row:
            m = max(row)
            if m not in pivots:
                c = row[m]
                pivots[m] = {i:(c*v) % 3 for i,v in row.items()}
                break
            subtract(row,pivots[m],row[m])
    return pivots


def nullspace(equations, width):
    pivots = pivot_table(equations)
    basis = []
    for free in range(width):
        if free in pivots:
            continue
        vector = [0]*width
        vector[free] = 1
        for col in sorted(pivots):
            vector[col] = -sum(v*vector[i] for i,v in pivots[col].items() if i != col) % 3
        basis.append(vector)
    return basis


def recovered_points(slices, r, degree):
    labels = len(slices)
    if degree < max(3,r+1):
        raise ValueError("degree too small for the supplied relations")
    levels = [list(combinations_with_replacement(range(labels),t)) for t in range(degree+1)]
    mons = [m for level in levels for m in level]
    index = {m:i for i,m in enumerate(mons)}
    width = len(mons) - len(levels[-1])
    relations = list(minors(slices,r+1))
    relations.extend({(i,i,i):1,(i,):2} for i in range(labels))

    def equations():
        for relation in relations:
            top = max(len(m) for m in relation)
            for multiple in levels[degree-top]:
                yield {index[tuple(sorted(m+multiple))]:v for m,v in relation.items()}

    pivots = pivot_table(equations())
    if any(j not in pivots for j in range(width,len(mons))):
        return None
    reduction = [{j:1} for j in range(width)]
    for j in range(width,len(mons)):
        row = {}
        for i,v in pivots[j].items():
            if i != j:
                subtract(row,reduction[i],v)
        reduction.append(row)

    spaces = [((), [[int(j==i) for j in range(width)] for i in range(width)])]
    for label in range(labels):
        cols = [reduction[index[tuple(sorted(m+(label,)))]] for m in mons[:width]]
        children = []
        for prefix, basis in spaces:
            products = [[sum(row[k]*v for k,v in col.items()) % 3 for col in cols] for row in basis]
            for scalar in range(3):
                def eigenspace_equations():
                    for j in range(width):
                        values = [(p[j]-scalar*b[j]) % 3 for p,b in zip(products,basis)]
                        yield {i:v for i,v in enumerate(values) if v}
                coeffs = nullspace(eigenspace_equations(),len(basis))
                if coeffs:
                    sub = [[sum(c[i]*basis[i][j] for i in range(len(basis))) % 3
                            for j in range(width)] for c in coeffs]
                    children.append((prefix+(scalar,),sub))
        spaces = children

    points = []
    for v,_ in spaces:
        matrix = [[sum(t*a[i][j] for t,a in zip(v,slices)) % 3 for j in range(len(slices[0][0]))]
                  for i in range(len(slices[0]))]
        if len(pivot_table({j:t for j,t in enumerate(row) if t} for row in matrix)) <= r:
            points.append(v)
    return points
