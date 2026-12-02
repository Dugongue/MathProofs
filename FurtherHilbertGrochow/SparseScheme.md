# The full scheme of sparse nilpotent-power observations

An anchored rectangle of a square-zero high power suffices to carry the completion scheme. The unobserved parts of the power and of its nilpotent root have a uniform explicit fiber. In particular the scheme may be recovered from the actual sparse observation list.

## Scheme product

**Theorem.** Let \(K\) be a field, \(N\ge 2r\) with \(r\ge1\), and \(k=N-r\). Take disjoint ordered row and column index sets \(R,C\) of sizes \(m,n\) in an \(N\)-dimensional space, with anchors \(I\subseteq R\) and \(J\subseteq C\) of size \(r\). Let \(\mathcal C\) be the rank-at-most-\(r\) completion scheme of a partial rectangle \(R\times C\) with the completed \(I\times J\) block pinned to \(I_r\). Define \(\mathcal Z\) as the scheme of pairs \((S,h)\), with \(S\) regular nilpotent and \(h\in\mathbb G_m\), whose observed entries in \(S^k\) are \(h\) times the corresponding pins. Then, over \(\mathcal C\),
\[
\mathcal Z\ \cong\ \mathcal C\times \mathbb G_m\times
\mathbb A^{\,a}\times\mathcal F,\qquad a=r(2N-m-n-r).
\]
The fiber \(\mathcal F\) is smooth, geometrically integral and \(K\)-rational of dimension \((N-r)^2+r^2-N\), with a \(K\)-point. The product respects \(h\), so fixing the scale to \(1\) removes the \(\mathbb G_m\) factor. The same conclusion applies to the previous calibrated observation construction by taking the combined row and column sets across internal coordinates and using their combined identity anchor.

Here regular nilpotent means the open regular locus of the scheme defined by the characteristic polynomial \(x^N\). Over a field this is the regular Jordan orbit. Scheme-theoretically the open sets where a standard basis vector is cyclic admit Krylov bases and cover this locus. On each, Cayley–Hamilton identifies \(S\) with the single shift \(J_N\), also over the coefficient ring. Its power \(Q=S^k\) has rank \(r\) and satisfies \(Q^2=0\), as \(2k\ge N\).

On the anchor chart \(Q_{I,J}=hI_r\), \(Q\) has unique factorization
\[
Q=AB,\qquad A=Q_{*,J}/h,\qquad B=Q_{I,*}.
\]
The equality holds over rings because the scalar entries of the Schur complement are the anchor \((r+1)\)-minors divided by \(h^r\). We have \(A_I=I_r,\ B_J=hI_r\), and \(Q^2=0\) is equivalent to \(BA=0\), since \((Q^2)_{I,J}=hBA\). Let \(M=Q_{R,C}/h\). Then \(M\in\mathcal C\), \(A_R=M_{R,J}\), and \(B_C=hM_{I,C}\). Conversely, choose any \(M\in\mathcal C\) and \(h\ne0\), prescribe those \(A_R\) and \(B_C\), and choose freely all entries of \(A\) outside \(R\) and all entries of \(B\) outside \(C\cup I\). The equation \(BA=0\) fixes the remaining columns uniquely by
\[
B_I=-\sum_{\nu\notin I}B_{*,\nu}A_{\nu,*},
\]
because \(A_I=I_r\) and \(I\cap C=\varnothing\). The reconstructed rectangle is \(hM\) by the anchored rank-\(r\) factorization. This gives \(\mathcal C\times\mathbb G_m\times\mathbb A^a\) for the space of all admissible powers \(Q\).

There is a global conjugating matrix on this chart. Let \(Q_0e_j=e_i\) for the matched anchors \(j\in J,\ i\in I\), with \(Q_0\) zero elsewhere. Use a matrix \(P\) with columns \(A\) on \(I\), original basis columns \(e_j\) on \(J\), and, on \(\nu\notin I\cup J\), the columns
\[
e_\nu-\sum_{j\in J}\frac{B_{j,\nu}}{h}e_j,
\]
where the row index of \(B\) is matched to \(J\). In the block order \(I,(I\cup J)^c,J\), this is lower triangular in block form with identity diagonal blocks. The columns on \(I\) lie in \(\ker Q\) by \(BA=0\), and the last displayed columns lie there since \(B_J=hI_r\). The columns on \(J\) map to \(h\) times the corresponding columns on \(I\). Thus \(P^{-1}QP=hQ_0\), with \(P^{-1}\) regular on \(h\ne0\). A diagonal matrix equal to \(h\) on \(I\) and \(1\) elsewhere conjugates \(Q_0\) to \(hQ_0\). Composing with \(P\) trivializes all root fibers by regular conjugation. This establishes the asserted product, with \(\mathcal F=\{S\text{ regular nilpotent}:S^k=Q_0\}\).

