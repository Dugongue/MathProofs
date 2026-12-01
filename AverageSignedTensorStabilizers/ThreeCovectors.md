# Determinant recovery from three matched covector lines

Fix \(k=\mathbb F_q\). Given one matched projective covector line in each mode of two cubic tensors, the tests below recover the full determinant class on an explicit source condition using one ordinary TI decision query on a polynomial-size marked instance. When the source has scalar ordinary stabilizer the class decides unmarked special-linear isomorphism, provided the lines match whenever an ordinary transporter exists. For each fixed triple of nonzero source covectors the source condition holds with probability bounded below by a positive constant depending only on \(q\). The algorithm works in every characteristic and for both parities of the side length.

## 1. Normalize the covectors and test the match

For a tensor \(T\) and the specified covectors \(a_1,a_2,a_3\), write
\[
z_T=T(a_1,a_2,a_3),\qquad
M_1=T(a_1,-,-),\quad M_2=T(-,a_2,-),\quad M_3=T(-,-,a_3).
\]
Each matrix has its two remaining modes in their original order. The source tests start with \(z_T\ne0\) and all \(M_i\) invertible. A necessary target test is the same nonvanishing of the evaluation. Multiply the target third covector by the ratio of source to target evaluations, making these evaluations equal.

Use one ordinary TI query with three marked exact covectors. This is an isomorphism problem for an explicit linear signature, by appending dual sorts, the evaluation pairings and the covectors as named constants. Its polynomial-time reduction to ordinary 3TI is the linear-model theorem of Grochow and Qiao. If an ordinary transporter takes the source lines to the target lines, the product of its three line scalars is one because the evaluations agree. A scalar triple of product one corrects the three line scalars and meets the exact marks. Hence the test accepts precisely when the indicated projective lines can be matched. [Linear-model reduction, Theorem 7.3](https://doi.org/10.1137/21M1441110)

Assume the query accepted. Denote an ordinary exact-mark transporter by \((G_1,G_2,G_3)\), with determinants \(d_i\). For example \(M_1'=G_2M_1G_3^{\mathsf T}\), where primes denote target quantities after normalization of the marks. Define \(p_i=\det M_i'/\det M_i\). Then \(p_1=d_2d_3\), \(p_2=d_1d_3\), and \(p_3=d_1d_2\). In characteristic two take the unique square root of \(p_2p_3/p_1\) to find \(d_1\), and then divide in \(p_3,p_2\) to find \(d_2,d_3\).

## 2. Recover the remaining sign in odd characteristic

Set
\[
K=M_3 M_1^{-\mathsf T}M_2^{\mathsf T},\qquad
v=M_3a_2,\qquad
(u_3)_k=\sum_{i,j}(M_3^{-1})_{ji} T_{ijk},\qquad
u=M_3 M_1^{-\mathsf T}u_3 .
\]
Covariance of the contractions gives \(K'=G_1 K G_1^{\mathsf T}\), \(v'=G_1v\), and \(u'=G_1u\). For the last identity the contraction with \(M_3^{-1}\) gives \(u_3'=G_3u_3\), and \(M_3 M_1^{-\mathsf T}\) transports as \(G_1(M_3 M_1^{-\mathsf T})G_3^{-1}\). The shared slices give
\[
Ka_1=K^{\mathsf T}a_1=v,\qquad a_1^{\mathsf T}v=z_T,\qquad a_1^{\mathsf T}u=n .
\]
Here \(M_2^{\mathsf T}a_1=M_1^{\mathsf T}a_2\), \(M_3^{\mathsf T}a_1=M_1a_3\), and \(a_3^{\mathsf T}u_3=\operatorname{tr}(M_3^{-1}M_3)\).

Let \(L=K-K^{\mathsf T}\). For odd \(n\), set \(F=v\) as one column. For even \(n\), set \(F=[v\ u]\) as two columns. The remaining source test is invertibility of the alternating matrix
\[
J=\begin{pmatrix}L&F\\-F^{\mathsf T}&0\end{pmatrix}.
\]
The target matrix is obtained by congruence by \(\operatorname{diag}(G_1,I)\). Thus
\[
d_1=\frac{\operatorname{Pf}(J')}{\operatorname{Pf}(J)},\qquad d_2=p_3/d_1,\qquad d_3=p_2/d_1 .
\]
The Pfaffians are computable by alternating-form elimination in polynomial time. This gives the determinant triple of an exact-mark ordinary transporter from the decision query and linear algebra.

For a scalar-stabilized source the determinant class in \((k^\times)^3/\{(a^n,b^n,(ab)^{-n}):a,b\in k^\times\}\) is the class for every ordinary transporter. In particular the unmarked signed test is \(d_1d_2d_3=1\) with \(d_1,d_2\in(k^\times)^n\). The scalar hypothesis holds with the probability in the random stabilizer theorem. [Random stabilizers](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/LatticeProofTransfers/TensorStabilizers.md)

## 3. Positive density for the source tests

Take the three covectors to be the first coordinate covectors by fixed changes of basis. The common corner \(z=T_{111}\) is nonzero with probability \(1-1/q\). Conditional on this corner, the first matrix is invertible with probability \(\prod_{j=1}^{n-1}(1-q^{-j})\), by taking the Schur complement of the corner. After exposing the first matrix, the second shares a prescribed first row. Exposing its first column again gives a uniform Schur complement and the same conditional probability of invertibility.

Given the first and second matrices, the third has one fixed row and one fixed column, with its lower-right block uniform. In \(K=M_3(M_1^{-\mathsf T}M_2^{\mathsf T})\) the right factor fixes the first coordinate vector and has invertible lower-right block. Consequently the lower-right block of \(K\) is uniform. Its first row and column are \(v^{\mathsf T},v\) and its corner is \(z\). The Schur complement \(D\) of that corner is uniform of side \(n-1\). The third matrix is invertible precisely when \(D\) is invertible. This completes the density proof in characteristic two.

In odd characteristic, \(D-D^{\mathsf T}\) is uniform alternating. An alternating matrix has its largest possible rank with probability bounded below independently of the side length. For even side \(2t\) this follows from the nonsingularity probability \(\prod_{j=1}^{t}(1-q^{-(2j-1)})\), obtained by counting symplectic bases. For odd side the largest even leading principal block suffices. Conditional on any given alternating part, \(D\) is a uniform translate of the symmetric matrices. For a nonzero vector \(w\), multiplication \(S\mapsto Sw\) on symmetric matrices is onto, by a change of basis. A union bound over projective lines gives conditional probability of singularity less than \(1/(q-1)\). Hence the largest skew rank and invertibility hold jointly with constant probability.

For odd \(n\), on this event \(\ker L=ka_1\), and \(a_1^{\mathsf T}v=z\ne0\) gives invertibility of \(J\). For even \(n\), the kernel of \(L\) is two-dimensional and contains \(a_1\). The unexposed entries with all three indices different from one are independent uniform. The lower-right block of \(M_3^{-1}\) is the inverse Schur complement of its nonzero first corner. The tail of \(u_3\) is therefore uniform with first coordinate fixed at \(n\), as each tail coordinate uses a nonzero linear functional of independent entries. The vector \(u\) is uniform on \(a_1^{\mathsf T}u=n\). Because \(a_1^{\mathsf T}v=z\ne0\), the two columns of \(F\) pair nonsingularly with \(\ker L\) with probability \(1-1/q\). This implies invertibility of \(J\): pairing the top block of a kernel vector against \(\ker L\) forces its auxiliary coordinates to vanish, and pairing with \(F\) then forces its original coordinates to vanish.

All positive lower bounds depend only on \(q\). Side length one is decided directly. The algorithm uses supplied marks. A way to obtain usable unmarked target lists from ordinary decision queries would be needed for the unrestricted average-case algorithm.
