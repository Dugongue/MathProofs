# Integral harmonic representatives

For an integer complex
$$\mathbb Z^m \xrightarrow{A} \mathbb Z^n \xrightarrow{B} \mathbb Z^k,\qquad BA=0,$$
how much must we multiply a class by before it has a harmonic representative over the integers?

Use the standard dot product. A closed cochain $x$ satisfies $Bx=0$. We seek the least $d>0$ with
$$d x = h + A y,\qquad Bh=0,\qquad A^T h=0,\qquad h,y\text{ integral}.$$
The insistence on an integer potential $y$ preserves torsion. For $A=[2]$, $B=0$, the harmonic projection is always zero, yet $x=1$ requires $d=2$.

## Two exact answers

Let $Z=\ker_{\mathbb Z}B$, $L=A\mathbb Z^m$, and $H=Z\cap\ker_{\mathbb Z} A^T$.

* For $x\in Z$ the answer is the order of $x$ in $Z/(L+H)$.
* The least common multiplier for every closed integer input is the exponent of this finite group, with value 1 for the zero group.

Indeed, working over the rationals, choose independent columns $C$ spanning the column space of $A$. The matrix $C^T C$ is invertible by positivity. Subtracting $C(C^T C)^{-1}C^T x$ leaves a closed, orthogonal vector. For rank zero simply keep $x$. Clear all denominators, including those of the potential. This proves finiteness since $Z$ is finitely generated. The order and exponent statements now follow from the definition of the quotient. For fixed $d,x$ the harmonic part is unique because a vector in $L\cap H$ is orthogonal to itself.

For a direct way to compute the answer, substitute $h=d x-Ay$. Closedness follows from $BA=0$. The remaining equations are exactly
$$A^T A y=d A^T x.$$
Compute the **integral** kernel of the matrix with first column $-A^T x$ followed by $A^T A$. Project this kernel onto the first coordinate. Its positive generator is the desired multiplier, and any lift provides $y$. Replacing $x$ by $x+Av$ replaces $y$ by $y+dv$, so the answer depends only on the class.

The code starts with the standard basis and imposes one equation at a time. If the row takes values $a,b$ on two basis vectors, choose $u,v$ with $ua+vb=g=\gcd(a,b)>0$. The two new columns have coefficient pairs $(u,v)$ and $(-b/g,a/g)$. Their determinant is one and the row values become $g,0$. Skip zero pairs. After reducing the entire row, discard the pivot column if the row is nonzero. Induction proves that the remaining columns form a basis of the full integral kernel. The same reduction on the first coordinate computes the generator and its lift. For the uniform question use the least common multiple over a basis of $Z$. Necessity follows by testing the basis and sufficiency by linearly combining the scaled lifts.

The arithmetic engine independently decides whether the normal equations have an integral solution with a strictly smaller positive multiplier. Verification checks the supplied witnesses, replays those decisions, reconstructs the cycle basis when needed and compares the least common multiple. This is an exact arithmetic algorithm with a written correctness argument. The Lean results on Hilbert spaces are separate.

## Examples

For the consistently oriented cycle of length $n$, the sum $t$ of edge values identifies cochains modulo gradients with the integers. A gradient telescopes to zero, and partial sums around the cycle give an integer potential for any zero-sum input. Harmonic cochains are constant. Thus $n$ must divide $dt$, which is also sufficient. The individual answer is $n/\gcd(n,t)$ and the uniform answer is $n$.

For a family with a nonzero outgoing map, take $A=s(p,q,0)^T$ and $B=(-q,p,1)$ where $\gcd(p,q)=1$ and $s>0$. Closed inputs are $(a,b,qa-pb)$. The normal equation becomes
$$s(p^2+q^2)y=d(pa+qb).$$
Writing $M=s(p^2+q^2)$, the individual multiplier is $M/\gcd(M,pa+qb)$ and the uniform multiplier is $M$ by Bézout. This gives a direct test even when the exact lattice is unsaturated.

## Running the code

Extract the Python files from the [arithmetic engine source](../EngineArithmetic/Source.md). Save the block below as `integral_hodge.py` beside them and run `python -B integral_hodge.py` with Python 3.11 or later and assertions enabled. The tests include cycles, torsion, a mixed example, invalid inputs and altered certificates. The solver uses exact integers. Quantifier elimination can be costly as the matrices grow.

~~~python
from integral_hodge import solve, verify

