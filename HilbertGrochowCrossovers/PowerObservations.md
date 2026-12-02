# Universality of observing one high power near a fixed nilpotent

The rank-two completion theorem in the Grochow portfolio (rank 7) remains universal when its input matrix is replaced by normalized binary observations of a single high power of a nilpotent operator arbitrarily close to a fixed amplified Jordan block. The finite cyclic wrap \(S^d=\varepsilon y\) is the mechanism used for the cyclic block in Anthropic's invariant-subspace paper. The proof uses finite-dimensional linear algebra.

## Theorem 1. Arbitrarily small perturbations with one observed power

Fix an integer \(d\ge2\). Given an \(m\times n\) partial \(0/1\) matrix containing a fully specified \(2\times2\) identity submatrix, set \(D=m+n\), \(N=dD\) and \(k=d(D-2)\). Use the standard nilpotent shift \(J_d e_i=e_{i+1}\) for \(i<d-1\), with \(J_d e_{d-1}=0\), and fix \(X=I_D\otimes J_d\). There is a set of binary observations \(b_{uv}\) on the entries of \(S^k\), computable in polynomial time, with the following property.

Over \(\mathbb R,\mathbb C\), or \(\mathbb Q\), the source has a rank-at-most-two completion if and only if for every rational radius \(\delta>0\) there is a matrix \(S\) over the same field with \(S^N=0\), \(\|S-X\|_{\mathrm F}<\delta\), and a single existential scale \(h>0\) in its real subfield such that
\[
(S^k)_{uv}=h b_{uv}\quad\text{for each observation}.
\]
It is equivalent to require feasibility at any one positive radius. The normalization can be read from the designated first anchor of \(S^k\). The same equivalence with \(h\ne0\), omitting closeness, holds over every field. The pins force every accepting \(S\) to be regular nilpotent.

### Proof

Permute input rows and columns so the two anchor indices come first on each side. Write the slot space as \(F^m\oplus F^n\), with row-side and column-side slots. Order the \(D\) slots for a shift \(J_D\) so the first two are the column-side anchors \(c_1,c_2\) and the last two are the row-side anchors \(r_1,r_2\), in those orders. The other slots can have any fixed order. Then \(J_D^{D-2}\) maps \(c_1,c_2\) respectively to \(r_1,r_2\) and vanishes on the other slots.

On internal coordinate \(0\), place all source observations into the rectangle from column-side slots to row-side slots. For each internal coordinate \(i=1,\ldots,d-1\), observe the submatrix from \((c_1,i),(c_2,i)\) to \((r_1,i),(r_2,i)\), pinning a \(2\times2\) identity. Observe zero at every cross-coordinate position between the rows and columns just selected, including the full row-side and column-side lists for coordinate \(0\). These pins use only zero or the common number \(h\).

For the backward implication let \(M'\) be the unnormalized completed rectangle on coordinate \(0\). The selected submatrix is \(M'\oplus hI_{2(d-1)}\). For any nilpotent \(S\) on an \(N\)-dimensional space, \(\operatorname{rank} S^k\le N-k=2d\), by summing \(\max(0,\ell-k)\) over its Jordan block lengths \(\ell\). Thus \(\operatorname{rank}M'\le2\), and \(M'/h\) is the required completion. The \(d\) anchor blocks force \(\operatorname{rank}S^k=2d=N-k\). Since \(k\ge1\), equality in the Jordan-block bound requires a single block of length \(N\). Two blocks of length greater than \(k\) lose at least \(2k\) dimensions, and one such block loses more than \(k\) dimensions if there is any other block. The zero-active-block case gives rank zero.

