"""Raw orientation scalar for odd-degree field-norm contraction determinants.

The formal norm-form property is a source promise, not inferred by smoke tests.
"""
from linear3 import combine, det, eye, flatten, inverse, multiply, square


def trace_product(a,b):
    return sum(x*y for row,col in zip(a,zip(*b)) for x,y in zip(row,col)) % 3


def pfaffian(matrix):
    a = [list(row) for row in matrix]
    if len(a)%2:
        raise ValueError("alternating matrix must have even size")
    sign = 1
    for i in range(0,len(a),2):
        k = next((t for t in range(i+1,len(a)) if a[i][t]),None)
        if k is None:
            return 0
        if k != i+1:
            a[k],a[i+1] = a[i+1],a[k]
            for row in a:
                row[k],row[i+1] = row[i+1],row[k]
            sign = -sign
        pivot = a[i][i+1]
        sign = sign*pivot % 3
        for u in range(i+2,len(a)):
            for v in range(u+1,len(a)):
                value = (a[u][v]-pivot*(a[i][u]*a[i+1][v]-a[i][v]*a[i+1][u])) % 3
                a[u][v],a[v][u] = value, (-value)%3
    return sign


def orientation_scalar(slices,anchor=None):
    n = len(slices)
    if not n or n%2 != 1 or any(len(m)!=n or any(len(row)!=n for row in m) for m in slices):
        raise ValueError("expected an odd cube")
    units = eye(n)
    if anchor is None:
        anchor = units[0]
    if len(anchor)!=n or not any(x%3 for x in anchor):
        raise ValueError("expected a nonzero label vector")
    matrix = square(combine(anchor,[flatten(m) for m in slices]),n)
    slice_det = det(matrix)
    if not slice_det:
        raise ValueError("singular anchor")
    mi = inverse(matrix)
    z = [multiply(mi,m) for m in slices]
    gram = [[trace_product(a,b) for b in z] for a in z]
    if not det(gram):
        raise ValueError("singular trace pairing")
    gi = inverse(gram)
    pairs = [[multiply(a,b) for b in z] for a in z]
    products = [[multiply([[2*(trace_product(pairs[i][j],c)+trace_product(pairs[j][i],c))%3
                            for c in z]],gi)[0] for j in range(n)] for i in range(n)]
    columns = [combine(products[i][i],products[i]) for i in range(n)]
    frobenius = [list(row) for row in zip(*columns)]
    if not det(frobenius):
        raise ValueError("singular cubing map")
    fi = inverse(frobenius)
    difference = [[(x-y)%3 for x,y in zip(a,b)] for a,b in zip(frobenius,fi)]
    alternating = multiply(gram,difference)
    if any((alternating[i][j]+alternating[j][i])%3 for i in range(n) for j in range(n)):
        raise ValueError("Frobenius difference did not yield an alternating form")
    omit = next(i for i,x in enumerate(anchor) if x%3)
    keep = [i for i in range(n) if i != omit]
    pf = pfaffian([[alternating[i][j] for j in keep] for i in keep])
    if not pf:
        raise ValueError("degenerate quotient form")
    volume = det([list(anchor)]+[units[i] for i in keep])
    return slice_det*volume*pf % 3  # over F3 every nonzero scalar is its inverse