A = [[-1, 1, 0], [0, -1, 1], [1, 0, -1]]
answer = solve(A, [])
assert verify(A, [], answer)
assert answer["multiplier"] == 3
~~~

## integral_hodge.py

~~~python
"""Integral Hodge representatives with exact minimum multipliers.

Put the EngineArithmetic Python files on the import path.  Matrices are lists
of rows of integers.  A has one row per middle coordinate, B=[] means there
is no outgoing differential.  The inner product is the standard dot product.
Call solve(A, B) for the uniform multiplier or solve(A, B, x) for one class.
Replay a JSON round trip with verify(A, B, result, x) using the same x.

The admissible d form a subgroup of the integers.  For a closed x, the
condition is A^T A y = d A^T x over the integers.  A rational orthogonal
projection exists, so clearing denominators gives some positive d.  Project
the integral kernel of [A^T x | -A^T A] onto the first coordinate to
obtain its positive generator and keep a lift y.  The Engine checks that
the original normal equations have no strictly smaller positive d.
For a basis of the integral kernel of B, take the lcm of these generators.
Every integral linear combination of basis vectors then has a lift at this
common multiplier, and each basis element is itself a required input.
"""
from math import gcd, lcm
import json
import engine


def _require(test):
    if not test:
        raise ValueError("invalid complex, closed cochain or certificate")


def _vector(v, n):
    return type(v) is list and len(v) == n and all(type(a) is int for a in v)


def _dot(u, v):
    return sum(a * b for a, b in zip(u, v, strict=True))


def _apply(M, v):
    return [_dot(row, v) for row in M]


def _identity(n):
    return [[int(i == j) for i in range(n)] for j in range(n)]


def _bezout(a, b):
    u, v, s, t = 1, 0, 0, 1
    while b:
        q = a // b
        a, b = b, a - q * b
        u, s = s, u - q * s
        v, t = t, v - q * t
    return (a, u, v) if a >= 0 else (-a, -u, -v)


