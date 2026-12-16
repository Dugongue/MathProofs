# Finite checks for the matrix construction

[Main proof](README.md)

Run the script below with Python 3.10 or later and assertions enabled. It tests the integer matrix formula on basis vectors, including zero padding, both for square matrices and for its rectangular extension. The signs are applied before the permutation, equivalently by transporting the diagonal mask through that permutation. Unused tail positions are treated as separate zero groups.

For the nonreduced examples let $x_0,\ldots,x_{m-1}$ be homogeneous coordinates and set $x_i x_j=x_0 x_{i+j}$, with indices beyond the range interpreted as zero. The scheme lies in the chart $x_0=1$ since every coordinate squares to zero on the complementary hyperplane. On the chart it is given by $x_i=t^i$ and $t^m=0$. The script checks both operators on the candidate invariant submodule modulo $t^m$ and checks the first failed coefficient at order $m$. These finite tests concern Sections 2 and 3. The geometric and deformation arguments require the proof in the main text.

~~~text
Integer matrices checked 725
Padded columns checked 6527
Nilpotent examples of lengths 2 through 7, padded columns checked 1254
All exact checks passed.
~~~

~~~python
"""Finite exact tests for matrix encodings of invariant subspaces.
Run with Python 3.10 or newer and assertions enabled.
"""

from itertools import product
from random import Random


def basis(n, j):
    return [int(i == j) for i in range(n)]


def complete(n, src, dst):
    """Complete a partial bijection to a permutation matrix in column order."""
    assert len(set(src)) == len(src) == len(dst) == len(set(dst))
    perm = [None] * n
    for j, i in zip(src, dst):
        perm[j] = i
    unused = iter(sorted(set(range(n)) - set(dst)))
    for j in range(n):
        if perm[j] is None:
            perm[j] = next(unused)
    assert sorted(perm) == list(range(n))
    return perm


def permute(perm, x):
    out = [0] * len(x)
    for j, i in enumerate(perm):
        out[i] = x[j]
    return out


def starts(lengths):
    total = 0
    result = []
    for length in lengths:
        result.append(total)
        total += length
    return result


def propagate(x, first, transpose=False):
    """Apply (I - (I - start_mask) S)^(-1) or its transpose."""
    y = list(x)
    if transpose:
        for j in reversed(range(1, len(x))):
            if j not in first:
                y[j - 1] += y[j]
        assert all(y[i] - (y[i+1] if i+1 < len(x) and i+1 not in first else 0)
                   == x[i] for i in range(len(x)))
    else:
        for j in range(1, len(x)):
            if j not in first:
                y[j] += y[j - 1]
        assert all(y[i] - (y[i-1] if i > 0 and i not in first else 0)
                   == x[i] for i in range(len(x)))
    return y


def cost(a):
    return max(sum(max(1, sum(map(abs, row))) for row in array)
               for array in (a, list(zip(*a))))


def compile_matrix(a, n):
    """Compile the zero-padded matrix at any common size n >= cost(a)."""
    rows, cols = len(a), len(a[0])
    assert rows and cols and all(len(row) == cols for row in a)
    assert n >= cost(a)
    slen = [max(1, sum(map(abs, col))) for col in zip(*a)]
    tlen = [max(1, sum(map(abs, row))) for row in a]
    src, dst = starts(slen), starts(tlen)
    srcfirst = set(src) | set(range(sum(slen), n))
    dstfirst = set(dst) | set(range(sum(tlen), n))
    sign = [0] * n
    left, right = [], []
    s, t = src[:], dst[:]
    for i, row in enumerate(a):
        for j, entry in enumerate(row):
            for _ in range(abs(entry)):
                left.append(s[j])
                right.append(t[i])
                sign[s[j]] = 1 if entry > 0 else -1
                s[j] += 1
                t[i] += 1
    p = complete(n, range(cols), src)
    q = complete(n, left, right)
    r = complete(n, dst, range(rows))

    def apply(x):
        y = permute(p, [v if j < cols else 0 for j, v in enumerate(x)])
        y = propagate(y, srcfirst)
        y = permute(q, [sgn*v for sgn, v in zip(sign, y)])
        y = propagate(y, dstfirst, transpose=True)
        return permute(r, [v if j in dst else 0 for j, v in enumerate(y)])

    return apply


def check(a, n=None):
    if n is None:
        n = cost(a)
    op = compile_matrix(a, n)
    for j in range(n):
        want = [row[j] if j < len(row) else 0 for row in a]
        want.extend([0] * (n - len(a)))
        assert op(basis(n, j)) == want
    return n


def fat_point(m):
    """X in P^(m-1) satisfies x_i x_j = x_0 x_(i+j), x_k = 0 for k >= m.
    Z is the space of symmetric matrices with entry (i,j) equal to z_(i+j).
    Copy Z m times and put V first. The second operator rotates the copies
    and sends each copy j to V by contraction at j.
    """
    size = (m+1) * m
    a = [[0] * size for _ in range(size)]
    b = [[0] * size for _ in range(size)]
    for i in range(size):
        a[i][i] = 1 + i // m
    for j in range(m):
        source = (j+1)*m
        target = ((j+1) % m + 1)*m
        for i in range(m):
            b[target+i][source+i] = 1
            if i+j < m:
                b[i][source+i+j] = 1
    n = max(cost(a), cost(b))
    cols = check(a, n) + check(b, n)
    # Polynomial coefficients in Q[t] of each contraction of z=(1,t,...).
    # Modulo t^m the image is t^j times the first line. The first failure
    # over Q[t]/(t^(m+1)) occurs for j=1 and i=m-1, giving -t^m.
    for j in range(m):
        for i in range(m):
            coefficients = b[i][(j+1)*m:(j+2)*m] + [0] * m
            defect = [u-v for u, v in zip(coefficients, basis(2*m, i+j))]
            assert not any(defect[:m])
            if j == 1 and i == m-1:
                assert defect[m] == -1
    # Restrict both operators to the candidate kernel, generated by the
    # vector of monomials in each block. Vanishing after quotienting by
    # the first coordinate in each block is exactly invariance. Test the
    # full coefficient equations at orders m and m+1.
    for op in (a, b):
        failures = []
        for j in range(m+1):
            for i in range(m+1):
                lead = op[i*m][j*m:(j+1)*m]
                for k in range(1, m):
                    value = op[i*m+k][j*m:(j+1)*m] + [0]*m
                    multiple = [0]*k + lead + [0]*(m-k)
                    error = [x-y for x, y in zip(value, multiple)]
                    assert not any(error[:m])
                    if error[m]:
                        failures.append((i, j, k, error[m]))
        if op is a:
            assert not failures
        else:
            assert failures == [(0, j+1, m-j, -1) for j in range(1, m)]
    return cols


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled.")
    tested = 0
    examples = 0
    for values in product(range(-2, 3), repeat=4):
        matrix = [list(values[:2]), list(values[2:])]
        tested += check(matrix, cost(matrix) + 2)
        examples += 1
    rng = Random(171)
    for _ in range(100):
        rows, cols = rng.randint(1, 6), rng.randint(1, 6)
        matrix = [[rng.randint(-3, 3) for _ in range(cols)] for _ in range(rows)]
        tested += check(matrix, cost(matrix) + 3)
        examples += 1
    print("Integer matrices checked", examples)
    print("Padded columns checked", tested)
    print("Nilpotent examples of lengths 2 through 7, padded columns checked",
          sum(fat_point(m) for m in range(2, 8)))
    print("All exact checks passed.")
~~~