## Fiber geometry

Order a chain so its first \(r\) vectors are \(J\) and its last \(r\) vectors are \(I\), in the matching orders. Let \(S_0\) be its unit shift; then \(S_0^k=Q_0\). Set \(H=Z_{GL_N}(Q_0)\) and \(G=Z_{GL_N}(S_0)\). Both are nonempty determinant-open subsets of their linear commutant spaces. Thus they are smooth and geometrically integral. The conjugation map \(H\to\mathcal F\) is locally a product with \(G\). Indeed, on an open where a chosen standard basis vector \(e_v\) is cyclic for \(S\), use the matrix taking \(S_0^t e_{j_1}\) to \(S^t e_v\) for \(0\le t<N\), with \(j_1\) the first chain vector. It intertwines both the shifts and their equal powers, so lies in \(H\) and is a regular section. The opens cover \(\mathcal F\). Smooth descent along this smooth surjective map proves smoothness of \(\mathcal F\), whose geometric irreducibility follows from that of \(H\).

The open in \(\mathcal F\) where \(e_{j_1}\) is cyclic is nonempty. It is isomorphic to the determinant-open subset of the affine-linear space of commutant matrices \(T\) satisfying \(Te_{j_1}=e_{j_1}\). The isomorphism assigns the unique conjugator built from the two Krylov bases. This proves rationality of \(\mathcal F\).

Write \(s=N-2r\). In block order \(I,(I\cup J)^c,J\), the commutant of \(Q_0\) consists of matrices
\[
\begin{pmatrix}U&V&W\\0&Y&Z\\0&0&U\end{pmatrix}
\]
with block sizes \(r,s,r\), and invertibility requires exactly that \(U,Y\) be invertible. It has dimension \(2r^2+2rs+s^2=(N-r)^2+r^2\). Matrices commuting with the cyclic \(S_0\) are exactly the polynomials in \(S_0\) of degree less than \(N\), since the image of its first chain vector determines the whole matrix. This commutant has dimension \(N\). The local product therefore gives the claimed fiber dimension.

Composing with a rank-two completion realization of an affine finite-type scheme over \(\mathbb Q\) gives a smooth surjective map from a sparse power-observation scheme with scale \(1\) to that source scheme, with nonempty rational fibers over all rational points. The affine and rational factors above preserve stable birational classes for integral sources. [Rank-two geometric universality](https://github.com/Dugongue/MathProofs/blob/main/RankTwoGeometricUniversality/PROOF.md)

## Exact finite-field counts

Over a fixed finite field \(\mathbb F_q\) every \(S\in\mathcal F(\mathbb F_q)\) admits a cyclic vector over \(\mathbb F_q\), so the conjugation fiber has cardinality \(|G(\mathbb F_q)|\) and all points are reached. Counting the triangular commutant and the invertible polynomials gives
\[
|\mathcal F(\mathbb F_q)|
=\frac{|\mathrm{GL}_r(\mathbb F_q)|\,|\mathrm{GL}_s(\mathbb F_q)|\,q^{r^2+2rs}}
{(q-1)q^{N-1}}.
\]
Use \(|\mathrm{GL}_0(\mathbb F_q)|=1\). With fixed scale \(1\), the exact number of nilpotent root matrices satisfying the sparse observations is
\[
|\mathcal C(\mathbb F_q)|\,q^a\,|\mathcal F(\mathbb F_q)|.
\]
With varying nonzero scale multiply by \(q-1\). Nilpotent roots with the observed invertible anchor are automatically regular, since \(\operatorname{rank}S^{N-r}=r\) is possible only for one length-\(N\) Jordan block.

For \(r=2\) and fixed scale \(1\) this implies \(\#\mathrm P\)-completeness under one-call metric reductions for the exact number of nilpotent matrices with binary sparse pins on \(S^{N-2}\), over every fixed finite field. Take \(N=m+n\) for the reduction. The factor is positive and explicitly computable in polynomial bit time, so one count suffices to recover the rank-two completion count by exact division. Membership in \(\#\mathrm P\) follows by guessing exactly one encoding per matrix and testing nilpotence and the pins in polynomial time. [Portfolio binary rank-two counting theorem](https://github.com/Dugongue/MathProofs/blob/main/ECCC2026Crossovers/proof_complexity.md#2-parsimonious-counting-of-binary-anchored-rank-two-matrix-completions)

## Verification status

These are written proofs. The product includes unobserved entries of the high power and its root. The counting complexity uses the cited rank-two counting theorem.
