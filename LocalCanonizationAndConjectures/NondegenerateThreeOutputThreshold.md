# Three Boolean quadratic outputs with nondegenerate scalar polar forms

Let \(Q\colon\mathbb F_2^n\to\mathbb F_2^3\) be given by quadratic polynomials, and let \(B_1,B_2,B_3\) be their alternating polar forms. Assume that each of the seven nonzero binary linear combinations of the \(B_i\) is nondegenerate on the entire domain.

**Theorem.** If \(n\ge8\), a deterministic polynomial-time algorithm constructs an affine section of \(Q\). There is a six-dimensional example satisfying the full nondegeneracy hypothesis with no affine section. Thus eight is sharp within this subclass.

Write \(M_i\) for the symmetric alternating matrix of \(B_i\), and put \(T=M_1^{-1}M_2\). The matrices \(M_2\) and \(M_1+M_2\) are invertible, so \(Tv\) is neither zero nor \(v\) for nonzero \(v\). The function \(q'(v)=B_3(v,Tv)\) is quadratic with zero constant. It always has a nonzero zero supported on at most three coordinates. Indeed if every basis vector gives one and every sum of two basis vectors gives one, every linear and every mixed coefficient in its multilinear expansion is one. A sum of three distinct basis vectors then gives \(3+3=0\) over \(\mathbb F_2\). Thus a suitable \(v\ne0\) is found by enumerating supports of size at most three.

Set \(w=Tv\). The equality \(M_1 w=M_2v\) gives
\[
 B_1(v,w)=B_2(v,v)=0,\qquad
 B_2(v,w)=B_1(w,w)=0.
\]
The remaining polar value \(B_3(v,w)\) vanishes by the choice of \(v\). The common annihilator of \(v,w\) for all three forms has codimension at most five: its six constraints include the duplicate \(B_1(w,\cdot)=B_2(v,\cdot)\). It contains \(v,w\) and has dimension at least three. Choose a third independent vector in it by linear algebra. These vectors span a jointly isotropic three-plane \(W\).

For every \(z\ne0\) in \(W\), the map \(a\mapsto B(a,z)\) to \(\mathbb F_2^3\) is surjective. Otherwise a nonzero functional killing its image would put \(z\) in the radical of a prohibited singular combination. The affine derivative of \(Q\) along \(W\) at \(a\) fails injectivity precisely when \(Q(z)+Q(0)+B(a,z)=0\) for some nonzero \(z\in W\). The seven bad sets in \(a\) each have density \(1/8\), so they cannot cover the domain. A good \(a\) can be found by scanning supports of size at most three. In fact the determinant of the linear part of \(Q|_{a+W}\), in the chosen basis of \(W\), is a polynomial of degree at most three in \(a\). It is nonzero as a Boolean function by the union bound. In its multilinear expansion take a nonzero monomial of minimum degree. Evaluation on its indicator vector gives one, because no proper submonomial has a nonzero coefficient. Thus scanning finds an invertible derivative, and inverting it gives the affine section.

## A six-dimensional pencil with no affine section

Encode a matrix row by an integer whose bit of index \(j\), starting at zero, is the entry in column \(j\). Use the three matrices with the following row lists:
\[
 (44,32,9,21,8,3),\qquad (52,16,25,20,15,1),\qquad (36,8,49,34,4,13).
\]
Each is symmetric with zero diagonal. For each matrix take its upper triangular entries as quadratic coefficients. This yields a quadratic map with the specified polars. The following exact verifier checks nondegeneracy of all seven forms and the absence of a jointly isotropic three-plane.

First fix a nonzero vector \(v\), written as its six-bit integer. Its common annihilator \(K_v\) has dimension three by nondegeneracy of the pencil, since the map \(B(v,\cdot)\) has output rank three. Any jointly isotropic three-plane containing \(v\) would have to be \(K_v\). Let \(x\) be the least integer in \(K_v\setminus\{0,v\}\) and \(y\) the least integer in \(K_v\setminus\{0,v,x,v+x\}\). The exact values of \(B(x,y)\), in order \(v=1,\ldots,63\), are
\[
\begin{array}{rrrrrrrrr}
1&7&2&5&3&4&6&6&3\\
7&6&3&1&4&2&6&5&4\\
3&3&7&7&7&1&6&5&6\\
4&4&6&2&5&5&5&1&3\\
4&5&6&7&3&1&1&1&2\\
1&6&7&5&2&4&1&4&2\\
3&4&2&7&5&2&3&7&2
\end{array}
\]
In particular none of the \(K_v\) is jointly isotropic. Any affine section would produce a jointly isotropic three-plane as its direction, since the polar map vanishes on a plane where \(Q\) is affine. This rules out a section.

The matrix and table assertions can be reproduced by the following complete verifier.

~~~python
matrices = [
    (44, 32, 9, 21, 8, 3),
    (52, 16, 25, 20, 15, 1),
    (36, 8, 49, 34, 4, 13),
]
table = (
    1, 7, 2, 5, 3, 4, 6, 6, 3,
    7, 6, 3, 1, 4, 2, 6, 5, 4,
    3, 3, 7, 7, 7, 1, 6, 5, 6,
    4, 4, 6, 2, 5, 5, 5, 1, 3,
    4, 5, 6, 7, 3, 1, 1, 1, 2,
    1, 6, 7, 5, 2, 4, 1, 4, 2,
    3, 4, 2, 7, 5, 2, 3, 7, 2,
)

def parity(value):
    return value.bit_count() % 2

def apply(matrix, vector):
    return sum(parity(row & vector) << j for j, row in enumerate(matrix))

def polar(v, w):
    return sum(parity(v & apply(matrix, w)) << i
               for i, matrix in enumerate(matrices))

for matrix in matrices:
    for i in range(6):
        assert (matrix[i] >> i) & 1 == 0
        for j in range(6):
            assert (matrix[i] >> j) & 1 == (matrix[j] >> i) & 1

for mask in range(1, 8):
    combined = [0] * 6
    for i, matrix in enumerate(matrices):
        if mask >> i & 1:
            combined = [left ^ right for left, right in zip(combined, matrix)]
    assert len({apply(combined, v) for v in range(64)}) == 64

for v, expected in enumerate(table, 1):
    kernel = [x for x in range(64) if polar(v, x) == 0]
    assert len(kernel) == 8
    x = next(x for x in kernel if x not in (0, v))
    y = next(y for y in kernel if y not in (0, v, x, v ^ x))
    assert polar(x, y) == expected != 0
assert len(table) == 63
~~~