def _split(row, columns):
    """Unimodular changes split off one column mapping to the positive gcd."""
    basis = columns.copy()
    for i in range(1, len(basis)):
        p, q = basis[0], basis[i]
        a, b = _dot(row, p), _dot(row, q)
        if not b:
            continue
        g, u, v = _bezout(a, b)
        basis[0] = [u * x + v * y for x, y in zip(p, q)]
        basis[i] = [(a // g) * y - (b // g) * x for x, y in zip(p, q)]
    if not basis or not _dot(row, basis[0]):
        return None, basis
    if _dot(row, basis[0]) < 0:
        basis[0] = [-x for x in basis[0]]
    return basis[0], basis[1:]


def _kernel(M, n):
    # Each two-column operation has determinant one. Dropping a nonzero
    # pivot therefore retains the full integral kernel, including saturation.
    columns = _identity(n)
    for row in M:
        _, columns = _split(row, columns)
    return columns


def _prepare(A, B, x):
    _require(type(A) is list and type(B) is list)
    n = len(A)
    _require(not n or type(A[0]) is list)
    m = len(A[0]) if n else 0
    _require(all(_vector(r, m) for r in A) and all(_vector(r, n) for r in B))
    cols = [list(c) for c in zip(*A)]
    _require(all(not any(_apply(B, c)) for c in cols))
    if x is None:
        vectors = _kernel(B, n)
    else:
        _require(_vector(x, n) and not any(_apply(B, x)))
        vectors = [x]
    return cols, [_apply(cols, c) for c in cols], vectors


def _smaller(gram, rhs, d):
    names = ["d"] + ["y" + str(i) for i in range(len(rhs))]
    terms = [[">=", {"d": 1}, 1], ["<", {"d": 1}, d]]
    for row, a in zip(gram, rhs):
        terms.append(["=", dict(zip(names, [-a] + row)), 0])
    return {"kind": "arithmetic", "prefix": [["exists", s] for s in names],
            "formula": ["and", *terms]}


def _one(A, cols, gram, z):
    rhs = _apply(cols, z)
    M = [[-a] + row for row, a in zip(gram, rhs)]
    lift, _ = _split([1] + [0] * len(rhs), _kernel(M, 1 + len(rhs)))
    _require(lift is not None)
    d, *y = lift
    h = [d * v - w for v, w in zip(z, _apply(A, y))]
    problem = _smaller(gram, rhs, d)
    proof = engine.solve(problem)
    _require(proof["answer"] is False and engine.verify(problem, proof))
    return dict(z=z, d=d, y=y, h=h, proof=proof)


def solve(A, B, x=None):
    """Return the least positive d and certificates for the indicated inputs."""
    cols, gram, vectors = _prepare(A, B, x)
    rows = [_one(A, cols, gram, z) for z in vectors]
    return dict(multiplier=lcm(*(r["d"] for r in rows)), rows=rows)


def verify(A, B, result, x=None):
    """Check direct witnesses and replay all lower bounds without solving."""
    try:
        cols, gram, vectors = _prepare(A, B, x)
        _require(type(result) is dict and set(result) == {"multiplier", "rows"})
        rows = result["rows"]
        _require(type(rows) is list and len(rows) == len(vectors))
        d_all = 1
        for r, z in zip(rows, vectors):
            _require(type(r) is dict and set(r) == {"z", "d", "y", "h", "proof"})
            d, y, h, proof = r["d"], r["y"], r["h"], r["proof"]
            _require(type(d) is int and d > 0 and _vector(y, len(cols)))
            _require(_vector(r["z"], len(A)) and r["z"] == z and _vector(h, len(A)))
            _require(h == [d * v - w for v, w in zip(z, _apply(A, y))])
            _require(not any(_apply(B, h)) and not any(_apply(cols, h)))
            problem = _smaller(gram, _apply(cols, z), d)
            _require(proof["answer"] is False and engine.verify(problem, proof))
            d_all = lcm(d_all, d)
        return type(result["multiplier"]) is int and result["multiplier"] == d_all
    except (TypeError, ValueError, KeyError, IndexError, AttributeError, ArithmeticError):
        return False

def _test():
    from copy import deepcopy

    def check(A, B, d, x=None):
        answer = json.loads(json.dumps(solve(A, B, x)))
        assert answer["multiplier"] == d and verify(A, B, answer, x)
        return answer

    check([], [], 1)
    check([[], []], [[2, 3]], 1)
    check([[0], [0]], [[1, 0], [0, 1]], 1)
    check([[2]], [], 2)
    check([[2]], [], 1, [2])
    check([[6, 10]], [], 2)
    check([[123456789012345678901]], [], 123456789012345678901)
    for n in range(3, 9):
        A = [[int((i + 1) % n == j) - int(i == j) for j in range(n)] for i in range(n)]
        check(A, [], n)
        for t in range(n + 1):
            check(A, [], n // gcd(t, n), [t] + [0] * (n - 1))
    # A torsion component of order two, a triangle, and a closedness
    # equation on the last two coordinates. The least multiplier is six.
    A = [[2, 0, 0], [0, 1, 0], [0, -1, 1], [0, 0, -1], [0, 0, 0], [0, 0, 0]]
    B = [[0, 0, 0, 0, 2, 3]]
    x = [1, 1, 0, 0, 3, -2]
    check(A, B, 6)
    answer = check(A, B, 6, x)
    assert answer["rows"][0]["h"] == [0, 2, 2, 2, 18, -12]
    for key in ("z", "y", "h"):
        bad = deepcopy(answer)
        bad["rows"][0][key][0] += 1
        assert not verify(A, B, bad, x)
    bad = deepcopy(answer)
    bad["rows"][0]["proof"]["answer"] = True
    assert not verify(A, B, bad, x)
    bad = deepcopy(answer)
    bad["rows"][0]["proof"]["paid"] += 1
    assert not verify(A, B, bad, x)
    # Double a valid witness. Even a correctly solved lower-bound query
    # now reports a smaller feasible d, so this certificate must fail.
    bad = deepcopy(answer)
    row = bad["rows"][0]
    row["d"] = bad["multiplier"] = 12
    for key in ("y", "h"):
        row[key] = [2 * a for a in row[key]]
    cols, gram, _ = _prepare(A, B, x)
    row["proof"] = engine.solve(_smaller(gram, _apply(cols, x), 12))
    assert row["proof"]["answer"] is True and not verify(A, B, bad, x)
    for a, b, v in [([[1]], [[1]], None), (A, B, [1] * 6), ([[True]], [], None)]:
        try:
            solve(a, b, v)
        except ValueError:
            continue
        raise AssertionError("invalid input accepted")
    print("Integral Hodge checks passed")


if __name__ == "__main__":
    _test()
~~~