For the forward implication let \(M\) be a source completion. Its anchor implies that it has the unique form
\[
M=\begin{pmatrix}I_2&V\\U&UV\end{pmatrix}.
\]
Use row-side and column-side shears
\[
P_R=\begin{pmatrix}I_2&0\\U&I_{m-2}\end{pmatrix},
\qquad P_C=\begin{pmatrix}I_2&-V\\0&I_{n-2}\end{pmatrix},
\qquad P=P_R\oplus P_C.
\]
Multiplication gives \(PJ_D^{D-2}P^{-1}=Q(M)\), where \(Q(M)\) is zero outside its row-side by column-side rectangle \(M\). Both \(P\) and \(P^{-1}\) are polynomial in the completion entries. For a nonzero scalar \(\varepsilon\), take the model
\[
S_\varepsilon=X+\varepsilon J_D\otimes E_{0,d-1},
\qquad E_{0,d-1} e_{d-1}=e_0,
\]
with \(E_{0,d-1}\) zero on the other coordinates. This walks along the \(d\) internal coordinates in a slot and crosses from its last coordinate to the next slot's first coordinate with weight \(\varepsilon\). Hence \(S_\varepsilon^d=\varepsilon J_D\otimes I_d\) and \(S_\varepsilon^N=0\). Conjugate by \(P\otimes I_d\), which commutes with \(X\). The resulting \(S\) satisfies
\[
\begin{aligned}
S-X&=\varepsilon(PJ_DP^{-1})\otimes E_{0,d-1},\\
S^k&=\varepsilon^{D-2} Q(M)\otimes I_d .
\end{aligned}
\]
For any completion choose \(\varepsilon>0\) rational small enough to have \(\|S-X\|_{\mathrm F}<\delta\). Then \(h=\varepsilon^{D-2}>0\) and all the observations hold. Over other fields take \(\varepsilon=1\). The value of \(h\) may depend on the completion. The observation pattern and the radius are fixed before choosing a completion.

The maximum number of observations is \(N^2\), and the matrix-power constraints have polynomial-size arithmetic circuits. In the real existential theory model take a fixed rational radius, quantify \(S,h\), and impose \(\sum_{uv}(S-X)_{uv}^2<\delta^2\) and \(h>0\). The cited rank-two theorem therefore gives \(\exists\mathbb R\)-completeness even at \(d=2\) and any fixed positive rational radius. Over \(\mathbb Q\) the same reduction gives polynomial equivalence with the ring existential theory of \(\mathbb Q\). Membership uses that a positive rational is a nonzero sum of four rational squares: for \(a/b>0\) with positive integers \(a,b\), write \(ab\) as four integer squares and divide their roots by \(b\). For the complex ring existential theory and for each fixed finite field, the same equivalence uses the version with \(h\ne0\) and no radius.

There is also a sparse-perturbation version. Restrict the unknown entries of \(S-X\) to the entries going from any slot's last internal coordinate to a slot's first internal coordinate. Then \(S=X+B\otimes E_{0,d-1}\) for a slot matrix \(B\), and \(S^d=B\otimes I_d\). Only the original rectangle on coordinate \(0\) needs observations. Nilpotency of \(S\) forces nilpotency of \(B\), and \(\operatorname{rank}B^{D-2}\le2\). The construction supplies the required sparse witness.

## Theorem 2. Exact scheme over the rank-two completion space

Let \(C\) be the completion scheme for the same anchored matrix over \(\mathbb Q\), with defining equations the \(3\times3\) minors and the fixed entries. Let \(\mathcal Y\) be the scheme of \(M\in C,\ h\in\mathbb G_m,\ S\) with \(S\) regular nilpotent and \(S^k=hQ(M)\otimes I_d\). Use the open regular locus of the nilpotent cone, where the characteristic polynomial is \(x^N\). There is an isomorphism
\[
\mathcal Y\cong C\times\mathbb G_m\times\mathcal F,
\qquad
\mathcal F=\{S\text{ regular nilpotent}: S^k=Q(M_0)\otimes I_d\},
\]
where \(M_0\) is the matrix whose only nonzero entries are the two identity anchors. The fixed variety \(\mathcal F\) is smooth and geometrically integral and has a rational point. Consequently \(\mathcal Y\to C\) is smooth and surjective with a rational section. A rank-two scheme \(D(p)\subseteq Z\times\mathbb A^s\) in the portfolio therefore gives a nilpotent-power realization smooth and surjective over \(Z\), preserving rational-point existence and preserving singularities up to smooth base change. This statement uses more observations than Theorem 1, namely all the power entries structured as \(hQ(M)\otimes I_d\).

