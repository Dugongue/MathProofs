# A finite check of the pencil

Run this Python 3.10 or later example with NumPy from the directory containing [Degree](Degree.md). It reads the three rows directly from the displayed matrix. Use 64-bit integers and leave assertions enabled.

The signed sums are checked over the integers. The remaining computations are over the field of 97 elements. They verify slice independence at zero, test all parameters for the recurrence and exhibit the resulting basis change at each root. Independence then follows at every parameter from the fixed quotient by the auxiliary slices. The tangent calculation normalizes a nonzero diagonal pivot and differentiates the rank-one reconstruction from the pivot row and column. The kernel in the slice space should have dimension one, accounting for scalar multiples. We test this at every recovered extra point. For the auxiliary points we use zero and the first root, sampling every ninth auxiliary point in the largest instance.

| Slices | Roots modulo 97 |
| --- | --- |
| 19 | 41, 56 |
| 55 | 14, 16, 81, 83 |
| 109 | 22, 29, 31, 48, 49, 66, 68, 75 |

These checks do not rule out additional rank-one points on their own. That step uses [Sections](Sections.md).

```python
from itertools import combinations
from pathlib import Path
import numpy as np
p = 97
t = Path('Degree.md').read_text(encoding='utf8')
X = np.array([[int(v) for v in row.split('&')] for row in t.split('\\begin{pmatrix}')[1].split('\\end{pmatrix}')[0].strip().split('\\\\\n')])
Y = np.zeros((9, 18), int)
for c in range(18):
    b, c0 = divmod(c, 9)
    u, v = divmod(c0, 3)
    Y[[u, v + 3, 6 + (u + v + b) % 3], c] = 1
J = np.diag([1] * 9 + [-1] * 9)
assert not (X @ J @ Y.T).any()
assert (X @ J @ X.T == np.array([[0, 1, 0], [1, 0, 0], [0, 0, 2]])).all()

def rank(A):
    B = A.reshape((len(A), -1)).copy() % p
    n = 0
    while len(B):
        i = B[0].nonzero()[0]
        if i.size:
            n += 1
            j = i[0]
            u = B[0] * pow(int(B[0, j]), -1, p) % p
            B[1:] = (B[1:] - B[1:, j, None] * u) % p
        B = B[1:]
    return n

def tangent(W, v):
    i = np.flatnonzero(v)[0]
    v = v * pow(int(v[i]), -1, p) % p
    u = W[:, i, :]
    M = (W - v[None, :, None] * u[:, None, :] - u[:, :, None] * v[None, None, :] + W[:, i, i, None, None] * (v[:, None] * v[None, :]) % p) % p
    assert rank(M) == len(W) - 1
for k in (1, 2, 3):
    edges = list(combinations(range(k + 1), 2))
    m = len(edges)
    d = k + 2 + 9 * m
    r = 1 + 18 * m
    W = np.zeros((r, d, d), int)
    U = []
    for a, (i, j) in enumerate(edges):
        Z = np.zeros((d, 18), int)
        v = j - 1 if j > 1 else k + 1
        Z[i] = X[0]
        Z[j] = X[1]
        M = np.zeros((d, d), int)
        M[i, j] = M[j, i] = 1
        if i == 0:
            Z[v] = X[2]
            M[v, v] = 2
        Z[k + 2 + 9 * a:k + 2 + 9 * (a + 1)] = Y
        assert (Z @ J @ Z.T == M).all()
        U.extend(Z.T)
        W[18 * a:18 * (a + 1)] = Z.T[:, :, None] * Z.T[:, None, :]
    W[-1, 0, 0] = 1
    for i in range(1, k + 1):
        W[-1, i, i] = 8
    assert rank(W) == r
    roots = []
    for c in range(p):
        x = [1, c * pow(2, -1, p) % p]
        for _ in range(k):
            x.append((x[-1] ** 2 - 8) * pow(2, -1, p) % p)
        if x[-1]:
            continue
        roots.append(c)
        W[-1, k + 1, k + 1] = -c
        v = np.array(x + [0] * (d - len(x)))
        A = W[-1].copy()
        for a, (i, j) in enumerate(edges):
            A += x[i] * x[j] * np.tensordot(J.diagonal(), W[18 * a:18 * (a + 1)], 1)
        assert ((A - v[:, None] * v[None, :]) % p == 0).all()
        tangent(W, v)
    assert len(roots) == 2 ** k and 0 not in roots
    for c in (0, roots[0]):
        W[-1, k + 1, k + 1] = -c
        for v in U if k < 3 else U[::9]:
            tangent(W, v)
    print('k', k, 'slices', r, 'roots', roots, 'identity, independence, tangents passed', flush=True)
```
