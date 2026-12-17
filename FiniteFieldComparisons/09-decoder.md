# Full-rank count decoder

[Verification guide](06-verification.md)

Suggested filename: `decoder.py`

```python
"""Exact decoder for Sections 1-3 of frontiers.pdf. Python 3.9+."""
from collections import Counter
from math import prod, comb


def parameters(m, e):
    """Return intermediate dimension, repetitions, original width, padding."""
    if m < 1 or not 0 <= e <= m*(m-1)//2:
        raise ValueError("Expected a nonempty simple graph")
    d = e + 2
    t = d*m + e + 2
    n = m + t*e
    return d, t, n, m*n + m*(m+1) + 3


def columns(m, edges):
    """Stream prescribed-row tuples. Each specified value is one."""
    edges = list(edges)
    _, t, _, k = parameters(m, len(edges))
    if len({tuple(sorted(pair)) for pair in edges}) != len(edges):
        raise ValueError("Repeated edge")
    for i in range(m):
        yield (i,)
    for u, v in edges:
        if not (0 <= u < m and 0 <= v < m and u != v):
            raise ValueError("Invalid edge")
        for _ in range(t):
            yield (u, v)
    for _ in range(k):
        yield ()


def exact(a, b):
    q, rem = divmod(a, b)
    if rem:
        raise ValueError("Nonintegral quotient")
    return q


def unpad(m, k, total):
    """Recover unpadded C_s by centered digits and triangular elimination."""
    B = 1 << k
    co = []
    for _ in range(m+1):
        digit = (total+B//2) % B - B//2
        co.append(digit)
        total = exact(total-digit, B)
    if total:
        raise ValueError("Overflow")
    out = []
    for s in range(m+1):
        basis = [1]
        for i in range(m-s):
            basis = [a-(b << i) for a,b in zip([0]+basis, basis+[0])]
        c = exact(co[s], basis[0])
        if c < 0:
            raise ValueError("Negative rank count")
        out.append(c)
        for j,b in enumerate(basis):
            co[s+j] -= c*b
    return out


def gaussian(m, j, q):
    return exact(prod(q**m-q**i for i in range(j)),
                 prod(q**j-q**i for i in range(j)))


def coefficient(m, n, d, s, q=2):
    return sum(gaussian(m-s, j-s, q)*prod(q**d-q**i for i in range(j))
               * q**((d-j)*n) for j in range(s, min(m,d)+1))


def rank_histogram(m, n, pair_counts, q=2):
    C = []
    for d, value in enumerate(pair_counts):
        for s,c in enumerate(C):
            value -= c*coefficient(m,n,d,s,q)
        C.append(exact(value,coefficient(m,n,d,d,q)))
    return C


def decode(m, e, full_count):
    """No edge list is given. Return {(components, edge_count): multiplicity}."""
    d,t,n,k = parameters(m,e)
    C = unpad(m,k,full_count)
    F = sum(c*coefficient(m,n,d,s) for s,c in enumerate(C))
    value = exact(F, 1 << ((d-1)*m+(d-2)*t*e))
    A = {}
    for j in range(e+1):
        value, row = divmod(value,(1 << t)-1)
        for i in range(m+1):
            row, digit = divmod(row, (1 << d)-1)
            if digit:
                A[i,j] = digit
        if row:
            raise ValueError("Chromatic digit overflow")
    if value or sum(A.values()) != 2**e or A.get((m,0)) != 1:
        raise ValueError("Inconsistent data")
    return A


def tutte(m, A):
    """Ordinary coefficients keyed by (x degree,y degree)."""
    c = min(i for i,j in A)
    result = Counter()
    for (i,j),v in A.items():
        a,b = i-c,j-m+i
        for x in range(a+1):
            for y in range(b+1):
                result[x,y] += v*comb(a,x)*comb(b,y)*(-1)**(a+b-x-y)
    return {k:v for k,v in result.items() if v}


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("vertices", type=int)
    parser.add_argument("edges", type=int)
    parser.add_argument("hex_count", help="Full-row-rank count, hexadecimal")
    args = parser.parse_args()
    print(tutte(args.vertices,decode(args.vertices,args.edges,int(args.hex_count,16))))
```