### Proof

The anchored minor equations over any commutative ring imply \(M=\begin{pmatrix}I&V\\U&UV\end{pmatrix}\), since each entry of the Schur complement is a minor using both anchor rows and columns. Conversely the factorization \(\binom{I}{U}(I\ V)\) forces all those minors. The shears \(P(M)\) operate polynomially over \(C\). A diagonal slot matrix \(D_h\) equal to \(h\) on \(r_1,r_2\) and \(1\) elsewhere conjugates \(Q(M_0)\) to \(hQ(M_0)\). Conjugation by \((P(M)D_h)\otimes I_d\) and its inverse give the isomorphism.

Fix the regular weighted chain \(S_1\) with no shears, so \(S_1^k=Q(M_0)\otimes I_d\). Let \(H\) be the centralizer of \(S_1^k\) in \(GL_N\) and \(G\) the centralizer of \(S_1\). Both are open subschemes of their linear commutant spaces, hence smooth and geometrically integral. Every \(\mathcal F\)-point is locally conjugate to \(S_1\). Over the open set where the Krylov determinant for a chosen basis vector is a unit, the corresponding Krylov basis gives a conjugating matrix. These opens cover because every regular nilpotent over a field has a nonzero column in \(S^{N-1}\). The relation \(S^k=S_1^k\) puts every such conjugating matrix in \(H\). Thus \(H\to\mathcal F,\ C'\mapsto C'S_1(C')^{-1}\), is surjective and locally a product with \(G\), by the explicit sections. Smoothness descends along this smooth surjective morphism from \(H\). The image of \(H\) over an algebraic closure is irreducible, so \(\mathcal F\) is geometrically integral. The point \(S_1\) supplies the section.

## Theorem 3. Gram observations on an actual nilpotent power

Fix \(d\ge2\). Given a real partial symmetric binary matrix \(G\) from the rank-two PSD completion portfolio, with the observed off-diagonal anchor cross-block \(I_2\), set \(D\) equal to its number of vertices plus two, \(N=dD\), \(k=d(D-2)\), and \(X=I_D\otimes J_d\). The following problem is \(\exists\mathbb R\)-complete for any fixed positive rational \(\delta\): find \(S^N=0\) with \(\|S-X\|_{\mathrm F}<\delta\), and require specified entries of \((S^k)^{\mathsf T}S^k\) to equal zero or one after dividing by a single positive scalar. Hardness holds when \(S-X\) is supported only on last-internal-coordinate to first-internal-coordinate entries, the observations are bipartite, and all Gram diagonal entries are unspecified. In this promised class, only the original observations are needed. Without the support promise, fresh calibration slots with observed diagonals give the same hardness.

For the sparse version write \(S=X+B\otimes E_{0,d-1}\). Then \(S^d=B\otimes I_d\), and the Gram of \(S^k\) is the Gram of \(B^{D-2}\) amplified by \(I_d\). Since \(B^D=0\), the rank of \(B^{D-2}\) is at most two. The coordinate-\(0\) Gram rectangle on the original vertices therefore gives a PSD rank-at-most-two completion after normalization. The anchor cross-block forces rank two.

Conversely, choose a Gram factorization \(G=W^{\mathsf T}W\) with \(W\) having two rows. Let \(Q\) have its only nonzero block \(W\) from the original vertex slots to the two new target slots. Then \(Q^2=0\) and \(\operatorname{rank}Q=2\). For \(D\ge4\) the same holds for \(J_D^{D-2}\). Every square-zero map of rank two has two length-two Jordan blocks and \(D-4\) length-one blocks, so choose a real similarity \(P\) taking \(J_D^{D-2}\) to \(Q\). Put \(B=\varepsilon PJ_DP^{-1}\) with \(\varepsilon>0\) sufficiently small. The cyclic wrap stays in the required ball and has Gram
\[
(S^k)^{\mathsf T} S^k
=\varepsilon^{2(D-2)}(Q^{\mathsf T}Q)\otimes I_d.
\]
On the original slots this is \(G\otimes I_d\) after normalization. Algebraic constraints for the radius, nilpotence, Gram and observations are polynomial-size, giving membership in \(\exists\mathbb R\). The input problem supplies hardness. It also supplies the bipartite and free-diagonal restrictions because the reduction adds no Gram observations.

For unrestricted \(S\), add two more source-side calibration slots before computing \(D\). On each internal coordinate other than \(0\), observe the Gram submatrix on those two slots as \(hI_2\), where \(h\) is the common scale. Pin zero between every pair of different internal coordinates in the union of these slots and the coordinate-\(0\) original vertices. The selected principal Gram submatrix is then the direct sum of the unnormalized input Gram matrix and \(hI_{2(d-1)}\). The rank of \(S^k\) is at most \(2d\), so the unnormalized Gram matrix has rank at most two. The forward construction works after adding the standard basis columns to \(W\) for the two calibration slots. This variant uses diagonal calibration pins. [Portfolio rank-two PSD completion](https://github.com/Dugongue/MathProofs/blob/main/RankTwoAndRingUniversality/PSDCompletion.md)
## Sharp rank threshold in the same operator family

The anchored observation construction works with every rank cap \(r\ge1\). Start with an \(I_r\) anchor, set \(k=d(D-r)\), put the \(r\) column anchors at the start of the slot chain and the \(r\) row anchors at its end, and add \(I_r\) anchors on the other \(d-1\) internal coordinates. For size \(D\ge2r\), the power \(J_D^{D-r}\) maps the first \(r\) slots to the last \(r\) one-to-one. The Schur complement formula and shears use \(I_r\) in place of \(I_2\). The backward rank bound \(dr\) loses \(r(d-1)\) to calibration, leaving precisely rank \(r\) for the completed rectangle. The forward scale is \(h=\varepsilon^{D-r}\). Thus this family has a sharp complexity threshold as the observed power changes. At \(k=N-d\), the rank-one problem is polynomial-time decidable: accept exactly when no prescribed zero intersects a row and a column both containing a prescribed one. The completion then uses row and column factors equal to one on the corresponding active rows and columns and zero elsewhere. At \(k=N-dr\) for every fixed \(r\ge2\), the problem is \(\exists\mathbb R\)-complete. To obtain a rank-\(r\) source from rank two, append a disjoint \(I_{r-2}\) with all cross entries specified zero.
## Sources and verification

The finite cyclic wrap and amplified background are from Lemma 3.2 of [Anthropic's paper](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf). The reduction uses the [rank-two binary completion theorem](https://github.com/Dugongue/MathProofs/blob/main/RankTwoAndRingUniversality/RankTwoCompletion.md) and its [scheme realization refinement](https://github.com/Dugongue/MathProofs/blob/main/RankTwoGeometricUniversality/PROOF.md). Matrix-root classification by Jordan type is classical. [Bausch and Cubitt, Section 2.2](https://doi.org/10.1016/j.laa.2016.03.041)

Closely related work prescribes the Jordan type of a nilpotent completion under triangular perturbations. [Jordán, Torregrosa and Urbano](https://emis.de/ft/34219) · [Krupnik and Leibman](https://people.math.osu.edu/leibman.1/papers/Jordan.pdf)

The scope investigated here is normalized partial binary observation of one power, arbitrarily close to a fixed nilpotent amplification, and the product description over an anchored completion scheme. These are written proofs. The complexity conclusions inherit the informal proof status of the rank-two portfolio results. Lean independently checked the two-coordinate wrap identity, its even powers and the corresponding nilpotence implication. The exact arithmetic companion replayed 81 rational finite matrix cases.



