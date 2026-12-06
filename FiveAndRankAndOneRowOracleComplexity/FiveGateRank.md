# Ordinary rank eight and five independent AND gates

Put \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). An exact quadratic presentation of \(A^m\) is a Boolean quadratic solution set with linear image \(A^m\), allowing any number of auxiliary coordinates or equations. Ordinary generic rank is the rank of the alternating polar pencil over the rational function field in its coefficients.

The following bounds hold.

- With a common binary isotropic subspace of codimension at most \(m\), an exact presentation of \(A^m\) has ordinary rank \(2m\), for every \(m\). An affine-box argument also gives a quantitative image deficit below that rank.
- A quadratic image contained in \(A^m\) under a combined polar pencil of ordinary rank at most eight has at most \(45\cdot 2^m\) points. This proves ordinary rank at least ten for six or more independent AND gates.
- For five independent AND gates, ordinary rank eight is impossible at effective dimension at most eleven or at least fourteen. It is also impossible with at most two effective compatibility equations, or when a nonzero fixed binary covector lies in the generic row space. Thus a rank-eight presentation would require effective dimension twelve or thirteen and at least three compatibility equations. The classical cross-space classification gives more structure at dimension thirteen.

The effective dimension is the codimension of the equation pencil's common radical. The effective compatibility equations are the constraints remaining after eliminating the linear equation contributions from that radical.

The universal rank-six image bound already excludes ordinary rank below eight for five gates. The five-gate argument combines the dimension bound in Part II with the density and compatibility results in Part III, using the earlier four-gate rank bound reproduced in the appendix. Parts IV through VI give additional image and pivot bounds. The unrestricted five-gate case remains open.

The five-block local rank-six contraction bound is 320 labels. In particular, it rules out a five-gate rank-eight presentation at effective dimension twelve if there is a positively biased rank-two compatibility equation whose polar radical has zero common radical for the restricted pencil.

## Part I. Exact ordinary rank from an isotropic subspace of codimension \(m\)

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). A quadratic presentation of \(A^m\) consists of a Boolean quadratic system with a linear map from its solution set onto precisely \(A^m\). All vector spaces and all auxiliary dimensions are finite.

**Theorem.** If the defining polars of such a presentation have a simultaneous isotropic subspace of codimension at most \(m\), their ordinary generic rank is exactly \(2m\). The result holds for every \(m\) and does not assume a bound on the number of equations or auxiliary variables.

Write the original direction space as \(V=U\oplus J\), with \(J\) commonly isotropic and \(k=\dim U\le m\). The equations are affine on each of the \(2^k\) cosets of \(J\). The feasible part of a coset is affine or empty, so its visible image is affine or empty. An affine subset of \(A^m\) has at most \(2^m\) points. Indeed its image in each block is affine, and the four elements of \(A\) are affinely independent, so each block image has at most two elements. Surjectivity forces \(k=m\). It also forces every selector coset to be inhabited, with visible image a full Cartesian product of \(m\) two-element subsets of \(A\), and makes those images pairwise disjoint.

Fix one distinguished label \(a_i\in A\) in each block \(1\le i\le m\). For a set of \(t\) specified blocks, the number of image boxes whose edges contain all \(t\) distinguished labels is \(2^{m-t}\). To see this, count the \(4^{m-t}\) visible labels with those \(t\) coordinates specified. Each such box contains exactly \(2^{m-t}\) of them, and boxes partition the visible graph. Inclusion-exclusion shows that exactly one box omits the distinguished label in every block, because
\[
  \sum_{t=0}^m(-1)^t\binom mt\,2^{m-t}=(2-1)^m=1 .
\]

For each block choose the affine function on its three coordinates that agrees with the indicator of \(a_i\) on \(A\). Compose the sum of these functions with the original linear visible map, taking the sum in \(\mathbb F_2\), to get an affine function \(f\) on \(V\). On the feasible part of a coset \(x+J\), the derivative of \(f\) along the feasible directions is zero exactly when that box omits every distinguished label. If a box includes a distinguished label, changing that block between its two edge points and holding the other blocks fixed toggles the sum. Both points lift to the same feasible affine slice, so the derivative is nonzero. The converse is immediate when no distinguished label occurs.

Let the defining quadratics be \(q_1,\dots,q_s\). On a selector coset the feasible direction space is the common kernel of their linear derivatives on \(J\). The derivative of \(f\) annihilates that kernel exactly when it is in the span of these derivatives. On the unique selector \(x_0\) omitting all labels, choose a binary combination \(q\) of the defining equations whose derivative on \(J\) equals that of \(f\). The derivative of \(f+q\) on \(J\) is zero at \(x_0\). It cannot be zero at any other selector because then the same affine function \(f\) would be constant on another feasible slice.

The derivative of \(f+q\) at selector \(x\), as a row on \(J\), is an affine function of \(x\). Its linear part is the cross block \(x\mapsto B_q(x,\cdot)|_J\). Uniqueness of the zero forces this linear map to be injective on the \(m\)-dimensional \(U\). Because \(J\) is isotropic for \(B_q\), this cross rank \(m\) gives rank at least \(2m\) for \(B_q\): take \(m\) independent columns from the cross block and pivot on their alternating paired block with \(U\). This binary specialization lower-bounds the ordinary generic rank. Common isotropy in codimension \(m\) also bounds the generic rank above by \(2m\), by the block matrix with zero \(J\)-by-\(J\) block. Thus the rank is exactly \(2m\).

In particular, every ordinary rank-deficient presentation of \(A^m\) must have simultaneous isotropic codimension at least \(m+1\). The result gives a sufficient condition for exact ordinary rank even when the presentation has many more effective coordinates than the ordinary graph equations.

## A consequence without an isotropic hypothesis

Every alternating pencil of ordinary generic rank \(R\) has a commonly isotropic binary subspace of codimension at most \(R\). Here is a short proof of the fact used for this consequence. Choose a nonzero binary form \(M\) in the pencil and restrict to its radical. In \(M+tB\) with independent generic \(B\), the nonsingular block of \(M\) is a principal pivot, and the first-order term of the Schur complement is \(t B\) restricted to that radical. Thus the generic rank drops by at least the rank of \(M\), which also equals the codimension lost. Repeat until the restricted pencil is zero. The total lost codimension is at most \(R\).

For \(m\ge1\), a quadratic presentation of \(A^m\) therefore has ordinary rank strictly greater than \(m\). Otherwise its isotropic codimension is at most \(m\), and the preceding theorem would give rank \(2m>m\). By evenness, the bound is \(R\ge 2\lfloor m/2\rfloor+2\).

## A quantitative image deficit

The same argument bounds a proper quadratic image. Let \(S\) be the common zero set of binary quadratics and \(\Phi(S)\subseteq A^m\) for a quadratic map \(\Phi\), where \(m\ge1\). Suppose the combined polar pencil has a common isotropic subspace \(J\) of codimension at most \(m\), and its ordinary rank is at most \(2m-2\). Then
\[
 |\Phi(S)|\le 4^m-2^{m-1}.
\]
If there are exactly \(2^m\) selector cosets and every coset image has \(2^m\) points, the bound improves to \(4^m-2^m\).

For smaller isotropic codimension, the sum of the per-coset capacities is at most \(2^{2m-1}\). At codimension \(m\), each coset image has size a power of two or is empty, since the map and the equations are affine there. If one image has fewer than \(2^m\) points, its capacity deficit is at least \(2^{m-1}\) and the first bound follows.

Now suppose every coset image is a full edge box \(B_x\). Denote by \(B_x^\complement\) the product of the complementary pair in each block, so this notation refers to complementing each factor. Any visible tuple \(a\in A^m\) that belongs to exactly one of the boxes \(B_x^\complement\) would give exactly one feasible selector on whose image the sum of the \(m\) point indicators of \(a\) is constant. On its affine coset, choose a combination \(q\) canceling the derivative on \(J\), as in the exact argument. This time the pulled-back sum of point indicators can be quadratic, but its polar is in the combined pencil. The derivative of that sum plus \(q\) has a nontrivial kernel in its linear dependence on the selector, since the cross rank is at most \(m-1\). Thus it has a second zero selector, which contradicts uniqueness. No point is in exactly one complementary box.

For each \(a\in A^m\), let \(k'_a\) count its complementary boxes. Their total multiplicity is \(4^m\), since there are \(2^m\) boxes of size \(2^m\). The only possible multiplicities are zero or at least two, so \(\sum_a\binom{k'_a}{2}\ge 4^m/2\). Complementing two pairs in a four-point block preserves the size of their intersection. Hence complementing all factors preserves pairwise intersection sizes of boxes. If \(k_a\) counts the original boxes, then
\[
  \sum_a\binom{k_a}{2}=\sum_a\binom{k'_a}{2}\ge 4^m/2.
\]
For \(k_a>0\), \(\binom{k_a}{2}\le 2^{m-1}(k_a-1)\), since \(k_a\le 2^m\). The original total multiplicity is \(4^m\), so \(\sum_{a:k_a>0}(k_a-1)=4^m-|\Phi(S)|\). Together the inequalities give the claimed deficit of at least \(2^m\).

## Part II. A rank-eight effective dimension reduction

**Theorem.** Suppose a binary alternating pencil of ordinary rank eight has zero common radical and its generic row space contains no nonzero fixed binary covector. Its dimension is at most fifteen. At effective dimension at least fourteen the pencil has a binary commonly isotropic subspace of codimension five. Thus, for a quadratic image equal to \(A^5\), the second range is excluded by the affine-box theorem.

Suppose the effective dimension is thirteen. Over the algebraic closure choose any rank-eight pivot \(Q\) in the extended pencil, and form the cross pencil out of its radical. The rank-three cross case is excluded for an \(A^5\) image. In the rank-four cross case, the rank-drop hyperplane in the pivot radical has either a primitive transpose-alternating cross pencil, which is again excluded for an \(A^5\) image, or an alternating-kind cross pencil onto a symplectic six-dimensional space.

### Setting up the cross pencil

Pass to an algebraic closure \(k\) of \(\mathbb F_2\). There is a rank-eight specialization \(Q\) because a nonzero generic principal minor remains a nonzero polynomial over the infinite field \(k\). Write the extended direction space as \(U\oplus H\), where \(H=\operatorname{rad}Q\) and \(\dim U=8\). For an independent generic pencil element \(B\), pivot on the nonsingular \(U\)-block of \(Q+tB\). The Schur complement vanishes since the ordinary rank is eight. Its coefficients of \(t\) and \(t^2\) give
\[
 B|_{H\times H}=0,\qquad X^{\mathsf T}Q_U^{-1}X=0,
\]
where \(X:H\to U^*\) is the cross block of \(B\). Thus \(H\) is commonly isotropic and the generic image of \(X\) is isotropic for the symplectic form \(Q_U^{-1}\) on \(U^*\). In particular \(\operatorname{rank}X\le4\).

The cross space has zero common kernel: a vector in its common kernel already pairs to zero with \(H\) and hence is in the common radical of the full pencil. Its generic image cannot contain a nonzero fixed vector over \(k\). Such a vector, extended as zero on \(H\), would belong to the generic row space of the full pencil, since it is in the span of the rows obtained by pairing with \(H\). Appending a fixed row to the generic full matrix, the vanishing of every nine-row minor is a system of homogeneous linear equations on the fixed row after comparing parameter coefficients. Those linear equations are defined over \(\mathbb F_2\). A nonzero solution over \(k\) would therefore give a nonzero binary covector in the generic row space, contrary to the hypothesis.

Use the following consequences of primitive matrix-space classification over \(k\). A rectangular space is reduced if it has zero common kernel and full collective image in its target. It is primitive if, in addition, neither restricting to a fixed domain hyperplane nor quotienting the target by a fixed line can lower its ordinary rank. Over an infinite field ordinary rank is the upper rank used in those classifications. Reduced primitive rank two is the alternating three-by-three space. Reduced primitive rank three is of alternating kind or its transpose, with four-dimensional source in the alternating-kind orientation and target of dimension between four and six. In the alternating-kind orientation the maps have form \(h\mapsto\phi(v\wedge h)\), where \(v\) ranges over the source and \(\phi\) is onto the reduced target. A reduced primitive rank-four space with target dimension greater than six is of alternating kind, with source dimension five. [De Séguins Pazzis, Theorems 5.5 and 5.8 and Corollary 5.14](https://arxiv.org/abs/1306.5722)

For any cross space with these properties of zero common kernel and no fixed vector in the generic image, rank at most one gives domain dimension at most one. In fact, a rank-one matrix space either has a fixed image line or all matrices share one row line: two independent image lines force the same row line by taking sums. Rank two gives domain dimension at most three. If a hyperplane drops rank, the restriction to it still has zero common kernel and no fixed generic image, so its dimension is at most one. Otherwise reduce the target to the collective image. A quotient by a fixed line cannot drop rank because this would place that line in the generic image. The reduced space is therefore primitive and has domain dimension three. Rank three similarly gives domain dimension at most six: a hyperplane drop gives dimension at most four, and the reduced primitive rank-three classification covers the other case.

If the cross rank is four, its generic image is Lagrangian. Any proper fixed collective image \(E\subset U^*\) would then yield a fixed nonzero vector in every generic cross image, since \(E^\perp\subseteq(\operatorname{im}X)^\perp=\operatorname{im}X\). Thus the target \(U^*\) is already reduced. In the primitive case, the rank-four result makes the space of alternating kind with source \(H\) of dimension five. Pull \(Q_U^{-1}\) back by \(\phi:\bigwedge^2H\to U^*\). Isotropy of every \(v\wedge H\) shows that
\[
 (v_1,v_2,v_3,v_4)\longmapsto
  Q_U^{-1}\bigl(\phi(v_1\wedge v_2),\phi(v_3\wedge v_4)\bigr)
\]
is alternating in its four arguments: it vanishes when any two arguments coincide, either by the wedge or by isotropy. On a five-dimensional space a nonzero four-form is a volume form on a four-dimensional quotient. For instance this follows by contracting a five-dimensional volume form with a nonzero vector and completing that vector to a basis. Its induced pairing on \(\bigwedge^2H\) has rank six, since it pairs complementary two-subsets on the four-dimensional quotient. But the pullback pairing through the surjection \(\phi\) onto a symplectic eight-space has rank eight. The primitive case is impossible. The nonprimitive case must drop cross rank on a fixed domain hyperplane, of dimension at most six by the rank-three argument. This gives \(\dim H\le7\), proving dimension at most fifteen.

### Finding a codimension-five common isotropic space

Suppose \(\dim H\ge6\). If the cross rank is at most three, it must be rank three and reduced primitive: a rank drop on a domain hyperplane would force \(\dim H\le4\). Its source has dimension at least six, so it is the transpose of an alternating-kind space with collective image \(E_0\) of dimension four. If the cross rank is four, take the rank-drop hyperplane \(H_0\subset H\) just established. The restriction to \(H_0\) has rank three, because its domain has dimension at least five. It is reduced primitive after restricting its target to the collective image, since a further hyperplane drop would force \(\dim H_0\le4\). Here too its domain dimension exceeds four, so it is the transpose of alternating kind and has a four-dimensional collective image \(E_0\). In both cases the generic rank-three image in \(E_0\) is the hyperplane annihilated by a parameter \(v\in E_0^*\), with the map from the original coefficients to \(v\) linear and onto.

The space \(E_0\) must be Lagrangian for \(Q_U^{-1}\). Indeed, it contains a generic isotropic hyperplane of dimension three. If its restricted form had rank two, the radical of dimension two would lie in every isotropic hyperplane. A rank-four form on \(E_0\) would not admit an isotropic hyperplane at all. The former would give fixed generic image vectors, which have been excluded, so the form vanishes entirely on \(E_0\). Put \(U_0=\operatorname{ann}(E_0)\subseteq U\), of dimension four. The inverse symplectic pairing identifies \(E_0\) with \(U_0\).

In the cross rank-four case choose \(h_0\) complementary to \(H_0\) in \(H\). The covector on \(E_0\) given by pairing \(X(h_0)\) against \(E_0\) under \(Q_U^{-1}\) vanishes on the generic hyperplane \(\ker v\), so is proportional to \(v\). Since both covectors are linear in the parameters and \(v\) ranges over all \(E_0^*\), the scalar of proportionality is constant. To see this, compare independent parameter values of \(v\) and their sum, then compare translates by a parameter in its kernel. The scalar is nonzero, since otherwise the cross image would be contained in the fixed \(E_0\), contrary to collective image equal to \(U^*\). Rescale \(h_0\) so the pairing on \(U_0\) is \(v\) in the corresponding coordinates.

The rank-four cross already contributes eight to the full generic rank, so the selector block of \(B\) restricted to the kernel of \(X^{\mathsf T}\) vanishes. This follows by pivoting on four independent cross pairings and observing that the selector vectors in the kernel have zero pairings with the pivot vectors in \(H\). In particular \(B|_{U_0\times U_0}\) vanishes on \(\ker v\) there. If a linearly parameterized alternating form \(D\) vanishes on the kernel of a surjective linear covector parameter \(v\), it is \(c\wedge v\) for a fixed \(c\). In coordinates the condition is \(v\wedge D=0\). Write \(v=\sum_i v_i e_i^*\). Products of a \(v_i\) with the complementary parameters force every complementary coefficient of \(D\) to vanish. The \(v_i^2\) coefficients show that the coefficient of \(v_i\) in \(D\) is \(e_i^*\wedge c_i\). The \(v_iv_j\) coefficients make \(c_i,c_j\) agree outside indices \(i,j\). Their common entry away from each index defines \(c\), proving the assertion. Therefore on \(U_0\oplus H\) the form is
\[
 (c+h_0^*)\wedge v .
\]
The kernel of \(c+h_0^*\) there is a commonly isotropic subspace \(J\) of codimension five in the full space.

In the cross rank-three case the generic selector kernel is \(U_0+\langle \ell(v)\rangle\) for any linear lift \(\ell(v)\) of \(v\in E_0^*\simeq U/U_0\). Pivoting on three cross pairings leaves an alternating form of rank at most two on that kernel. Add a free parameter multiple of \(Q\) to \(B\), which does not change the cross pairings. On the same kernel \(Q\) vanishes on \(U_0\times U_0\), and its pairing of \(\ell(v)\) with \(U_0\) is the covector \(v\) under the symplectic identification. The coefficient of the new parameter in each four-dimensional Pfaffian on three vectors of \(U_0\) and \(\ell(v)\) forces
\[
 v\wedge B|_{U_0\times U_0}=0.
\]
The coefficient argument just given yields \(B|_{U_0\times U_0}=c\wedge v\). Since all \(X(H)\) are in \(E_0\), all of \(H\) pairs trivially with \(U_0\). Then \(H+\ker c\) in \(H+U_0\) is commonly isotropic of codimension at most five. If necessary take a codimension-five subspace of it.

### Binary descent

The constructed \(J\) is binary even though the pivot argument used \(k\). This descent works for any commonly isotropic codimension-five \(J\) with \(\dim J\ge8\) in the current rank-eight pencil. Consider its cross map to the dual of the five-dimensional quotient \(V\). Its generic image has no nonzero fixed vector, and its common kernel is zero, by the same full-row-space argument used with \(H\). Its rank is at most four by isotropy, and the rank-three dimension bound excludes rank at most three. No domain hyperplane can lower this rank, since a hyperplane has dimension at least seven. The collective image must have dimension five or the rank-four generic image would be fixed. Consequently the cross space is primitive. Apply the rank-four primitive theorem to its transpose, whose target dimension is \(\dim J\ge8\). The resulting alternating-kind description on the five-dimensional quotient identifies \(J\) with a subspace of \(\bigwedge^2 V^*\), and the cross maps on \(J\) are contractions by all \(v\in V\). This identification is obtained by dualizing the surjection from \(\bigwedge^2 V\) to \(J^*\) in the alternating-kind description.

If \(J'\) is another commonly isotropic subspace of dimension \(\dim J\), let its projection to \(V\) have dimension \(d\). Each \(h\in J\cap J'\) annihilates that projection as an alternating form on \(V\): pair \(h\) with a lift from \(J'\) under all cross parameters. Hence \(\dim(J\cap J')\le\binom{5-d}{2}\). On the other hand it equals \(\dim J-d\), which is greater for every \(1\le d\le5\) when \(\dim J\ge8\). Thus \(d=0\) and \(J\) is unique. The binary pencil is preserved by the Frobenius automorphism of \(k\), so uniqueness preserves \(J\). Its unique reduced echelon basis matrix is fixed entrywise and has entries in \(\mathbb F_2\). The affine-box theorem now applies in the binary presentation.

### The dimension-thirteen cases

When \(\dim H=5\) and \(\operatorname{rank}X=3\), its reduced space is still primitive transpose-alternating by the rank-drop and source-dimension arguments. The rank-three construction and binary descent above apply without a change. If \(\operatorname{rank}X=4\), the rank-drop hyperplane \(H_0\) has dimension four and its cross rank is three. Its reduced space is primitive, so either of the two rank-three types may occur. In the transpose-alternating case the preceding rank-four construction and descent again apply.

In the alternating-kind orientation on \(H_0\), let \(E_0\) be its collective image and write \(X_0(v)(h)=\phi(v\wedge h)\). The pullback of \(Q_U^{-1}\) to \(\bigwedge^2 H_0\) is an alternating four-form by the preceding isotropy argument. A nonzero four-form here gives a pairing of rank six, so \(E_0\) is then six-dimensional and symplectic. Otherwise \(E_0\) is isotropic, and must be four-dimensional: dimension three would give a fixed generic image and greater than four is impossible. In that latter case, define \(\rho\in E_0^*\) by pairing the extra column \(X(h_0)\) against \(E_0\). Its generic value is nonzero, since otherwise the cross image would be contained in \(E_0\) and fixed. It annihilates \(X_0(v)(H_0)\) by isotropy. Moreover \(\rho\) depends only on \(v\): for a parameter variation preserving \(v\), its difference annihilates \(X_0(v)(H_0)\) for every \(v\), so vanishes on their collective span \(E_0\). The pullback \(\phi^*\rho(v)\) gives an alternating three-form on \(H_0\) by evaluation on \(h\wedge h'\); it vanishes if any of \(v,h,h'\) agree. A nonzero three-form on a four-dimensional space is a volume form on a three-dimensional quotient. Hence the linear map \(v\mapsto\rho(v)\) has image dimension at most three. Every generic hyperplane \(X_0(v)(H_0)=\ker \rho(v)\) in \(E_0\) therefore contains a fixed nonzero vector, a contradiction. Thus the alternating-kind orientation necessarily has symplectic six-dimensional collective image. ∎

## Application with the rank-six image bound

The rank-six image theorem, proved in Appendix A, bounds any quadratic image in \(A^m\) from a combined pencil of rank at most six by \(15\cdot2^m\). For a projection presentation of \(A^5\), first eliminate the common polar radical. If the directions are written \(u+h\) with \(h\) in the common radical, the equations become \(q(u)+Lh=0\). The visible image of \(\ker L\) stabilizes \(A^5\) under translations, hence is zero: in each block a nonzero difference identifies just one pair of points. A linear right inverse of \(L\) gives a quadratic visible map on the effective compatibility set, with every relevant polar in the effective pencil.

A fixed binary covector in the generic row space gives a binary hyperplane of restricted rank six. In the symplectic quotient of the generic form, the hyperplane is the perpendicular of a nonzero vector, so its restricted rank is six. Its two affine cosets have total image at most \(30\cdot2^5=960\) by the rank-six bound. This falls short of the required \(1024\) labels. Thus the rank-eight dimension theorem applies, and the affine-box theorem excludes effective dimensions fourteen and fifteen. Consequently the already established rank-six image bound and the results here reduce the five-gate rank-eight case to effective dimension at most thirteen, with the stated further structure in dimension thirteen.

## Part III. A rank increase from visible indicators and the two-compatibility theorem

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\subset\mathbb F_2^3\). A quadratic presentation of \(A^m\) consists of a finite system of Boolean quadratic equations on a finite-dimensional binary vector space and a linear projection whose image on its solution set is exactly \(A^m\). The ordinary rank of its pencil of alternating polar forms is the rank over the rational function field in the pencil coefficients.

**Theorem.** Suppose every quadratic presentation of \(A^{m-1}\) has ordinary rank at least \(2(m-1)\), where \(m\ge5\). A quadratic presentation of \(A^m\) has ordinary rank at least \(2m\) in any of these cases:

- Its effective feasible density is at least \(1/2\).
- Its effective compatibility space has dimension at most two.
- Its effective dimension is at most \(2m+1\).

In particular, the four-gate rank-eight theorem gives ordinary rank ten for five gates in each stated case. The argument applies with arbitrary auxiliary variables. It also gives a proof criterion for arbitrary \(m\): a positive or negative nonzero sign mean for a rank-two lift of a nonconstant affine visible function, up to adding an effective compatibility function, increases the \((m-1)\)-gate lower bound by two.

## Effective equations, fibers, and the rank increase

Write the original space as \(U\oplus D\), with \(D\) the common radical of the equation polars. The equation vector then has the form \(q(u)+L d\) for a fixed linear map \(L\). Let \(C\) be the span of the functions obtained by applying the annihilator of \(\operatorname{im}L\) to \(q\). Put \(n=\dim U\), \(c=\dim C\), and let \(S\subseteq U\) be the common zero set of \(C\), with density \(\delta=|S|/2^n\). The visible image of \(\ker L\) stabilizes \(A^m\) under translations. Each block's four points are affinely independent, so their pairwise differences distinguish the unordered pairs, and no nonzero translation can stabilize \(A\). Thus the visible image of \(\ker L\) is zero. Choosing a linear right inverse for \(L\) on its image, extended to the entire equation-value space, gives a quadratic map \(\Phi\) on \(U\) whose image on \(S\) is exactly \(A^m\). The polars of \(\Phi\) and \(C\) belong to the original effective pencil.

Write \(\beta(f)=\mathbb E_{u\in U}(-1)^{f(u)}\). A quadratic with polar rank \(2r\) has bias zero or \(\pm 2^{-r}\). Indeed, squaring the sign sum and changing the second summation variable to the difference of the two variables leaves only differences in the radical, by linear character cancellation. The normalized restriction to the radical is linear, so its sign mean is zero unless that restriction is trivial. A nonzero bias also implies that the function is constant on each coset of its radical. In particular a rank-two quadratic with nonzero bias has one of its two level sets equal to a single affine coset of its polar radical.

On an \(N\)-dimensional affine space, if the ordinary polar rank of the combined equations and output map is at most \(2s\), each fiber over a visible point in \(A^m\) has at least \(2^{N-c-m-s}\) points, where here \(c\) is the number of independent constraints on that space. To see this, an equality to one point in \(A\) on each block is one affine point-indicator equality, since \(A\) is affinely independent. Compose it with the quadratic visible map. Expanding the sign indicators for these \(c+m\) equations gives a positive fiber size divisible by \(2^{N-c-m-s}\) when the exponent is nonnegative. If it is negative the lower bound follows from nonemptiness. An unconstrained affine source of ordinary output rank at most \(2s\) therefore produces at most \(2^{m+s}\) labels in \(A^m\).

If the pencil contains a rank-two polar \(P\), the restriction to \(\operatorname{rad}(P)\) drops ordinary rank by at least two. For a generic pencil form \(M\), take \(P+tM\) and pivot its nonsingular two-dimensional constant block. The first-order Schur complement on \(\operatorname{rad}(P)\) is \(tM|_{\operatorname{rad}(P)}\). A nonzero minor of the restriction then yields a nonzero lowest-order term in the corresponding Schur complement minor. Ordinary rank does not increase under any of the restrictions used here.

Let \(\ell\) be an affine function on the visible space that is nonconstant on \(A^m\), and \(q\in C\). If \(f=\ell\circ\Phi+q\) has polar rank two and nonzero bias, one level of \(f\) is a single radical coset. On \(S\), \(f=\ell\circ\Phi\). Some block contributes a nonconstant affine function to \(\ell\). For either output bit of \(\ell\), each assignment of labels in the other blocks extends to a label tuple of that level by choosing that one block. Hence the corresponding radical coset, together with the original constraints, gives a quadratic presentation of \(A^{m-1}\). One can introduce an output variable for each remaining coordinate and impose its equality to the quadratic map on the coset. This makes the projection linear and adds only polars already in the restricted pencil. The lower bound for \(m-1\) blocks and the two-rank drop give ordinary rank at least \(2m\).

Thus in a hypothetical rank below \(2m\), each such \(f\) has \(|\beta(f)|\le1/4\): rank-two forms of nonzero bias have been excluded, rank-zero nonconstant functions have bias zero, and rank at least four has magnitude at most \(1/4\). Fix a visible block and let \(f_z\) be its four pulled-back affine point indicators. The conditional sign means of \(f_z\) on \(S\) average to \(1/2\), since one indicator equals one and three equal zero at each feasible point. Also
\[
 \mathbb E[(-1)^{f_z}\mid S]=\frac{1}{2^c\delta}\sum_{q\in C}\beta(f_z+q)
 \le \frac{1}{4\delta}.
\]
Consequently \(\delta\le1/2\). At equality every term in every one of these four sums is \(1/4\), for each visible block. Thus every lift \(f_z+q\) has rank four and positive bias. This excludes density greater than \(1/2\) and gives the equality condition used below.

## Two compatibility equations

For ordinary rank at most \(2m-2\), the fiber bound on \(U\) gives \(\delta\ge2^{1-c}\). Thus \(c\le1\) is impossible: \(c=0\) would require density at least two, and \(c=1\) would force a nonzero function in \(C\) to vanish on all of \(U\). If \(c=2\), it follows from the preceding density upper bound that \(\delta=1/2\), each visible fiber has size
\[
 E=2^{n-2m-1},
\]
and each of the three nonzero compatibility biases together sum to one. The displayed fiber unit is an integer since \(|S|\ge4^m\).

The polar map is injective on \(C\). In fact, a nonzero affine compatibility equation would permit restriction to its zero hyperplane, leaving at most one compatibility equation and preserving the exact image. Applying the fiber bound there again either forces density at least two or forces a nonzero compatibility function to vanish identically. A constant one compatibility equation is inconsistent with nonemptiness.

The three nonzero compatibility polars have rank two or four. Some rank-two form has positive bias because three biases at most \(1/4\) cannot sum to one. If a rank-six or higher form occurs, then the other form in its sum with the rank-two form has rank at least four, so the total bias is at most \(1/8+1/4+1/2<1\). If all three have rank two, their supports intersect pairwise, because disjoint supports give a sum of rank four. Take a positive rank-two equation and partition its zero set into the three cosets of its radical. All compatibility equations restrict to affine functions there, because their support planes intersect the support of the pivot form. The feasible portion of each coset is affine, retains pencil rank at most \(2m-4\), and has at most \(2^{2m-2}\) visible labels by the unconstrained affine bound. Three such images are insufficient. If two forms have rank two and their sum rank four, their support planes are disjoint and both biases must be positive. Each equation is a product of two affine bits. The joint zero set then has density \(9/16\), contrary to the density upper bound.

It remains that the compatibility space consists of a rank-two form \(D_0\) and two rank-four forms \(Q,Q+D_0\), all positively biased. Write the rank-two equation as \(ab=0\) in affine coordinates. In expressions for polar forms below coordinate letters denote their linear parts. The support of \(D_0\) meets that of \(Q\), since otherwise \(Q+D_0\) would have rank six.

First suppose the two-dimensional support of \(D_0\) lies in the four-dimensional support of \(Q\). The covectors \(a,b\) are isotropic for the inverse symplectic form of \(Q\) on that support. Indeed the determinant of \(Q+ a\wedge b\) equals that of \(Q\) times \((1+a^{\mathsf T}Q^{-1}b)^2\), by the rank-two determinant identity. Both forms are nonsingular on the support, hence \(a^{\mathsf T}Q^{-1}b=0\). Extending \(a,b\) to dual symplectic pairs gives the polar \(a\wedge u+b\wedge v\). The quadratic equation depends only on these four coordinates by its nonzero bias, so translating companion coordinates brings it to \((a+\alpha)u+(b+\gamma)v+\epsilon\). The bias is \((-1)^\epsilon/4\) after summing on \(u,v\), so \(\epsilon=0\). The bias after adding \(ab\) forces \(\alpha\gamma=0\) by the same summation. The entire affine coset \(a=\alpha,b=\gamma\) is then feasible. By the common fiber size \(E\), this coset contains at least \(2^{2m-1}\) labels. By the two-rank pivot drop and affine bound its image has at most \(2^{2m-2}\), a contradiction.

Now suppose the support intersection is a line. Take \(a\) along that line and complete the polar to \(Q=a\wedge w+u\wedge v\) in four covectors. The rank-two equation may still be written \(ab=0\), with \(b\) independent of that support. By the nonzero bias the other equation has no affine dependence outside its support. After translating \(u,v,w\) it has form \((a+\alpha)w+uv+\epsilon\), with \(\epsilon=0\) from positive bias. After adding \(ab\), change \(w\) to \(w+b\). The expression becomes \((a+\alpha)(w+b)+uv+\alpha b\). The last term forces zero bias unless \(\alpha=0\), since \(b\) is independent of the new support. Thus the compatibility equations are precisely
\[
 ab=0,\qquad aw+uv=0,
\]
with five independent affine coordinates.

Let \(W=\langle a,b,u,v,w\rangle\) in the dual space. We prove that the polar \(F\) of every visible point indicator vanishes on \(W^\perp\times W^\perp\). Let \(T\subset U^*\) be the support of \(F\), of dimension four by bias saturation. The supports of \(F\) and \(Q\), and of \(F\) and \(Q+D_0\), each intersect in dimension at least two, since their sums have rank four. More generally, for two alternating forms of ranks \(r_1,r_2\) with support intersection dimension \(k\), their sum has rank at least \(r_1+r_2-2k\): work modulo the annihilator of the combined supports, and send a radical vector of the sum to its common image under the two forms. This map into the intersection is injective, so the radical has dimension at most \(k\). Also \(T\) meets the rank-two support of \(D_0\), since \(F+D_0\) has rank four and disjointness would give rank six.

If \(T\cap W\) has dimension at least three, the exterior projection of \(F\) to \(\bigwedge^2(U^*/W)\) already vanishes. Otherwise \(T\cap W=I\) is a plane. By the two intersection bounds it belongs to the intersection of the supports of \(Q=a\wedge w+u\wedge v\) and \(Q+D_0=a\wedge(w+b)+u\wedge v\), which is \(\langle a,u,v\rangle\). Its nonzero intersection with \(\langle a,b\rangle\) implies \(I=\langle a,l\rangle\), with \(l\) a nonzero linear combination of \(u,v\) modulo \(a\). Therefore \(Q\) has zero exterior projection modulo \(I\). Choose complementary covector pairs \(L\) and \(M\) to \(I\) in the respective supports of \(Q\) and \(F\). The form \(Q\) on \(I+L\) has zero \(L,L\) block, so its \(I,L\) cross block is invertible by rank four. If the \(M,M\) block of \(F\) were nonzero, it would be an invertible alternating two-dimensional block. Pivot it in \(F+Q\). The remaining \(I+L\) matrix would retain the invertible cross block and the zero \(L,L\) block, since the correction is confined to \(I,I\). This gives rank six for \(F+Q\), a contradiction. Hence \(F\) has zero exterior projection modulo \(W\), as claimed.

The four affine point indicators of each block span all affine functions of that block, so all visible coordinate polars also vanish on \(W^\perp\times W^\perp\). Each of the feasible five-coordinate selector cosets is entirely feasible and the visible map is affine there. The selector system has \(12\) solutions at \(a=0\), from \(uv=0\) and the free \(b,w\), and \(4\) at \(a=1\), from \(b=0,w=uv\). It follows that the total visible image has size at most \(16\cdot2^m<4^m\) for \(m\ge5\). This completes the two-compatibility case.

## Density at least one half with three or more equations

The preceding argument reduces density at least \(1/2\) to equality. The cases \(c\le2\) have been settled. A nonconstant affine compatibility equation confines \(S\) to its zero hyperplane. Density \(1/2\) makes that entire hyperplane feasible, and its image would exceed the affine bound. Thus the compatibility polar map is injective.

The Fourier expansion of the compatibility zero indicator gives
\[
 \sum_{q\ne 0}\bigl(\tfrac12-\beta(q)\bigr)=\tfrac12.
\]
Every summand is nonnegative. A rank-six or higher form costs at least \(3/8\), which leaves at most \(1/8\) for all other rows. This would make every other nonzero form have rank two and bias \(1/2\). The high-rank row, being the sum of two distinct other nonzero rows, would have rank at most four. Consequently there are only ranks two and four, with at most two rank-four members. If all ranks are two the positive rank-two pivot argument from the preceding section applies to all compatibility functions.

Otherwise fix a rank-four form \(P\) of support \(W_4\). Whenever \(B,B+P\) both have rank two, the sum of their supports contains \(W_4\) and has dimension at most four, so both are supported on \(W_4\). Aside from the pair \(\{0,P\}\), at most one pair for translation by \(P\) is exceptional. If there is a second rank-four form \(Q\), choose a row \(B\) outside \(\langle P,Q\rangle\), possible since \(c\ge3\). Both \(B\) and \(B+Q\) are in ordinary pairs of rank-two elements, so both are supported on \(W_4\). Therefore \(Q\) and the remaining exceptional row \(Q+P\) are supported there also. Thus the whole compatibility pencil has support in four covectors.

Its four-dimensional Pfaffian is a nonzero Boolean polynomial of degree at most two on \(c\) parameters, taking value one precisely at the rank-four members. A nonzero Boolean polynomial of degree at most \(d\) has at least \(2^{c-d}\) nonzero values: split by a variable and use induction on the coefficient of that variable if nonzero, or on the two identical sections otherwise. Hence \(c=3\) and exactly two members \(P,Q\) have rank four. Their deficits account for all \(1/2\), and every other nonzero row is positively biased of rank two.

Translation by \(P+Q\) interchanges the two rank-four rows, hence preserves the Pfaffian. In a basis where \(P+Q=e_1\wedge e_2\), its difference on translation is exactly the \(34\) coefficient, by the four-dimensional Pfaffian formula. Therefore every compatibility polar vanishes on the radical of \(P+Q\). The positive rank-two pivot argument now gives at most \(3\cdot2^{2m-2}<4^m\) labels. This finishes the density case. When \(n\le 2m+1\), surjectivity implies \(|S|\ge4^m\) and therefore \(\delta\ge1/2\), so the effective-dimension claim follows as well.

### Many compatibility equations on a codimension-two isotropic direction

Let \(S\) be the effective feasible domain of a Boolean quadratic presentation of \(A^m\), where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Write \(n\) for the effective dimension and \(C\) for the vector space of compatibility functions, with \(c=\dim C\). A subspace of the effective direction space is commonly isotropic for \(C\) if all compatibility polars vanish on its square.

**Theorem.** Suppose \(n\le2m+2\), \(c\ge6\), every compatibility quadratic of polar rank two has nonpositive sign bias, and there is a codimension-two subspace commonly isotropic for \(C\). Then the ordinary generic polar rank of the full presentation is at least \(2m\). This applies independently of the rank of the visible-coordinate pencil on the commonly isotropic subspace.

**Proof.** The reduction to an effective feasible set gives a quadratic visible map \(\Phi:S\to A^m\) with exact image, as proved in the visible-indicator argument. Let \(\delta=|S|/2^n\), so surjectivity and the dimension bound give \(\delta\ge1/4\). No nonzero constant belongs to \(C\) by nonemptiness. By the quadratic sign-sum formula, every nonzero compatibility bias \(\beta(q)\) is at most \(1/4\), and for a form of rank at most two it is at most zero. Expanding the compatibility indicators gives
\[
 \sum_{q\ne 0}(1/4-\beta(q))=2^{c}(1/4-\delta)+3/4\le3/4.
\]
Thus at most three nonzero functions in \(C\) have polar rank at most two.

Let \(H\) be the commonly isotropic subspace of codimension two. Each compatibility restriction to any of its four affine cosets \(z+H\) is affine. Write \(k_z\) for the rank of the map from \(C\) to \(H^*\) given by the affine linear part on that coset, and \(K_z\le C\) for its kernel. If \(q\in K_z\cap K_{z'}\) for distinct selectors \(z,z'\), the polar pairs the nonzero selector difference \(z+z'\) trivially with \(H\). Since \(H\) is isotropic, its cross block with the two selector directions has rank at most one. Its full polar rank is at most two: if the cross rank is one, eliminate one alternating pivot using the cross pair, and the remaining selector kernel has dimension one and zero restricted alternating form. If the cross rank is zero, only the alternating two-selector block remains. Therefore every vector in \(K_z\cap K_{z'}\) has polar rank at most two. The intersection has dimension at most two by the preceding count, which proves
\[
 k_z+k_{z'}\ge c-2 \qquad (z\ne z').
\]
An inhabited coset has feasible proportion \(2^{-k_z}\), as its affine compatibility conditions are consistent. The density hypothesis therefore gives
\[
 \sum_{z\mid S\cap(z+H)\ne\varnothing}2^{-k_z}\ \ge\ 1.
\]

Take an inhabited coset with smallest \(k_z\). If this minimum is one, all other inhabited cosets have rank at least \(c-3\ge3\), and the sum is at most \(1/2+3/8<1\). If the minimum is at least two, the sum is at most \(1\). Equality would require all four cosets to be inhabited and all \(k_z=2\), possible in the rank-pair inequality only if \(c=6\). In that case each pair intersection of the \(K_z\) has dimension exactly two, so its three nonzero vectors are the three low-rank compatibility functions. The pair intersections therefore all coincide. Any nonzero function in this common intersection has zero derivative on every coset and hence is identically zero there by the presence of a feasible point. This contradicts the choice of a nonzero function.

Thus some inhabited coset has \(k_z=0\), and the whole coset is feasible. Every other inhabited coset has at most \(2^{n-2-(c-2)}=2^{n-c}\) feasible points by the pair rank inequality. If the full ordinary rank were at most \(2m-2\), the unconstrained affine image bound would give at most \(2^{2m-1}\) labels in the full feasible coset. The total image would have at most
\[
 2^{2m-1}+3\cdot2^{n-c}\le (1/2+3/16)4^m<4^m.
\]
This would contradict exact coverage.

### Six or more compatibility equations at effective dimension \(2m+2\)

The compatibility covector support is the span of the row spaces of its binary polar forms. Its dimension equals the codimension of their common radical. The compatibility pencil may have smaller rank than the full pencil of the presentation.

**Theorem.** Suppose \(n\le 2m+2\), \(c\ge6\), and there is no rank-two compatibility function of positive bias. Then the ordinary rank of a quadratic presentation of \(A^m\) is at least \(2m\) in any of the following cases: the compatibility covector support has dimension at least seven, \(c\ge7\), or \(m\ge5\) and the ordinary lower bound \(2(m-1)\) is known for \(m-1\) gates. In particular, the five-gate rank-ten lower bound holds throughout the stated regime.

## Compatibility rank from the density

Exact coverage gives \(\delta\ge1/4\). As in the other compatibility theorem, the total bias deficit
\[
 \sum_{q\ne0}\bigl(1/4-\beta(q)\bigr)
\]
is at most \(3/4\). Thus at most three nonzero compatibility functions have polar rank at most two. At most six have rank at least six, because each of the latter costs at least \(1/8\). If a binary polar of rank at least six occurred, some principal six-dimensional Pfaffian would be a nonzero Boolean polynomial in the \(c\) compatibility coefficients, of degree at most three. Any such polynomial is nonzero at at least \(2^{c-3}\ge8\) coefficient choices. To prove the weight lower bound, split a Boolean polynomial by a variable and induct on the nonzero derivative in that variable, or use the two identical sections when the variable is absent. The Pfaffian conclusion contradicts the limit of six high-rank choices. Thus every binary compatibility polar has rank at most four.

We first handle compatibility covector support of dimension greater than six. The binary specialization result proved in Appendix B states that a pencil with binary upper rank at most four and ordinary rank at least six is supported on at most six covectors. Thus in this case the ordinary compatibility rank is at most four. There is a rank-four binary form \(Q\) in the compatibility pencil, since \(c\ge6\) and there are at most three nonzero compatibility functions of polar rank at most two.

## A codimension-two isotropic subspace

Write \(H=\operatorname{rad}(Q)\) and choose a four-dimensional complement \(U\). In \(Q+tB\), with \(B\) generic in the compatibility pencil, the Schur complement of the invertible constant block on \(U\) is zero. Its coefficient of \(t\) gives \(B|_H=0\). Its coefficient of \(t^2\) gives \(X^{\mathsf T}Q_U^{-1}X=0\), where \(X:H\to U^*\) is the generic cross block. Thus the image is isotropic over the rational function field in the inverse symplectic form, with generic rank at most two.

Write \(I\subset U^*\) for the collective image of the binary cross matrices. A common kernel in \(H\) of codimension at most two would give compatibility support at most six, so we may exclude this case. The classification of upper-rank-two rectangular spaces gives a fixed image of dimension at most two, a common kernel of codimension at most two, one of the exceptions supported on three rows and three columns, or a compression
\[
 X=e\otimes\alpha+ f\otimes l
\]
with \(e,l\) fixed. In the last case \(X(\ker l)\) lies in the fixed line of \(e\). If this image vanishes generically the common kernel has codimension at most one. Otherwise \(e\) belongs to the generic isotropic image, and all coefficient images lie in the fixed hyperplane perpendicular to \(e\). Spaces of cross rank at most one satisfy the simpler fixed-image-line or common-kernel-hyperplane alternatives: any two rank-one outer products with independent image lines and independent functional lines would sum to rank two. The small domain case \(\dim H\le2\) immediately gives the common-kernel exclusion. Altogether \(\dim I\le3\). [De Séguins Pazzis, Theorem 3.5](https://arxiv.org/abs/1405.1575)

If \(\dim I=2\), the preceding rank-one classification and the common-kernel exclusion imply generic cross rank two. Then \(I\) is the entire generic cross image. After pivoting two independent cross pairs, the remaining \(B\)-restriction to \(H+\operatorname{ann}(I)\) must vanish: the \(H,H\) block is zero, the cross terms from \(\operatorname{ann}(I)\) are zero, and any nonzero restricted selector block would yield additional rank. Hence \(H+\operatorname{ann}(I)\) is a binary codimension-two commonly isotropic subspace. If \(I=0\), the full compatibility support already lies in four covectors, contrary to the hypothesis.

If \(\dim I=1\), all polars restricted to the binary hyperplane \(H+\operatorname{ann}(I)\) are supported on its three selector covectors. In general, a restriction of the whole compatibility pencil to a hyperplane which is supported on at most three covectors is impossible here. Indeed its polar image dimension is at most three, and the kernel of this restriction map on \(C\) consists of functions whose full polars vanish on that hyperplane and hence have rank at most two. That kernel has dimension at most two by the bias count. It would give \(c\le5\).

Finally let \(\dim I=3\). The induced form on \(I\) has rank two, since a nondegenerate symplectic four-space has maximal isotropic dimension two. Write \(I_0\) for its one-dimensional radical.

The generic cross image in the quotient \(I/I_0\) has rank at most one by isotropy for the induced nondegenerate form. Its collective image is the whole two-dimensional quotient, so by the rank-one classification a fixed hyperplane \(H_0\subset H\) maps into \(I_0\) for all cross matrices. If the generic \(X(H_0)\) is zero, the common-kernel alternative contradicts the support hypothesis. Otherwise \(X(H_0)=I_0\) generically. Take the binary hyperplane \(G=H+\operatorname{ann}(I_0)\). The subspace \(H_0\) is in the radical of the restriction to \(G\), and one vector of \(H_0\) pairs nontrivially with the omitted selector direction. Pivoting this pair does not change the remaining restricted block on \(G\), because the selected vector in \(H_0\) pairs trivially with all of \(G\). The ordinary rank on \(G\) is therefore at most two.

In a binary linear space of alternating forms of upper rank two, the supports of the nonzero forms are intersecting planes. They either share a line or all lie in one three-space. To see the second alternative, take two distinct supports and a third not containing their intersection line. This third support belongs to the three-space spanned by the first two. Any additional support outside that three-space could meet both first supports only along the omitted line, and would miss the third. Apply this dichotomy on \(G\). Support on three covectors would force \(c\le5\) as above. In the common-line case, the annihilator in \(G\) of the common covector is commonly isotropic for \(C\) and has codimension two in the full direction space. If the restriction on \(G\) is zero, any hyperplane inside \(G\) works. This establishes the desired common isotropic subspace in every remaining case. The preceding codimension-two theorem now gives the ordinary rank bound.

## Compatibility support on at most six coordinates

Let \(d\le6\) be the compatibility covector support dimension and let \(K\) be its annihilator. Every compatibility quadratic has a fixed affine derivative on \(K\). If the derivative map from \(C\) to \(K^*\) were nonzero, at least \(2^{c-1}\) compatibility functions would have nonzero derivative along \(K\). All would have bias zero, by cancellation along that direction. But the total deficit at most \(3/4\) permits only three zero biases. Thus all compatibility quadratics descend to the binary quotient of dimension \(d\).

The density on that quotient lies between \(1/4\) and \(1/4+(3/4)2^{-c}\) by the sign bounds, and is an integer multiple of \(2^{-d}\). Since \(d\le6\le c\), it follows that the density is exactly \(1/4\). In particular \(d\ge2\) and the nonzero compatibility deficits \(\epsilon_q=1/4-\beta(q)\) have sum \(3/4\). With a basis of \(C\), every selector point in the quotient gives a syndrome in \(\mathbb F_2^c\), its vector of compatibility values. Let \(M_s\) be the number of points of syndrome \(s\). For \(s\ne 0\), Fourier inversion gives
\[
 M_s=2^{d-c}\left(\tfrac34-\sum_{q\ne0}\epsilon_q(-1)^{\langle q,s\rangle}\right)
 \le \tfrac32\,2^{d-c},
\]
where the pairing evaluates the coefficient vector of \(q\) on \(s\). For \(d<c\) this is strictly less than one, so every syndrome would be zero. That contradicts \(\delta=1/4\). Hence \(d=c=6\), establishing the claim for \(c\ge7\).

In the remaining \(d=c=6\) case each nonzero syndrome multiplicity is zero or one, and the zero syndrome has multiplicity \(16\). Thus exactly \(48\) nonzero syndromes occur and the missing set \(M\) consists of \(15\) nonzero syndromes. A nonzero coefficient \(q\) pairs with all \(64\) syndromes with sign sum zero, so its bias is
\[
 \beta(q)=\frac{15-\sum_{s\in M}(-1)^{\langle q,s\rangle}}{64}\ge0.
\]
With binary polar rank at most four and no positively biased rank-two function, the only allowed values are \(0,1/4\). Equality to zero occurs exactly when \(q\) annihilates \(M\). The total deficit \(3/4\) therefore implies that the three nonzero zero-bias functions span the two-dimensional annihilator of \(M\). Their common syndrome kernel is a four-dimensional subspace. Its \(15\) nonzero elements must be exactly \(M\), as each element of \(M\) lies in it. Consequently two independent zero-bias compatibility functions already have precisely the original effective feasible zero set: their only jointly zero syndrome among attained syndromes is zero.

Retain just those two quadratic functions on the effective coordinates, and express the original quadratic visible map using new linear-output coordinates constrained to equal its coordinate functions. This gives a new quadratic presentation with exactly the original visible image. The newly introduced coordinates enter these equations only linearly, so the ordinary rank is at most the original rank. Its effective compatibility dimension is at most two, because every equation identifying a visible coordinate has an independent linear output coordinate and these one-coordinate directions lie in the common radical. The two-compatibility theorem applies under the stated \(m-1\) hypothesis. This proves the remaining case.

## Part IV. A universal image bound for ordinary rank eight

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). The combined polar pencil of a quadratic image includes the polar forms both of the defining equations of the source set and of the coordinates of the output map.

**Theorem.** Suppose a binary quadratic map \(\Phi\) takes the common zero set \(S\) of any finite family of quadratic equations into \(A^m\). If the ordinary generic rank of its combined polar pencil is at most eight, then
\[
 |\Phi(S)|\le 45\cdot2^m.
\]
In particular, a Boolean quadratic system projecting linearly onto six or more independent AND gates has ordinary generic rank at least ten, with arbitrary auxiliary coordinates and defining equations.

**Proof.** We use the rank-six image bound \(15\cdot2^m\) and the rank-eight dimension and common-isotropic-subspace theorem. The latter shows that a rank-eight pencil with zero common radical and no fixed binary covector in the generic row space has dimension at most fifteen, and has a binary common isotropic subspace of codimension five if the dimension is at least fourteen.

The rank-six image bound already covers rank at most six, so assume exactly eight. An empty \(S\) has empty image. Otherwise split off the common polar radical \(D\). The derivative along \(D\) of each defining equation and each output coordinate is linear and independent of the base point. On each inhabited \(D\)-coset the solutions form a translate of the fixed kernel of the equation derivative on \(D\). Their images are affine with a fixed direction \(E\), the image of that kernel under the output derivative. A nonzero difference between two points of \(A\) determines its unordered pair uniquely. Thus every block on which \(E\) projects nontrivially uses the same pair in all inhabited cosets. Let \(h\) be the number of blocks on which \(E\) projects trivially. The original image size is at most \(2^{m-h}\) times the label count in these \(h\) blocks.

The \(h\)-block label is unique on each inhabited coset. On an effective complement of \(D\), feasibility is expressed by quadratic compatibility equations obtained by applying the annihilator of the image of the equation derivative to the original equation values. A linear right inverse to the equation derivative on its image, extended to the full equation-value space, gives a quadratic representative of the unique \(h\)-block label. The original effective pencil has zero common radical and contains both the compatibility polars and the representative output polars. We keep this full pencil for the rank and dimension estimates. It is enough to bound the effective label count \(I\) by \(45\cdot2^h\).

For \(h\le5\), \(I\le4^h\le32\cdot2^h\). Assume \(h\ge6\). A nonzero fixed binary covector in the generic row space gives a hyperplane of restricted rank six. Indeed, in the eight-dimensional symplectic quotient the restriction to the perpendicular hyperplane of a nonzero vector has rank six. The rank-six image bound on both affine cosets then gives \(I\le30\cdot2^h\).

With no such covector, use the rank-eight dimension theorem. At effective dimension fourteen or fifteen there is a binary common isotropic subspace of codimension five. The equations and map are affine on its 32 cosets. An affine subset of \(A^h\) has at most \(2^h\) points by affine independence of the four points of \(A\), giving \(I\le32\cdot2^h\). It remains to treat effective dimension \(n\le13\).

Let \(c\) be the dimension of the effective compatibility functions. If a compatibility equation has polar rank two and positive mean sign, its zero set consists of three affine cosets of its polar radical. The rank-eight pencil restricts to rank at most six on that radical. This follows by pivoting on the rank-two compatibility form plus an independent indeterminate times a generic full-pencil member: the first-order Schur-complement term is the restriction of that member to the radical. Thus the rank-six image bound on the three cosets gives \(I\le45\cdot2^h\).

In the remaining case every nonzero compatibility function has mean sign at most \(1/4\). A rank-\(2s\) binary quadratic has sign mean zero or \(\pm2^{-s}\), as seen by squaring the mean, summing over translations, and retaining only the linear character sum on the polar radical. A nonzero constant compatibility function is impossible because the feasible set is nonempty. Expanding the zero-set indicator over the compatibility space gives density
\[
 \delta\le2^{-c}\bigl(1+(2^c-1)/4\bigr).
\]
A visible fiber is specified by the compatibility equations and \(h\) additional quadratic conditions, one for each block: the indicator of its designated point on \(A\) is the restriction of an affine function. The same sign expansion for the fiber shows that its cardinality is a multiple of \(2^{n-c-h-4}\) whenever this power has nonnegative exponent, since every sign sum is a multiple of \(2^{n-4}\). In all cases a nonempty fiber has at least \(2^{n-c-h-4}\) points, using integrality if the exponent is negative. Thus when \(c\le3\),
\[
 I\le 2^{h+4}(1+(2^c-1)/4)=2^h(12+4\cdot2^c)\le44\cdot2^h .
\]
When \(c\ge4\), the feasible point count itself gives
\[
 I\le2^{13}\bigl(1/4+3/(4\cdot16)\bigr)=2432
     <45\cdot2^6\le45\cdot2^h.
\]
Restoring the factor \(2^{m-h}\) proves the image bound. A product of six AND graphs requires \(4^6=4096\) distinct labels, greater than \(45\cdot2^6=2880\), and the same inequality holds for every \(m\ge6\). Alternating ranks are even. ∎

## Part V. Rank-eight quadratic projections with a positive rank-two pivot

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). The effective space of a quadratic presentation of \(A^m\) is the quotient of its equation domain by the common radical of the equation polars. On an effective complement the feasible domain is defined by the compatibility quadratics, and its visible map is quadratic. Ordinary rank means the rank with independent indeterminates as polar pencil coefficients.

**Theorem.** Suppose that \(m\ge5\) and the ordinary rank is at most eight. If the effective compatibility space contains a rank-two quadratic of positive sign mean, the effective dimension is at most thirteen. If the compatibility space has dimension two, the effective dimension is at most twelve. There is no restriction on the number of auxiliary variables. Moreover, if any hyperplane of the effective domain has ordinary restricted rank at most six, there is no such presentation, with no hypothesis on the compatibility space.

We give the reduction and the rank-six structure facts used by the proof below. In particular the conclusion at dimension thirteen uses the binary contraction structure, not a finite search.

## Effective coordinates, fiber counts and rank drops

On a splitting of the equation domain as an effective complement plus the common radical, the equation vector is \(q(x)+Lh\) for a linear map \(L\). The visible image of \(\ker L\) is a translation stabilizer of \(A^m\), and hence zero. Indeed the four points of \(A\) are affinely independent and a nonzero difference determines at most one unordered pair in \(A\). A linear right inverse of \(L\) on its image gives the claimed quadratic visible map on the effective complement, using the compatibility equations obtained by annihilating \(\operatorname{im}L\). Its polar coordinates and the compatibility polars belong to the effective pencil.

For an affine space of dimension \(N\), a quadratic of rank \(2s\) has normalized sign mean \(0\) or \(\pm 2^{-s}\). Squaring the sign sum reduces the inner sum to translations in the polar radical. The restriction there after subtracting the value at zero is linear; it either gives cancellation or all equal signs. In particular nonzero sign mean implies invariance along the polar radical. A positive rank-two quadratic is the indicator of one of the four cosets of that radical.

If \(c\) compatibility quadratics span the constraint space on an affine domain and the combined ordinary rank is at most \(2r\), fixing a visible point in each AND block uses \(m\) quadratic conditions: a point indicator on \(A\) is the restriction of an affine function. The expansion into signed sums shows that every nonempty visible fiber has cardinality at least \(2^{N-c-m-r}\). When this power of two is less than one the statement follows from nonemptiness. Thus, writing \(\delta\) for feasible density, the number of labels is at most \(2^{m+r+c}\delta\). In particular a single compatibility quadratic \(f\) gives at most \((1+\mathbb E(-1)^f)2^{m+r}\), and an affine domain with no compatibility equations gives at most \(2^{m+r}\).

If \(Q\) is a binary pencil element of rank \(2s\), perturb by a generic element as \(Q+tB\). Eliminating its nonsingular \(2s\)-block leaves \(tB|_{\operatorname{rad}Q}\) to first order in \(t\). Hence the rank bound on the restriction to the radical is smaller by \(2s\). Also, a fixed nonzero binary covector in the generic row space defines a hyperplane on which the rank decreases by two. On the symplectic quotient of the generic form, this hyperplane has a one-dimensional radical.

## Rank-six ingredients

The rank-four image bound is \(5\cdot2^m\), and the rank-six image bound is \(15\cdot2^m\). These bounds apply to any quadratic map from an affine domain with quadratic compatibility equations, with image contained in \(A^m\), provided all their polars belong to the pencil of the stated rank. The local argument below applies the rank-four bound even when that pencil is larger than the span of the constrained coordinates.

We need the following rank-only structure statement for a six-ranked alternating pencil. If the common radical is zero and no nonzero fixed binary covector lies in the generic row space, the effective dimension is at most ten. At dimension ten, either all nonzero binary members have rank six or there is a binary common isotropic subspace \(J\) of dimension six. In the latter case, with \(V\) the four-dimensional quotient, there is a binary identification \(J=\bigwedge^2 V^*\) in which the cross block family consists of all contractions by \(v\in V\). For clarity, here is a proof of the structure statement, independent of any surjectivity assumption.

Extend the field to an algebraic closure and choose a rank-six pencil element \(Q\). Write the space as \(U+H\) with \(H=\operatorname{rad}Q\) and \(\dim U=6\). The Schur complement of \(Q+tB\) gives \(B|_H=0\) to first order and \(X^{\mathsf T}Q_U^{-1}X=0\) to second order, where \(X\) is the generic cross block from \(H\) to \(U^*\). Thus \(X\) has rank at most three, has zero common kernel, and its image is isotropic for the inverse symplectic form. The generic image has no nonzero fixed vector. Such a vector extended by zero on \(H\) would belong to the full generic row space. The fixed-row condition is given by the coefficients of the augmented minors and is a homogeneous linear system over \(\mathbb F_2\). A solution over the algebraic closure would imply a binary solution.

We use the primitive operator-space classifications of upper ranks two and three. Over the algebraic closure, after reducing the target to its collective image, primitive rank two has the alternating \(3\)-by-\(3\) form. Primitive rank three is of alternating kind or its transpose: the alternating kind is \(h\mapsto\varphi(v\wedge h)\) with four-dimensional domain and a linear surjection \(\varphi\) from its exterior square to the collective image. A reduced pencil is primitive when neither a domain hyperplane nor a one-dimensional target quotient decreases its generic rank. These are the classical classifications of Atkinson in the form presented in [De Seguins Pazzis, Local linear dependence seen through duality II, Theorems 5.5 and 5.8](https://arxiv.org/abs/1306.5722).

Here target quotients cannot lower the cross rank, since that requires a fixed vector in the generic image. A rank-one rectangular space consists of outer products. Two independent column directions force their row directions to be proportional, by the rank of the sum, and comparing with those two forces a common row line throughout. Thus rank one with no common kernel and no fixed generic image has domain dimension at most one. Rank two with the same properties has domain dimension at most three, either by restriction to a hyperplane of rank one or by its primitive classification. If the rank-three cross space loses rank on a hyperplane, this bounds the domain dimension by four. If primitive and of alternating kind, its domain dimension is four. In the remaining transposed primitive case the collective target has dimension four in \(U^*\), with two-dimensional annihilator \(R\subset U\). Over the function field, the selector kernel \(\ker X^{\mathsf T}\) contains \(R\) and projects onto the variable parameter line in \(U/R\). Since the cross rank already contributes six, the selector form vanishes on this kernel. The same holds after adding an independent multiple of \(Q\), so \(Q\) itself vanishes there. The variable lines span \(U/R\), forcing \(R\) into the radical of \(Q_U\), a contradiction. This proves \(\dim H\le4\).

In dimension ten, a primitive cross space must thus be of alternating kind on four-dimensional \(H\). Pull back \(Q_U^{-1}\) via \(\varphi\) to \(\bigwedge^2H\). The resulting four-linear form vanishes when any two arguments agree, by the wedge within one pair and isotropy on all \(v\wedge H\) between pairs. Hence it is a scalar volume form. If zero, the collective image is isotropic of dimension at most three and the generic image is fixed. Otherwise the volume pairing is nonsingular on \(\bigwedge^2H\), so \(\varphi\) is an isomorphism. Each nonzero cross parameter then gives rank six. A pencil element with cross block zero must vanish on the selector kernels for all \(v\) by the independent-parameter argument. Using \(Q_U^{-1}\) to identify those kernels with \(v\wedge H\), its selector form is another scalar volume pairing. Thus it is a multiple of \(Q\), and all nonzero binary members have rank six.

In the nonprimitive dimension-ten case let \(D\subset H\) be a hyperplane with cross rank two. The pencil on \(D\) is primitive, since a further domain restriction reducing rank would give a rank-one pencil with two-dimensional domain, and a target quotient cannot lower rank. It is thus \(h\mapsto v\wedge h\) from \(D\) to \(E=\bigwedge^2D\subset U^*\), with \(v\) varying over \(D\). The fixed space \(E\) is Lagrangian: in dimension three each pair of two-forms is in \(v\wedge D\) for a common \(v\), because their two support planes meet. Write \(U_0=\operatorname{ann}E\subset U\) and take \(h_0\) complementary to \(D\) in \(H\). By isotropy the cross value \(X(h_0)\) paired against \(E\) by \(Q_U^{-1}\) is proportional to \(v\) in volume coordinates, since it annihilates \(v\wedge D\). The scalar is fixed by linearity in the pencil coefficients: compare independent \(v\)'s, their sum and translates by the parameter kernel. It is nonzero, since otherwise the whole generic image equals \(E\). Choose coordinates on \(U_0\) so that the pairing with \(h_0\) is \(v\).

The selector form on \(U_0\) vanishes on \(\ker v\) because this is in the kernel of the rank-three cross transpose. Represent that alternating form by a vector \(w\) via the three-dimensional volume form. Then \(v\cdot w=0\) as a polynomial identity. The entries of \(w\) are linear in pencil coefficients, so comparison of coefficients makes \(w=Mv\) for a fixed alternating three-by-three matrix \(M\). Such an \(M\) is represented by one vector \(c\) through the three-dimensional volume form; hence the selector form on \(U_0\) is \(c^*\wedge v\). Since \(D\) is orthogonal to \(U_0+H\), the whole restriction to \(U_0+H\) is the simple wedge \((c^*+h_0^*)\wedge v\), where \(h_0^*\) is one on \(h_0\) and zero on \(U_0+D\). Its six-dimensional hyperplane \(J=\ker(c^*+h_0^*)\) is commonly isotropic.

The cross space on \(J\) has no common kernel and no fixed generic image, as before. Its rank is three, and no rank drop occurs on a domain hyperplane since this would bound the domain by four. Its collective image has dimension four, since dimension three would make the image fixed. Thus it is primitive, and the only applicable rank-three classification with domain dimension six and target dimension four is the transposed alternating type, with exterior-square map an isomorphism. It is therefore the contraction model on \(\bigwedge^2 V^*\) over the algebraic closure. To descend \(J\), any other commonly isotropic six-space with quotient image dimension \(d\) would meet \(J\) in dimension \(6-d\). Each form in this intersection annihilates the \(d\)-dimensional image, since all contraction parameters occur. It would have to satisfy \(6-d\le\binom{4-d}{2}\), impossible for \(1\le d\le4\). So \(J\) is unique and its reduced row-echelon coordinates are Frobenius-invariant, hence binary. To descend the identification, write \(W\) for the binary space of cross operators. The linear maps \(f:W\to V\) satisfying \(X(b)^{\mathsf T}f(b)=0\) form a one-dimensional space over the algebraic closure: after using one contraction identification any such map preserves every parameter line, hence is scalar. The coefficient equations on \(f\) are binary, so there is a nonzero binary solution and it is invertible. Pairing \(X(b)(h)\) with \(f(b')\) now identifies \(h\in J\) with an alternating form on \(W\); injectivity and equality of dimensions make this a binary isomorphism. This proves the asserted structure.

For reference, the rank-six image bound follows from that structure and the rank-four bound. Remove a common radical of the combined pencil. Along each inhabited coset, the image direction is fixed and every block with nonzero direction uses a fixed edge. Removing those active blocks costs at most a factor \(2\) per block and gives a quadratic representative by a linear right inverse, as in the effective reduction. Let \(h\) be the remaining number of blocks; \(h\le3\) is immediate. With a fixed generic binary row, the two hyperplane cosets each have rank at most four, for a total at most \(10\cdot2^h\). Otherwise the dimension is at most ten. For dimension at most nine, a positively biased rank-two constraint gives three rank-four affine domains, totaling \(15\cdot2^h\). Without one, all nonzero compatibility sign means are at most \(1/4\). With at most two equations the fiber bound is at most \(14\cdot2^h\); with at least three equations the mass is at most \(2^9(1/4+3/(4\cdot 2^3))=176\). At dimension ten in the primitive case all nonzero means are at most \(1/8\). In the contraction case an uninhabited selector gives a cap \(15\cdot2^h\) by affine images on the other selectors. If all selectors are inhabited, the derivative of a compatibility equation on a selector \(p\) is \(\lambda+p\wedge v\). For nonzero \(v\) it is zero on at most two selectors. For zero \(v\) it must be a nonzero constant derivative, since otherwise the equation would be constant on every inhabited selector and thus identically zero. This gives all nonzero means at most \(1/8\). With at most three equations the fiber bound is at most \(2^h(7+2^3)=15\cdot2^h\); with at least four the mass is at most \(2^{10}(1/8+7/(8\cdot2^4))=184\). Both mass bounds are at most \(15\cdot2^h\) for \(h\ge4\), proving the stated cap.

## Bounding the effective dimension

A hyperplane of ordinary rank at most six excludes the presentation, since the two affine cosets give at most \(30\cdot2^m<4^m\). For a positive rank-two compatibility quadratic, take affine coordinates with \(q=ab\), and set \(H=\ker a\cap\ker b\) in the effective domain. Its three feasible cosets have ordinary restricted rank at most six. If that rank is at most four their combined cap is \(15\cdot2^m\). If it is six and the restricted generic row space contains a nonzero fixed binary covector, each coset splits in two rank-four domains, with combined cap \(30\cdot2^m\). Both cases are impossible.

We are left with rank six on \(H\), without a fixed binary row. Let \(K\) be the common radical of the restricted pencil on \(H\). The rank-only statement above gives \(\dim(H/K)\le10\). By pivoting out the generic rank-six block of the pencil on \(H\), the residual alternating form has rank at most two on the two selector directions and \(D=\operatorname{rad}(B|_H)\) over the parameter field. Its block on \(D\) is zero, hence the two selector rows crossed into \(D\) are proportional. Restrict them to \(K\). They now give a binary linear space of cross matrices of rank at most one. If these restrictions vanish, \(K\) is in the common radical of the full pencil, so \(K=0\). If they have a common column line, some fixed binary selector direction has zero cross row on \(K\). Another selector row is nonzero there by assumption. Proportionality then makes the chosen fixed selector row zero on all of \(D\), yielding an effective binary hyperplane containing \(H\) of restricted rank six. This was excluded. The outer-product argument in the rank-six proof leaves a common row line in \(K^*\). Its annihilator in \(K\) lies in the full common radical, so \(\dim K\le1\). Thus the effective dimension is \(\dim(H/K)+\dim K+2\le13\).

## Improving the bound with two compatibility equations

Suppose that the compatibility space is spanned by \(q=ab\) and an independent quadratic \(f\), and that the effective dimension is thirteen. The preceding proof gives \(\dim(H/K)=10\) and \(\dim K=1\). The global fiber bound at rank at most eight and \(c=2\) forces feasible density at least \(2^{m-6}\); since \(m\ge5\), the density is at least \(1/2\). The three \(H\)-cosets with \(ab=0\) are the only feasible ones. If the polar rank of \(f|_H\) is zero, each feasible coset cuts down to an affine domain of rank at most six. The combined image cap is then \(24\cdot2^m<4^m\). If the polar rank of \(f|_H\) is at least four, on each \(H\)-coset its bias is at most \(1/4\), giving image cap \(3(1+1/4)2^{m+3}=30\cdot2^m<4^m\). Thus the polar rank is two. On the three \(H\)-cosets, the biases of \(f\) are among \(0,\pm1/2\). Their sum is at least one, because the global density is \((3+\sum\beta)/8\). There are either three positive biases or two positive biases and one zero bias.

The rank-six pencil on \(H/K\) cannot be of the constant-rank-six kind, since it includes the binary rank-two polar of \(f|_H\). Hence it has the contraction description. Lift its commonly isotropic six-space to \(J\subset H\), so \(\dim J=7\) and the selector quotient is \(V=H/J\) of dimension four. A rank-two form must have zero contraction parameter: a nonzero contraction has cross rank three and hence alternating rank at least six. In a positive-bias \(H\)-coset, \(f\) consequently descends to the selector and is constant along \(J\). There are exactly twelve selectors where it vanishes, since it has positive rank-two bias.

On one of these \(H\)-cosets consider the visible map. On every feasible \(J\)-coset its outputs are affine, so in each block its image has size at most two. For each scalar coordinate in a block, the derivative on \(J\) at selector \(p\) is of the form \(\lambda+p\wedge v\), with the wedge component pulled back by \(J\to J/K\). Because the output lies in \(A\), the three derivatives in one block have rank at most one at each of the twelve feasible selectors. Two such rows with distinct nonzero cross parameters \(v,w\) can be dependent only if one is zero or their sum is zero. Each of these three situations holds at at most two selectors, since the corresponding cross parameter is nonzero. This cannot account for twelve selectors. A row of nonzero cross parameter and a nonzero constant row can be dependent at at most four selectors, by the same argument. Two rows with the same nonzero cross parameter and distinct offsets can be dependent at at most four selectors, since dependence requires one row to vanish. Thus on all twelve selectors the rows in a block are either all constant, or all identical when nonzero as affine row functions, with the other rows identically zero.

It follows that each block has a fixed visible edge whenever it is active. For constant rows its nonzero image direction is fixed. In the other case its nonzero image direction is fixed by the set of scalar coordinates sharing the common derivative. A nonzero difference between two points of \(A\) specifies their edge uniquely. All selectors on which every block is active then contribute at most \(2^m\) labels together. At each other selector an inactive block is constant on that affine coset, so the image has at most \(2^{m-1}\) labels. Summing gives at most \(7\cdot2^m\) labels from the \(H\)-coset with positive bias. A zero-bias \(H\)-coset has at most \(2^{m+3}\) by the fiber bound. Across the three \(H\)-cosets the total is at most \(22\cdot2^m<4^m\). This excludes effective dimension thirteen in the two-equation case.

## Part VI. Image bounds on the ten-dimensional contraction model

Let \(V\) be four-dimensional over \(\mathbb F_2\), let \(J=\bigwedge^2V^*\), and write a ten-dimensional affine domain as \(V\oplus J\). Consider quadratic compatibility equations and a quadratic map with feasible image in \(A^m\), where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Assume the combined ordinary polar rank is at most six, all polars vanish on \(J\times J\), and all cross maps on \(J\) are contractions by vectors of \(V\). Equivalently, every scalar derivative on \(J\) in the coset with selector \(p\in V\) is of the form
\[
 F(p)=\lambda+p\wedge v\in J^*=\bigwedge^2V
\]
with binary fixed \(\lambda,v\). We allow arbitrary constant and affine parts of the quadratics.

**Theorem.** For \(m=5\) the feasible image has at most \(320=10\cdot2^5\) labels. More generally, for any \(m\), if there are at least eleven inhabited selectors and a nonzero compatibility equation depending only on the selector, and if the compatibility derivative space on \(J\) has dimension at most one, the image has size at most \(7\cdot2^m\).

## Bounding the selector count

An affine subset of \(A^m\) has at most \(2^m\) elements: the projection onto each block is affine, and each copy of \(A\) consists of four affinely independent points. Thus ten inhabited selectors immediately give the first result.

Assume there are at least eleven inhabited selectors. Let \(\mathcal C\) be the vector space of compatibility equations, and let \(\mathcal D\) be its image in the vector space of derivative functions \(F\), with \(d=\dim\mathcal D\). The kernel consists of compatibility quadratics depending only on the selector. Every nonzero member in the kernel must have a zero set of at least eleven points in \(V\). The sign mean of a quadratic with polar rank \(2s\) is zero or \(\pm2^{-s}\), by squaring the sign sum and summing over translations in its polar radical. A nonzero rank-four quadratic has at most ten zeros and a nonconstant affine function has eight zeros. Hence a nonzero equation in the kernel is positively biased, of rank two, with twelve zeros. In affine coordinates it is \(ab\): its sign sum is nonzero so it descends to the two-dimensional quotient by its radical, and equals one on just one of the four cosets.

The kernel has dimension at most one. Indeed, an independent pure selector quadratic cannot vanish on all twelve zeros of \(ab\): coefficient comparison on the three feasible \((a,b)\) values shows that the only degree-two functions vanishing there are multiples of \(ab\). If the independent quadratic has a nonzero quadratic part in the two remaining selector variables, that part is the same on the three \((a,b)\)-slices, so the quadratic is nonzero at least once in each of them. Otherwise it is affine on each slice, and is nonzero on at least two points of one slice. Either way the two constraints would give at most ten occupied selectors, a contradiction.

For \(d\ge2\), there are at most four selectors at which evaluation of \(\mathcal D\) has rank at most one. A nonzero derivative function has at most two zeros: if \(v\ne0\), the map \(p\mapsto p\wedge v\) has one-dimensional kernel, and if \(v=0\) the derivative function is a nonzero constant. For \(d\ge3\), every selector of evaluation rank at most one lies in the zeros of at least \(2^{d-1}-1\) nonzero derivative functions. Counting all zero incidences gives at most
\[
 \left\lfloor\frac{2(2^d-1)}{2^{d-1}-1}\right\rfloor\le4
\]
such selectors. If \(d=2\), there are three possible derivative zero lines. If fewer than three exist, their union has at most four points. Otherwise the cross parameters \(v_1,v_2,v_1+v_2\) are all nonzero. Write the first two offsets as \(\lambda_i=p_i\wedge v_i\). The existence of a zero line for their sum gives
\[
 (v_1+v_2)\wedge(\lambda_1+\lambda_2)=
 v_1\wedge v_2\wedge(p_1+p_2)=0 .
\]
Hence \(p_1+p_2\) lies in the span of \(v_1,v_2\), so the two lines meet. The sum line also passes through the intersection. The three lines thus cover at most four points.

For \(m=5\), a selector with evaluation rank at least two has feasible affine dimension at most four, hence image size at most sixteen. The other selectors have image size at most thirty-two. Summing the caps gives \(16\cdot16+4\cdot16=320\).

## One derivative equation with a pure selector constraint

Suppose \(d=1\) and the kernel is nonzero. Write \(L\) for the nonzero member of \(\mathcal D\), with its lift to a compatibility equation. On an inhabited selector the direction of the feasible affine set in \(J\) is \(\ker L(p)\), even when \(L(p)=0\). For two coordinate derivative functions \(F,G\) from one visible block, the evaluated triple \((L,F,G)\) has rank at most two at every inhabited selector. Indeed, the image in that block is an affine subset of \(A\), so the restrictions of the coordinate derivatives to \(\ker L(p)\) span at most one dimension.

**Claim.** Three linearly independent affine derivative functions \(L,F,G\) of the specified wedge form cannot be pointwise dependent at eleven or more selectors. In their three-dimensional function span, pointwise dependence occurs exactly where one of the seven nonzero functions vanishes. Let \(e\) be the dimension of their cross parameter space.

If \(e\le1\), at most four functions have nonzero cross parameter, so there are at most eight such selectors. If \(e=3\) and eleven selectors are covered, at least six of the seven functions must have a zero line. Regard the offsets \(\lambda(v)\) as a linear map on their three-dimensional cross parameter space \(E\). The function \(v\mapsto v\wedge\lambda(v)\) is a vector-valued Boolean polynomial of degree at most two. It vanishes on zero and on each cross parameter with a line, thus at least seven of the eight points. A nonzero Boolean polynomial of degree at most two on three bits cannot be supported on one point, since the indicator of one point contains the degree-three monomial in its unique multilinear expression. Therefore all lines exist. In that case there is a fixed \(p_0\) with \(\lambda(v)=p_0\wedge v\) for every \(v\in E\). To see this, extend a basis \(v_i\) of \(E\) to a basis of \(V\) and choose \(p_i\) with \(\lambda(v_i)=p_i\wedge v_i\). Existence of lines for \(v_i+v_j\) gives \(p_i+p_j\in\langle v_i,v_j\rangle\). For each coordinate position, the relevant coefficients of all \(p_i\) with a different index consequently agree. These values define \(p_0\), and \(p_i-p_0\) is in \(\langle v_i\rangle\), as required. The union of the seven concurrent lines lies in the eight-point affine space \(p_0+E\), too small.

If \(e=2\), at least eleven covered selectors forces all six functions of nonzero cross parameter to have zero lines. Let the one nonzero function of cross parameter zero have constant offset \(\mu\ne0\). The two functions over each \(v\ne0\) have offsets differing by \(\mu\), hence \(\mu\in v\wedge V\) for each of the three nonzero \(v\) in the two-plane \(E\). In a basis extending \(v_1,v_2\) of \(E\), this puts \(\mu=v_1\wedge v_2\). Modulo the line \(\langle\mu\rangle\), the two zero lines over each \(v\) now give one affine coset of \(E\): the map \(p\mapsto p\wedge v\bmod\mu\) has kernel \(E\). The two images \((v_1\wedge V)/\langle\mu\rangle\) and \((v_2\wedge V)/\langle\mu\rangle\) intersect trivially. If the three zero cosets have representatives \(p_1,p_2,p_3\), the relation on offsets gives
\[
 (p_1+p_3)\wedge v_1=(p_2+p_3)\wedge v_2\bmod\mu .
\]
Both sides must vanish, so the three cosets coincide. Their union has four points, again a contradiction. This proves the claim.

It follows that the three coordinate derivative functions in each visible block, taken modulo the fixed line of functions generated by \(L\), span at most one dimension over \(\mathbb F_2\). Thus each visible block has one fixed output direction whenever its derivative on a feasible selector is nonzero. Since each nonzero difference of two points of \(A\) determines the unordered pair uniquely, a block uses the same edge whenever active. The selectors on which all blocks are active contribute at most \(2^m\) labels together. Each remaining selector contributes at most \(2^{m-1}\), because an inactive block is constant on that selector's feasible coset. There are at most twelve inhabited selectors by the pure selector constraint, giving total at most \(7\cdot2^m\).

The same conclusion for \(d=0\) and a pure selector constraint follows from the two-row version of the argument. Two independent derivative functions can be evaluated as dependent only on the union of the zero sets of the three nonzero linear combinations. Each zero set has at most two points. With at least eleven inhabited selectors this is impossible, so each block again has one fixed direction whenever active.

## Zero or one derivative equation without a pure selector constraint

If \(d=0\) and the kernel is zero there are no compatibility equations. A visible fiber on the affine domain needs \(m\) quadratic point indicators, so by the sign expansion its size is at least \(2^{10-m-3}\) when nonempty. For any \(m\) where this bound is below one the lower bound is automatic. Therefore the image has at most \(2^{m+3}\) labels.

If \(d=1\) and the kernel is zero there is one compatibility equation \(q\). Its derivative on \(J\) is zero on at most two selectors, so its total sign mean is at most \(1/8\). As each visible fiber now also fixes the one constraint, the same count gives at most \((1+1/8)2^{m+3}=9\cdot2^m\) labels. Both cases finish the five-block bound.

## Application to a five-AND presentation

Suppose a rank-eight presentation of \(A^5\) has a positively biased rank-two compatibility equation \(q\). Its zeros are the three affine cosets of the polar radical \(H\) of \(q\), and restriction to \(H\) has ordinary rank at most six by pivoting on \(q\), as in the preceding note. If its rank is at most four, the three image caps \(5\cdot2^5\) already suffice. If its rank is six with a fixed binary generic row, split each of those three cosets into two rank-four domains, which likewise gives \(30\cdot2^5\) labels in total.

Suppose the rank on \(H\) is six, with no fixed binary generic row, and its effective dimension is ten after removing its common radical \(K\). If \(K=0\), the local maps use these ten coordinates directly. The same local reduction works when \(K\ne0\) if the visible derivative along \(K\cap\ker L\) is zero on each of the three \(H\)-cosets, where \(L\) is the derivative of the compatibility equation vector along \(K\) on that coset. In that case the visible map descends to a quadratic map via a linear right inverse to \(L\), and its polar forms remain in the descended pencil.

For the contraction kind, the theorem gives local image at most 320. For the other kind from the rank-six structure theorem, every nonzero binary polar in the pencil has rank six. If no visible block has all four labels, the image size is at most \(3^5=243\). Otherwise pick the four indicator functions of the labels in a full block, say \(g_y\). For each \(y\) and each compatibility combination \(f\), the quadratic \(g_y+f\) is nonconstant on the feasible set, so its ambient sign mean is at most \(1/8\): if its polar is zero the nonconstant affine function has mean zero. On the feasible set, the average over \(y\) of the four sign means of \(g_y\) is \(1/2\), since just one indicator is one. Expand the feasibility indicator as the average of all compatibility signs. Dividing by the feasible density \(\delta\), the four conditional means are each at most \(1/(8\delta)\). Hence \(\delta\le1/4\) and the local affine domain of dimension ten contributes at most 256 labels. In all cases the three local images have size totaling at most \(960<4^5\). In particular this excludes effective dimension twelve whenever there is a positive rank-two compatibility quadratic whose polar radical has zero common radical for the restricted pencil, even with arbitrarily many other compatibility equations.

## Appendix A. Ordinary rank eight for four independent AND gates

**Theorem.** Let \(V\) be any finite-dimensional binary vector space, let \(S_0\subseteq V\) be the common zero set of any finite system of Boolean quadratic equations, and let \(\pi\) be linear with
\[
 \pi(S_0)=\{(x,y,xy):x,y\in\mathbb F_2\}^4.
\]
The ordinary generic rank of the pencil of alternating polar forms of the defining quadratics is at least eight. The bound is sharp, with no limit on the number of auxiliary coordinates or effective compatibility equations.

Ordinary generic rank is rank over the rational function field in the pencil coefficients. The proof uses the cited classifications of low-rank matrix spaces and an exhaustive local image calculation with independent replays. The finite calculation is included in full in Part I. The dimension and contraction results are proved in Part II.

## Assembly of the rank theorem

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Write the original source as \(V=T\oplus H\), where \(H\) is the common radical of all the defining polars. The equations at \(u+h\) take the form \(q(u)+Lh=0\) with \(L\) linear. The visible image of \(\ker L\) stabilizes \(A^4\) under translations. The four points of \(A\) are affinely independent, so each nonzero difference identifies one unordered pair and no nonzero translation can stabilize \(A\). Thus the visible image of \(\ker L\) is zero. The effective feasible domain \(S\subseteq T\) is defined by compatibility equations with values obtained by applying the annihilator of \(\operatorname{im}L\) to \(q\). A linear right inverse to \(L\) on its image, extended to the equation-value space, gives a quadratic visible map \(\Phi\) on \(T\) with \(\Phi(S)=A^4\). All these polar forms belong to the effective pencil.

Write \(n=\dim T\), \(c\) for the dimension of the compatibility equations, and \(\delta=|S|/2^n\). Suppose the ordinary rank is less than eight. Part I bounds the image of a rank-four pencil by \(5\cdot 2^4\), so the only remaining rank is six. The sign expansion proved in Part I shows that every nonempty visible fiber has size at least \(2^{n-c-7}\): there are \(c\) compatibility conditions and four affine point indicators, each composed with one visible block, and the half-rank is three. Summing over \(4^4\) distinct labels gives
\[
 \delta\ \ge\ 2^{1-c}.
\]
In particular \(c\ge2\), since a nonzero compatibility equation excludes at least one effective point.

Part II shows \(n\le10\). For \(n\le9\), surjectivity forces \(\delta\ge1/2\). If none of the nonzero compatibility equations has positive mean sign and polar rank two, each has mean sign at most \(1/4\). Expanding the indicator of \(S\) in the \(c\)-dimensional compatibility space yields
\[
 \delta\ \le\ 2^{-c}\bigl(1+(2^c-1)/4\bigr)\ \le\ 7/16 .
\]
This is incompatible with \(\delta\ge1/2\). Thus some compatibility equation has rank two and positive mean sign. Its zero set is the union of three affine cosets of its polar radical. By the first-order Schur argument in Part I the generic rank drops by at least two on that radical. The image on each coset is at most \(5\cdot16\); their union has at most \(240\) labels, short of \(256\). This excludes \(n\le9\).

If \(n=10\), Part II proves there is a binary six-dimensional commonly isotropic subspace \(J\), and the cross pencil on \(J\) consists of contractions of \(\bigwedge^2 (T/J)^*\) by its four-dimensional quotient. All sixteen \(J\)-cosets are inhabited by \(S\). For a compatibility quadratic \(f\), take its cross parameter \(v\in T/J\) under this description. On the selector coset \(x+J\), \(f\) is affine and its derivative on \(J\), after identifying \(J^*=\bigwedge^2(T/J)\), is \(\lambda+x\wedge v\) for a fixed \(\lambda\). If \(v\ne0\), the map \(x\mapsto x\wedge v\) has one-dimensional kernel, so the derivative is zero on at most two of the sixteen cosets. If \(v=0\) and the derivative is zero, \(f\) is constant on every coset, hence vanishes identically because each coset is inhabited. Thus a nonzero \(f\) has sign mean at most \(1/8\): an affine restriction of nonzero derivative has mean zero, and each of the at most two constant cosets contributes at most \(1/16\). Consequently
\[
 \tfrac14\ \le\ \delta\ \le\ 2^{-c}\bigl(1+(2^c-1)/8\bigr),
\]
where the lower bound follows from 256 visible labels. This inequality gives \(2^c\le7\), so \(c\le2\). But the upper bound multiplied by \(2^c\) is then strictly less than two, contradicting the fiber divisor bound \(2^c\delta\ge2\). This excludes \(n=10\) and proves the theorem.

For sharpness, use the four defining equations \(z_i+x_iy_i=0\) on twelve bits and project to all twelve bits. The generic alternating matrix has four disjoint nonsingular two-dimensional blocks on the pairs \(x_i,y_i\), and its rank is eight.

## Part I. A rank-four image bound and four-AND rank-six exclusions

Work over \(\mathbb F_2\). Write \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Let \(S\) be a simultaneous zero set of Boolean quadratics on an affine space, and let \(\Phi\) be a quadratic map whose image on \(S\) lies in \(A^m\). Include the polars of the constraints and all coordinates of \(\Phi\) in the combined pencil. Its ordinary rank is the rank of a generic linear combination over the rational function field in its coefficients.

**Theorem.** A combined pencil of ordinary rank at most four has \(|\Phi(S)|\le5\cdot2^m\). Consequently a Boolean quadratic system projecting linearly onto four independent AND gates has ordinary rank at least eight whenever its effective compatibility constraints contain a rank-two quadratic with positive sign mean. This allows arbitrarily many other compatibility constraints and auxiliary variables.

## Preliminaries

On an \(n\)-dimensional affine domain a quadratic \(q\) of polar rank \(2s\) has sign mean \(\beta(q)=0\) or \(\pm2^{-s}\). Indeed, square the mean and use a translation by \(v\) for one summation variable. The inner linear character average vanishes unless \(v\) lies in the polar radical. On that radical, \(q(v)+q(0)\) is linear, so the remaining sum is zero or \(2^{n-2s}\) before normalizing by \(2^n\). In the nonzero case \(q(v+x)=q(x)\) for all \(v\) in the radical. In particular, a positively biased rank-two quadratic is the indicator of one of the four cosets of its polar radical and is a product of two affine bits.

If a quadratic system has \(d\) independent constraints and all combinations have polar rank at most \(2s\), expand its zero indicator as the mean of all sign functions. Every nonempty zero set has size at least \(2^{n-d-s}\). This follows by divisibility when the exponent is nonnegative and by integrality otherwise. A visible fiber on \(S\) requires one more constraint per visible block, since an indicator of a point of \(A\) is the restriction of an affine function on the three visible coordinates. In particular, if the constraint span has dimension \(c\) and has no positively biased nonzero function, \(|S|\le 2^{n-c}\) and \(|\Phi(S)|\le 2^{m+s}\).

An affine subset of \(A^m\) has at most \(2^m\) points. Indeed, the four points of \(A\) are affinely independent. Also, any nonzero difference between two points of \(A\) determines the unordered pair uniquely. Consequently, whenever affine images of several slices all have the same fixed direction, every visible block on which that direction is nonzero uses the same fixed pair in all inhabited slices.

More generally, let \(D\) be a subspace in the common radical of the combined pencil. Along \(D\), the constraints and the output have fixed linear derivatives, independent of the base point. In a feasible \(D\)-coset the feasible points are an affine translate of the kernel of the constraint derivative. Hence all inhabited cosets have visible images with one fixed direction \(E\). If \(h\) of the \(m\) blocks have zero projection of \(E\) and at most \(N\) cosets are inhabited, the number of visible values is at most
\[
  2^{m-h}\min(N,4^h).
\]
For the inactive blocks, membership in \(A^h\) and the constancy on each coset give the two bounds in the minimum.

A rank-two pencil either has a common linear factor in its nonzero alternating forms or is supported on a fixed three-dimensional covector space. Indeed, each nonzero polar is a decomposable alternating product. Its support plane meets the support plane of every other polar, because two disjoint supports give a sum of rank four. If two distinct planes intersect in a line, and a third omits that line, then the three lie in the same three-space. A fourth plane outside that three-space could meet the first two only in their common line and would miss the third. In the common-factor case the two cosets of the annihilator hyperplane are affine domains for all equations and the output, so \(|\Phi(S)|\le 2^{m+1}\). In the three-space case the common radical has codimension at most three, and the preceding bound with \(N=8\) gives the same result. A rank-zero pencil gives \(|\Phi(S)|\le 2^m\).

Two elementary rank facts will be used. First, if the pencil contains a polar \(M\) of rank \(2d\), its restriction to the radical of \(M\) has ordinary rank at most \(R-2d\), where \(R\) is the full ordinary rank. Take a generic pencil element \(B\) and form \(M+tB\) with independent \(t\). Pivot on the nonsingular principal block of \(M\). The first-order term of the Schur complement is \(tB\) restricted to the radical. Any nonzero minor there gives a corresponding nonzero leading term. Second, if \(W\) is commonly isotropic and \(V=U\oplus W\), let \(X:W\to U^*\) be the generic cross block. Its rank is at most \(R/2\), since \(d\) independent cross-pairings yield an alternating nonsingular principal block of size \(2d\). If a fixed subspace \(W_0\subset W\) maps into a fixed \(d\)-space \(D_0\subset U^*\) and the generic image of \(W_0\) spans \(D_0\), then the restriction to \(\operatorname{ann}(D_0)\oplus W\) has rank at most \(R-2d\). Indeed \(W_0\) is in the radical of the restriction and its independent cross-pairings with the omitted \(d\) directions add \(2d\) to the rank.

We use the classification of binary linear spaces of rectangular matrices of upper rank two. Its alternatives are fixed image dimension at most two, fixed common kernel codimension at most two, a compression \(X=e\otimes\alpha+f\otimes\ell\) with \(e,\ell\) fixed, or a reduced exceptional space supported on three rows and three columns. Of the primitive exceptions, only the full alternating \(3\times3\) space has generic rank at most two. In a primitive subspace of the trace-zero triangular exception, the diagonal parameters \(a,b\) are independent and the generic determinant is \(ab(a+b)\). The other two nonalternating exceptions have nonzero generic determinants, directly from the displayed matrices in the source. For rank-one matrix spaces the elementary alternatives are fixed image line or fixed functional line. For that assertion, two rank-one matrices with independent image lines must have the same row line, as otherwise their sum has rank two. Comparing any other matrix with those two forces this row line throughout. [De Séguins Pazzis, Theorem 3.5 and Notation 1](https://arxiv.org/abs/1405.1575)

## A positively biased rank-four constraint

Let \(q\) have rank four and positive sign mean. Its radical \(H\) is commonly isotropic by the rank drop, and \(q\) descends to the four-dimensional complement \(U\). It has ten zero values there. With \(M=B_q\), the Schur complement in \(M+tB\) vanishes. Its quadratic term in \(t\) is \(X^{\mathsf T}M^{-1}X\), where \(X:H\to U^*\) is the generic cross block and \(M^{-1}\) is restricted to \(U^*\). Thus the generic cross image is symplectically isotropic and has dimension at most two.

When the dimension of the cross domain is at most two, the common-kernel alternative below is immediate. In the other cases the rectangular classification gives either a fixed proper span \(I\subset U^*\) of all cross images or a common kernel of codimension at most two in \(H\). In the exceptional cases the common image has dimension at most three. In the compression case, use \(H_0=\ker\ell\). If \(X(H_0)\) is generically zero, this is a common kernel of codimension one. Otherwise \(e\) belongs to the generic cross image. Isotropy puts the whole generic image, and hence all coefficient images, in the fixed symplectic orthogonal hyperplane of \(e\). This proves the two alternatives. The common-kernel case has a common polar radical of codimension at most six. There are at most \(40\) inhabited cosets, since \(q\) has zero fraction \(5/8\). The fixed-direction bound gives at most \(5\cdot2^m\).

If \(\dim I=3\), the induced symplectic form on \(I\) has a one-dimensional radical line. Modulo that line the cross matrices have rank at most one. Their images cannot all be in a fixed line, since the full images span \(I\). Hence there is a fixed hyperplane in \(H\) whose generic image lies in the radical line. Either it is a common kernel or its image is generically the entire radical line. In the latter case the second rank fact gives a hyperplane restriction of rank at most two. Its two affine cosets have combined image at most \(2\cdot2^{m+1}\).

If \(\dim I\le2\), put \(F=\operatorname{ann}(I)\subset U\). If \(\dim F=2\) and \(F\) is symplectic, \(I\) is also symplectic for \(M^{-1}\). The generic cross rank is then at most one, so either \(\dim I\le1\) or there is a common kernel of codimension one. Otherwise \(F\) contains a two-dimensional isotropic subspace for \(q\). Write \(P\) for such a subspace. On each of the four \(P\)-cosets in \(U\), \(q\) is affine. The number of feasible selector points is therefore \(0,2,\) or \(4\) before any other constraints. Two points lift to one affine domain with zero restricted pencil, while four points lift to an affine domain of rank at most two, since all cross terms from \(P\) to \(H\) vanish. The image bound in either case is at most \(2^m\) times half the selector count. Summing over the ten selector points gives \(5\cdot2^m\).

## A positively biased rank-two constraint

Choose affine coordinates \(a,b\) with \(q=ab\) and let \(H\) be its radical. The restricted pencil on \(H\) has rank at most two. If it has a common covector factor there, choose a commonly isotropic \(W\subseteq H\) of codimension one in \(H\). If the restriction is zero, use \(W=H\). Thus the dimension of a complement \(U\) to \(W\) is at most three. With cross block \(X:W\to U^*\), apply the second rank fact and the rectangular classification. If \(\dim W\le 2\), whole polar support has dimension at most five and no classification is needed.

If the cross images have proper span in \(U^*\), a nonzero direction \(u\in U\) crosses trivially with \(W\). When \(\dim U=3\), the six \(q=0\) selector points contain at least two disjoint \(u\)-lines. To see this, a direction with nonzero \((a,b)\)-component occurs between two of the three allowed pairs, each with two values of the third coordinate. A direction with zero \((a,b)\)-component occurs at each allowed pair. Their lifts and the remaining single selector lifts are at most four affine domains with zero pencil. When \(\dim U=2\) there are just three selectors, which also gives the required bound. A common cross kernel of codimension at most two gives whole common polar support of dimension at most five. At most \(24\) cosets are inhabited since \(q\) has zero fraction \(3/4\). The fixed-direction bound gives \(4\cdot2^m\). In a compression \(X=e\otimes\alpha+f\otimes\ell\), either \(\ker\ell\) is common cross kernel or its generic image spans the line of \(e\). The latter gives a hyperplane restriction of rank at most two and image at most \(4\cdot2^m\). The same arguments cover cross rank at most one by the rank-one alternatives. In the remaining case the reduced cross pencil is the alternating \(3\times3\) space and whole common polar support has dimension at most six. Any invertible change on the three selector coordinates preserves this normal form by a matching change on the three free coordinates, using congruence of alternating matrices. Therefore we may keep \(q=ab\).

It remains to consider the case where the pencil on \(H\) has no common factor. Its support is then a fixed three-space, and its restriction on a three-dimensional complement of the common radical \(J\subset H\) is the full alternating pencil. Work over the parameter field and denote by \(k=(k_1,k_2,k_3)\) the generic kernel vector on this complement. Its components are independent linear forms in the parameters. Pivoting the rank-two block on this complement leaves rank at most two, so the cross rows from \(a,b\) into the remaining radical \(\langle k\rangle+J\) have joint rank at most one.

If the cross rows on \(J\) vanish altogether, the full common polar support has dimension at most five. If their images on \(J\) span a fixed line in the selector dual space, there is one fixed nonzero selector direction whose cross row vanishes on \(J\). The joint rank-one property and the other nonzero row on \(J\) force that direction to pair trivially with \(\langle k\rangle+J\). The hyperplane adding only this selector direction to \(H\) has rank at most two. The remaining possibility by the rank-one classification gives a common kernel of codimension one in \(J\). Remove that common radical temporarily. Write \(t\) for the one remaining coordinate from \(J\), so the effective support has dimension six. Write \(l_1,l_2\) for the two cross coefficients with \(t\) and \(R_1,R_2\) for the cross rows with the three-space. The coefficient image on \(J\) spans the full selector dual plane, so \(l_1,l_2\) are independent. The generic rank-one conclusion says
\[
 l_2(R_1 k)+l_1(R_2 k)=0.
\]
In the polynomial ring, the two independent linear forms are coprime. It follows that \(R_i k=l_i d\) for a single homogeneous linear form \(d\).

If \(d\) lies in the span of \(k_i\), a linear change of \(t\) by a function on the three-space makes \(R_i k=0\). Any row with linear entries satisfying this identity has the form \(k^{\mathsf T}C\) for a constant alternating \(3\times 3\) matrix \(C\), by comparison of monomials in the independent \(k_i\) and the other parameter coordinates. Such a row is also the pairing of a fixed three-space vector with the generic alternating form on that three-space. Thus adding a fixed three-space vector to each selector direction kills both rows. The full pencil is supported on two disjoint alternating three-spaces, with \(q=ab\) in the first.

Otherwise evaluation modulo \((k_1,k_2,k_3)\) shows that \(l_i\) are in the span of the \(k_i\). Choose the three-space basis with \(k_1=l_1,k_2=l_2\). Denote its coordinates by \(x,y,z\). Subtracting \(d\) times the first and second coordinate rows, respectively, reduces \(R_i k=l_i d\) to the zero identity just handled. After the same fixed adjustments, the remaining pencil is generated by the polars of
\[
 ab,\qquad yz+at,\qquad zx+bt,\qquad xy,\qquad ax+by.
\]
Thus every case still to be bounded is supported on one of three explicit six-coordinate models: alternating cross, disjoint alternating three-spaces, and the displayed mixed model.

## Output bounds in six-coordinate support

Split off a common polar radical \(D\), retaining six coordinates and equations with \(q=ab\) among them. Let \(L\) be the fixed constraint derivative along \(D\). Applying the annihilator of \(\operatorname{im} L\) to the constraints gives effective compatibility on the six coordinates, including \(q\). Choosing a linear right inverse for \(L\) on its image and extending it linearly gives a quadratic representative of the output on each inhabited \(D\)-coset. Its polars are linear combinations of the original polars, so remain in the stated model. Directions along \(D\) act through the fixed derivative of \(\Phi\) on \(\ker L\). The fixed-direction bound with \(N=48\) gives \(|\Phi(S)|\le 5\cdot2^m\) except possibly when exactly three blocks are inactive. Only these three blocks then need consideration, since the other blocks each use a fixed pair.

Suppose there is another independent effective compatibility equation \(f\) in addition to \(q\). Its restriction to the three allowed \((a,b)\)-cosets has the same quadratic part in the four free variables on each. If that polar is nonzero, \(f=1\) on at least four points of each coset by the sign formula. Otherwise its restrictions are affine. If every restriction vanished identically, coefficient comparison at the three \((a,b)\)-points gives \(f\in\langle ab\rangle\). Thus at least one restriction is a nonzero affine function, and excludes at least eight points. In either case at most \(40\) feasible six-coordinate points remain. This suffices for the three inactive blocks.

When only \(q=ab\) is imposed, the three-block map is defined on the entire 48-point set. For such a domain, a single output block induces a partition of those points by its labels in \(A\). A common refinement of any three single-block partitions with at least two of them having at most three cells, or any one having at most two, has at most 36 cells. It suffices to bound refinements of two distinct four-cell partitions and one partition of three or four cells. Repeating a four-cell partition gives at most 16 cells.

The following exhaustive finite lemma checks the three six-coordinate cases. It works directly with Boolean functions on the 48 feasible inputs and verifies the count rather than sampling partitions. A scalar function from the model is a linear combination of the listed quadratics and all affine polynomials. Represent its truth table by a mask. For a block with coordinate truth tables \(x,y,z\), the condition of being in \(A\) is exactly \(z=x\mathbin{\&}y\). Thus to list all its partitions, it suffices to take each pair \(x,y\) in the scalar function space for which \(x\mathbin{\&}y\) also lies there. The cells corresponding to input pairs \(11,10,01,00\) are respectively \(z,x+z,y+z,1+x+y+z\), with addition as XOR. The common refinement is given by nonempty intersections of cells. The table records all four-cell partitions and the number of triples exceeding 40 cells after omitting repetitions and using the product bound above.

| Six-coordinate pencil | Four-cell partitions | Refinements exceeding 40 cells |
| --- | ---: | ---: |
| Alternating cross | 185 | 0 |
| Disjoint alternating three-spaces | 170 | 0 |
| Mixed | 2 | 0 |

Here is a standalone verification of every entry. Integers in each mask use the increasing binary order of the source vectors, with coordinates indexed from zero. The names \((a,b,t,x,y,z)\) are used for the six coordinates; in the alternating cross case \((a,b,t)\) is the selector triple.
```python
from itertools import combinations, combinations_with_replacement

inputs = [v for v in range(64) if v & 3 != 3]
whole = (1 << len(inputs)) - 1
variables = [
    sum(((v >> j) & 1) << i for i, v in enumerate(inputs))
    for j in range(6)
]
a, b, t, x, y, z = variables

models = [
    (
        (a & b, a & t, b & t,
         (a & y) ^ (b & x), (a & z) ^ (t & x), (b & z) ^ (t & y)),
        185,
    ),
    ((a & b, a & t, b & t, x & y, x & z, y & z), 170),
    ((a & b, (y & z) ^ (a & t), (z & x) ^ (b & t),
      x & y, (a & x) ^ (b & y)), 2),
]

for quadratics, expected_four in models:
    space = {0}
    for generator in [whole, *variables, *quadratics]:
        space |= {mask ^ generator for mask in space}

    partitions = set()
    for left, right in combinations_with_replacement(sorted(space), 2):
        product = left & right
        if product not in space:
            continue
        cells = (product, left ^ product, right ^ product,
                 whole ^ left ^ right ^ product)
        partition = tuple(sorted(cell for cell in cells if cell))
        if len(partition) >= 3:
            partitions.add(partition)
    four = sorted(partition for partition in partitions if len(partition) == 4)
    assert len(four) == expected_four

    for left, right in combinations(four, 2):
        joined = tuple(a & b for a in left for b in right if a & b)
        if len(joined) * 4 <= 40:
            continue
        for third in partitions:
            if len(joined) * len(third) <= 40:
                continue
            assert sum(bool(a & b) for a in joined for b in third) <= 40
    print(expected_four)

```

Thus the three inactive blocks have at most 40 outputs, giving the general \(5\cdot2^m\) bound. The case with no positively biased constraint was already covered by sign counting.

## Application to the original projected AND problem

For a system of quadratic equations with linear projection onto \(A^m\), decompose the original source into an effective complement and the common radical \(D\) of the original equation polars. The equations have the form \(q(u)+Lw=0\), with \(w\in D\) and \(L\) linear. The visible image of \(\ker L\) stabilizes \(A^m\) by translation, so is zero by affine independence of \(A\). Each feasible complement coordinate therefore has a unique visible label. Applying a linear right inverse of \(L\) gives a quadratic representative map for that label, with its polars and the effective compatibility polars all in the restricted original pencil.

Now assume \(m=4\) and ordinary rank at most six. If a positively biased rank-two compatibility quadratic exists, its zero set is three cosets of its polar radical. On each coset the rank drops by two, so the rank-four image bound applies to the restricted constraints and visible map. Their union has at most \(3\cdot5\cdot16=240\) values, below the required 256. This proves the ordinary rank bound eight in the stated regime. In particular it applies to either normal form \((ab,uv)\) or \((ab,uv+aw)\), since both contain \(ab\).

## Part II. A ten-dimensional reduction for ordinary rank six

Work over \(\mathbb F_2\), and let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). A quadratic presentation of \(A^4\) means a common zero set of binary quadratics whose linear projection is exactly \(A^4\). Its polar pencil is the linear space of alternating forms obtained from the defining quadratics. Ordinary rank is the rank of a generic pencil matrix over the rational function field in its coefficients. Effective dimension is the codimension of the common radical of the pencil.

**Theorem.** Every quadratic presentation of \(A^4\) of ordinary rank six has effective dimension at most ten. Consequently, every such presentation of effective dimension at least eleven has ordinary rank at least eight. There is no bound on the number of defining equations or auxiliary coordinates.

**Proof.** We first give the two ingredients used to connect the quadratic presentation to an alternating pencil.

Choose a complement to the common radical. In these effective coordinates \(x\), the original equation vector has the form \(q(x)+Lh\), where \(h\) ranges through the common radical and \(L\) is linear. Write \(S\) for the set of \(x\) for which \(q(x)\) belongs to the image of \(L\). The image of \(\ker L\) under visible projection is a translation stabilizer of \(A^4\), hence zero. In fact the four elements of \(A\) are affinely independent, so the difference of two distinct points determines the unordered pair uniquely. A linear right inverse of \(L\) on its image, extended to the equation-value space, therefore defines a quadratic map \(\Phi\) from the complement with \(\Phi(S)=A^4\). The polars of its coordinate functions and of the compatibility equations defining \(S\) belong to the effective pencil.

The second ingredient is that a binary hyperplane on which the effective pencil has ordinary rank at most four excludes rank six for any presentation of \(A^4\). We give the image bound underlying this step. Let \(S'\) be a common zero set of quadratics on an affine \(N\)-space, let \(\Psi(S')\subseteq A^m\), and suppose the combined polar pencil of the equations and quadratic map has ordinary rank at most \(2r\). A visible fiber uses one more quadratic equality per block: compose \(\Psi\) with the affine function that restricts on \(A\) to the desired point indicator. If \(c\) is the dimension of the equations, each nonempty fiber has size at least \(2^{N-c-m-r}\). To see this, a quadratic of polar rank \(2s\) has sign sum \(0\) or \(\pm2^{N-s}\), by squaring the sum and summing first over translations. Only the polar radical survives, where the normalized quadratic is linear. Expanding the indicators of \(c+m\) equations then gives divisibility by \(2^{N-c-m-r}\) when that exponent is nonnegative. For a negative exponent the same expression is a lower bound.

A combined rank-two pencil has image size at most \(2^{m+1}\), even with compatibility equations. Its nonzero polar supports are pairwise intersecting two-dimensional covector spaces. They either share a fixed line, or lie in a fixed three-dimensional space. Indeed, if two supports meet in a line omitted by a third, the third is spanned by its intersections with both, and any further support outside their three-space could meet both first supports only in the omitted line. In the common-line case, restrict to its two affine level sets. The equations and outputs are affine on each, and an affine subset of \(A^m\) has size at most \(2^m\). In the fixed-three-space case, the annihilator of that space is in the common radical. On each inhabited coset the visible affine image has the same direction \(E\), since both the compatibility and output derivatives along the common radical are fixed. Each block with nonzero projection of \(E\) must use the same edge of \(A\) on every inhabited coset, by uniqueness of the difference. If \(j\) blocks have zero projection of \(E\), at most \(2^{m-j}\min(8,4^j)\le 2^{m+1}\) labels are possible.

A combined rank-four pencil has image size at most \(7\cdot2^m\). If all nonzero compatibility equations have nonpositive sign mean, its feasible density is at most \(2^{-c}\), so the fiber lower bound gives at most \(2^{m+2}\). A positive-mean rank-two compatibility equation has three feasible cosets of its polar radical. Restriction to that radical lowers ordinary rank by at least two by the Schur complement calculation given below. The rank-two bound on each coset gives at most \(3\cdot2^{m+1}\). There remains a positive-mean rank-four compatibility equation with polar \(M\). Its radical \(J\) is isotropic for the combined pencil by the same calculation. The cross matrix from \(J\) into the dual of a four-dimensional complement has generic isotropic image for the inverse form of \(M\), so has ordinary rank at most two. The binary upper-rank-two classification shows that either its collective image is proper or its common kernel has codimension at most two. To check this consequence, the compression spaces either already have one of those properties, or have matrices of form \(e\otimes\alpha+f\otimes\ell\) with \(e,\ell\) fixed. The latter case has common kernel of codimension at most one if every \(\alpha\) is a multiple of \(\ell\). Otherwise the generic image contains \(e\), so isotropy puts all images in the fixed hyperplane perpendicular to \(e\). The exceptional spaces all have collective image of dimension at most three. Rank one follows from the elementary outer-product criterion, and a domain of dimension at most two already gives the kernel case. [De Séguins Pazzis, Theorem 3.5](https://arxiv.org/abs/1405.1575)

In the proper image case, some nonzero complement direction is orthogonal to all cross pairings. The positive-mean rank-four compatibility equation has ten zero points on this four-dimensional complement. For any nonzero direction \(v\), six of these points are paired with another zero in direction \(v\): expand the two zero indicators and use that the derivative is a nonconstant affine function. The zeros therefore partition into three such affine lines and four singletons. On their seven lifts the polars all vanish, giving the bound \(7\cdot2^m\). In the common-kernel case that kernel lies in the common radical of the full pencil and has codimension at most six. At most \(40\) of its cosets satisfy the rank-four compatibility equation, whose zero fraction is \(5/8\). The fixed-direction count used in the rank-two case gives \(2^{m-j}\min(40,4^j)\le 5\cdot 2^m\). Applying the rank-four bound on the two cosets of a binary hyperplane gives at most \(14\cdot2^4=224\) labels, less than \(256\). Applying it on the whole source also excludes ordinary rank at most four.

We now prove the dimension bound for rank six. The operator-space argument uses a zero common radical and the absence of a nonzero fixed binary covector in the generic row space. These conditions will also suffice for the matrix-structure statements used in Part III. Extend scalars to an algebraic closure \(k\) of \(\mathbb F_2\) and pick a rank-six matrix \(Q\) from the pencil, possible over the infinite field \(k\). Write the effective space as \(U\oplus H\), with \(H=\operatorname{rad}(Q)\) and \(\dim U=6\). For an independent generic matrix \(B\) the Schur complement of the nonsingular \(U\)-block in \(Q+tB\) must vanish, since the rank is at most six. Its coefficient of \(t\) is \(B|_H\), so \(H\) is isotropic for the full pencil. For the generic cross map \(X\colon H\to U^*\) its coefficient of \(t^2\) is \(X^{\mathsf T}Q_U^{-1}X\). Consequently the image of \(X\) is isotropic in the symplectic six-space \(U^*\), and \(\operatorname{rank}X\le 3\). The common kernel of the cross maps is zero because a vector in that kernel would lie in the common radical of the effective pencil.

No nonzero fixed \(k\)-vector belongs to the image of the generic \(X\). Indeed, its extension by zero on \(H\) would belong to the generic row space of \(B\): the rows obtained by pairing vectors of \(H\) with \(B\) give exactly the cross image. The condition that a fixed covector lies in the generic full row space is specified by augmenting the generic binary-coefficient matrix by a row and requiring all seven-row minors to vanish. Coefficient comparison in the generic parameters gives homogeneous linear equations over \(\mathbb F_2\) on the fixed row. Existence of a nonzero solution over \(k\) therefore implies a nonzero binary solution. Its kernel is a binary hyperplane containing the generic radical of \(B\), so has restricted rank four. To see the rank drop, pass to the symplectic quotient of \(B\). The hyperplane becomes the orthogonal hyperplane of a nonzero vector, and its restricted radical has dimension one. This contradicts the image bound.

We use two facts about operator spaces over \(k\). A reduced space has zero common kernel and collective image equal to its target. A reduced space is primitive when its upper rank drops neither by restricting its domain to a hyperplane nor by quotienting its target by a line. For the upper-rank-two primitive classification, the largest field size avoids the exceptional binary spaces, and the sole primitive type is the three-dimensional alternating matrix space on a three-dimensional domain. For upper rank three over \(k\), the primitive space or its transpose has the form \(h\mapsto\varphi(v\wedge h)\), where \(v\) varies through a four-dimensional space and \(\varphi\) is a fixed surjection from its second exterior power to the target. [De Séguins Pazzis, Local linear dependence seen through duality II, Theorems 5.5 and 5.8](https://arxiv.org/abs/1306.5722)

Consider first any generic rectangular pencil of rank at most two with zero common kernel and no nonzero fixed vector in its generic image. Reducing the target to the collective image preserves both properties. Rank one forces domain dimension at most one: two nonzero rank-one matrices of incompatible row and column directions would sum to rank two, so either there is a fixed image line or all matrices vanish on one fixed hyperplane. If rank two drops upon restricting to a hyperplane, the restricted pencil still has no common kernel and no fixed generic image, so that hyperplane has dimension at most one. If no such drop occurs, quotient by a fixed target line also cannot lower generic rank, by the condition on fixed vectors. The rank-two primitive classification gives domain dimension three. Thus in all cases the domain has dimension at most three.

It follows that when \(\operatorname{rank}X\le 2\), \(\dim H\le 3\), and when \(\operatorname{rank}X=3\) drops on a domain hyperplane, \(\dim H\le4\). Otherwise, reduce the target to the collective image of the cross maps. The resulting rank-three pencil is primitive, so Atkinson's classification applies. If it is of alternating kind, its domain has dimension four. In the transpose case the reduced target has dimension four. Its fixed annihilator \(R_0\subset U\) has dimension two. The generic selector kernel \(\ker(X^{\mathsf T})\) contains \(R_0\), and modulo \(R_0\) is the line of the generic operator's parameter \(v\) in the four-dimensional source of the alternating-kind transpose. Indeed the generic rank is three and the alternating map kills \(v\). These generic lines span \(U/R_0\).

In the transpose case, the cross rank is three, so it already contributes six to the full rank. The selector block of \(B\) must vanish on \(\ker(X^{\mathsf T})\). To check this, pair three independent selector directions with three directions of \(H\) and eliminate that alternating principal block. The selector directions in \(\ker(X^{\mathsf T})\) are orthogonal to the pivot directions in \(H\), so elimination preserves their mutual pairings. Now add an independent multiple of \(Q\) to \(B\). The cross map is unchanged, so \(Q_U\) must itself vanish on \(\ker(X^{\mathsf T})\). Each element of \(R_0\) then pairs trivially with \(R_0\) and the generic line modulo \(R_0\). Since those lines span the quotient, this would give a nonzero radical for the nonsingular \(Q_U\). Thus the transpose case is impossible. We have proved \(\dim H\le4\) and the effective dimension bound \(\dim U+\dim H\le10\).

## Structure at effective dimension ten

**Theorem.** In any ordinary-rank-six quadratic presentation of \(A^4\) with effective dimension ten, there is a unique binary six-dimensional subspace \(J\) isotropic for all pencil forms. If \(V\) denotes the four-dimensional quotient, there is a binary identification \(J=\bigwedge^2 V^*\) under which the space of cross maps consists of all contractions by \(v\in V\). All sixteen binary \(J\)-cosets are inhabited. Their visible images partition \(A^4\) into sixteen Cartesian products of four two-point edges.

**Proof.** Keep \(Q,U,H,X,k\) from the first theorem. Now \(\dim H=4\). If \(X\) is primitive, the preceding proof shows it has alternating kind. Thus \(X(v)(h)=\varphi(v\wedge h)\) for a linear map \(\varphi\) from \(\bigwedge^2 H\) to \(U^*\). Pull back the inverse form \(Q_U^{-1}\) under \(\varphi\). Its value on \((v\wedge h,v\wedge k_1)\) is zero by isotropy. The multilinear four-slot form
\[
 (a,b,c,d)\ \longmapsto\ Q_U^{-1}\bigl(\varphi(a\wedge b),\varphi(c\wedge d)\bigr)
\]
is therefore alternating: it vanishes when two adjacent slots in a pair agree by the wedge, and when one slot from each pair agrees by the stated isotropy. It is a scalar times the four-dimensional volume form. If that scalar is zero, the collective cross image is isotropic, with dimension at most three. Generic rank three would then make its generic image fixed, which has already been excluded. Otherwise the volume pairing is nondegenerate on \(\bigwedge^2 H\), as is seen by pairing complementary two-subsets of a basis, so \(\varphi\) is an isomorphism.

For any nonzero \(v\), wedge with \(v\) now has rank three, giving rank six of the full alternating matrix by its cross block. If a pencil element has zero cross block, its \(U\)-block vanishes on every selector kernel of \(X(v)^{\mathsf T}\), by adding an independent multiple of that pencil element to the generic form. The symplectic identification \(Q_U^{-1}\) takes the Lagrangian cross image to its annihilator in \(U\). Therefore, after transport to \(\bigwedge^2 H\), the \(U\)-block of such a pencil element again gives an alternating four-slot form by the same argument. It is a scalar multiple of the volume pairing and hence of \(Q_U\) after transporting back. We conclude that every nonzero full pencil matrix over \(k\) has rank six.

This constant rank conclusion contradicts the existence of the presentation. Let \(c\) be the dimension of the effective compatibility equations and \(\delta\) the feasible density. For one fixed visible block, let \(f_y\) be its four quadratic point indicators, obtained from affine functions on \(A\) as before. For every \(y\) and compatibility equation \(q\), the polynomial \(f_y+q\) is nonconstant on \(S\) by surjectivity. Its sign mean is at most \(1/8\), since it has rank six when its polar is nonzero and mean zero when affine. The conditional sign means of the \(f_y\) on \(S\) average to \(1/2\). Expanding the compatibility zero indicators gives \(\delta\le 1/4\). Surjectivity in dimension ten gives \(\delta\ge 1/4\), so equality holds and \(\Phi|_S\) is bijective. Also no nonzero compatibility function is constant, and each has sign mean at most \(1/8\). Thus
\[
 \tfrac14\le 2^{-c}\bigl(1+(2^c-1)/8\bigr),
\]
which forces \(c\le2\). The sign sum on \(S\) of the sum of the four visible products is exactly \(2^4\) by bijectivity, because each block contributes three positive signs and one negative sign. Its expansion over the \(c\) compatibility equations is divisible by \(2^{10-3-c}\) since each scalar term has rank at most six. The exponent is at least five, a contradiction.

It remains that \(X\) has ordinary rank three and restricts to rank two on a three-dimensional hyperplane \(D\subset H\). The reduced restriction \(X|_D\) has zero common kernel and no fixed generic image vector. Its rank cannot drop on a further hyperplane since that would be a two-dimensional rank-one space with these same two properties. Its target cannot be quotiented by a line to drop rank by the condition on fixed vectors, so it is primitive. The rank-two classification identifies it with the alternating three-dimensional operator space. In particular, its collective image \(E_0\) has dimension three and, after choosing bases, \(X|_D\) is the map \(h\mapsto v\wedge h\), where \(v\) ranges over the three-dimensional \(D\), and \(E_0=\bigwedge^2 D\). The subspace \(E_0\) is isotropic for \(Q_U^{-1}\). Every two nonzero bivectors in dimension three are decomposable and their support planes meet in a line, making them elements of \(v\wedge D\) for a common \(v\). The latter spaces are isotropic for all \(v\).

Take \(h_0\) complementary to \(D\) in \(H\) and put \(U_0=\operatorname{ann}(E_0)\subset U\), a three-dimensional space. The pairing of \(X(h_0)\) against \(E_0\) under \(Q_U^{-1}\) is proportional, in volume coordinates \(E_0^*\simeq D\), to \(v\), since it annihilates \(v\wedge D\). Both this pairing and \(v\) are linear in the pencil coefficients. Hence the proportionality is by one fixed scalar: compare two independent values of the surjective parameter \(v\), and compare their translates by an element of its parameter kernel. The scalar is nonzero, since otherwise all cross images lie in the Lagrangian \(E_0\), making the generic cross image of rank three fixed. Via \(Q_U^{-1}(E_0)=U_0\), we may therefore use coordinates on \(U_0\) in which \(h_0\) pairs with \(U_0\) by the linear covector \(v\) after rescaling.

The generic form restricted to \(U_0\) vanishes on \(\ker v\), because that subspace lies in the selector kernel of \(X^{\mathsf T}\). In volume coordinates on \(U_0\), its alternating block is represented by a vector \(r\) linear in the coefficients. The vanishing says \(v\cdot r=0\). Comparing coefficients of the three independent entries of \(v\) and of the complementary parameters forces \(r=Mv\) for a fixed alternating three-by-three matrix \(M\). Every such \(M\) is the cross-product matrix for a fixed vector \(c\). Expanding determinants therefore shows that the \(U_0\)-block is the wedge of the fixed covector \(c^*\) with \(v\), where \(c^*\) is the associated coordinate row. On \(U_0+H\), the whole pencil is \((c^*+h_0^*)\wedge v\), with \(h_0^*\) one on \(h_0\) and zero on \(U_0+D\). Its restriction to the six-dimensional hyperplane \(J=\ker(c^*+h_0^*)\) of \(U_0+H\) vanishes.

A descent argument makes \(J\) binary and identifies its cross maps. For the cross space \(X'\) on \(J\) into the dual of the four-dimensional quotient, the common kernel is zero and its generic image has no fixed nonzero vector by the same arguments as for \(X\). Thus \(X'\) has ordinary rank three (the rank-two case has domain dimension at most three), and all domain hyperplanes retain rank three (otherwise the domain has dimension at most four). The collective target must have dimension four because dimension three would make the image fixed. The space is primitive, and only the transpose alternating-kind classification can apply to a six-dimensional domain. Since the domain has dimension six, the exterior-power map in that classification is invertible. Thus over \(k\) all cross maps of \(X'\) are contractions of \(J=\bigwedge^2 V^*\) by vectors in the quotient \(V\).

To prove that \(J\) is intrinsic, suppose \(J'\) is another common isotropic six-dimensional space, and its projection to \(V\) has dimension \(d\). Each \(h\in J\cap J'\), regarded as an alternating form on \(V\), vanishes when one argument lies in that projection: pair \(h\) with \(J'\) under every cross map and allow its parameter to run through \(V\). Therefore \(6-d=\dim(J\cap J')\le\binom{4-d}{2}\). This is impossible for \(d=1,2,3,4\), so \(J'=J\). Its reduced row-echelon matrix is invariant under Frobenius, hence has binary entries.

Let \(W\) be the binary space of cross maps of \(X'\), of dimension four. Over \(k\), the contraction description gives an isomorphism \(f_0\) from \(W\) to \(V\) such that \(X'(b)^{\mathsf T} f_0(b)=0\) for all \(b\in W\). This polynomial identity imposes homogeneous linear equations over \(\mathbb F_2\) on \(f_0\). Over \(k\) all solutions are scalar multiples of \(f_0\), since the generic kernel is its parameter line and a fixed linear transformation preserving every line is scalar. Thus a nonzero binary solution \(f\) exists and is an isomorphism. For each \(h\in J\), the bilinear form on \(W\) obtained by pairing \(X'(b)(h)\) with \(f(b')\) is alternating by the identity on the diagonal. This identification of \(J\) with all alternating forms on \(W\simeq V\) is injective by zero common kernel and surjective by dimension. This proves the contraction claim over \(\mathbb F_2\).

Finally the compatibility equations and visible map restrict to affine functions on each \(J\)-coset. Each visible image is affine, so has at most \(16\) elements of \(A^4\). There are sixteen cosets and the total image has \(256\) labels. Thus all bounds are attained and the images are pairwise disjoint. An affine subset attains \(16\) only if its four projections each have size two, and it is then their full Cartesian product. This proves the stated partition.

## Exclusion at effective dimension ten

**Theorem.** At effective dimension at least ten, every quadratic presentation of \(A^4\) has ordinary rank at least eight.

**Proof.** Only dimension ten remains by the first theorem. Suppose its rank is six, and use the binary \(J\) of the preceding theorem. Identify its quotient with the four-dimensional binary space \(V\). The effective compatibility space \(C\) has dimension \(c\). On the coset with selector \(x\in V\), the derivative along \(J\) of a compatibility function \(q\) is the covector
\[
 \lambda_x(q)=\lambda_0(q)+x\wedge v(q)\ \in\ \bigwedge^2V=J^*,
\]
where \(v(q)\) is its binary cross parameter. In fact the derivative is affine linear in the coset selector, with linear term given by the cross map just identified.

Each of the sixteen cosets has a feasible affine domain mapping onto sixteen labels. Its dimension must be at least four. Since the ambient coset has dimension six, \(\lambda_x\) has rank at most two on \(C\) for each \(x\). For every nonzero \(q\in C\), its derivative is zero on at most two cosets. If \(v(q)\ne0\), wedge with that vector has one-dimensional kernel, so the equation \(\lambda_x(q)=0\) has either zero or two solutions \(x\). If \(v(q)=0\), a zero derivative would make \(q\) constant on each coset. Every coset is inhabited, so these constants would all be zero and \(q\) would be the zero function.

Count pairs \((x,q)\) for which \(q\ne0\) and \(\lambda_x(q)=0\). If \(c\ge3\), the rank bound gives at least \(16(2^{c-2}-1)\) such pairs, and the per-equation bound gives at most \(2(2^c-1)\). The lower bound is strictly larger for \(c\ge3\), so \(c\le2\). Since any nonzero compatibility equation has zero derivative on at most two cosets, its mean sign is at most \(1/8\), by canceling the sign sum on the other cosets. The density of feasibility is at most \(2^{-c}(1+(2^c-1)/8)\). The fiber lower bound for rank six yields density at least \(2^{1-c}\) because there are \(256\) visible labels. These two inequalities contradict each other when \(c\le2\). Thus dimension ten is also excluded.

## Part III. A universal image bound for ordinary rank six

This is the image-counting consequence of the rank-four bound in Part I and the rank-six structure proof in Part II.

**Theorem.** Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Let \(S\) be the common zero set of any finite system of Boolean quadratic equations on an affine space, and let \(\Phi\) be a quadratic map with \(\Phi(S)\subseteq A^m\). If the ordinary generic rank of the combined polar pencil of the equations and the coordinates of \(\Phi\) is at most six, then
\[
  |\Phi(S)|\le 15\cdot 2^m.
\]
In particular, ordinary rank six cannot present four independent AND gates, with arbitrary auxiliary variables.

**Proof.** The rank-four bound gives the result directly when the rank is at most four, so suppose the generic rank is exactly six. Also assume \(S\ne\varnothing\).

First split off the common polar radical \(D\). The equation and output derivatives along \(D\) are linear and independent of the base point. Write \(L\) for the derivative of the equation vector along \(D\). On each inhabited \(D\)-coset the solutions form a translate of \(\ker L\), and their visible image has the same direction \(E\), the image of \(\ker L\) under the output derivative. When \(E\) projects nontrivially to a block, every inhabited coset uses the same edge of \(A\) in that block. Indeed, a nonzero difference determines its unordered pair in \(A\) uniquely. Let \(h\) be the number of remaining blocks. The image size is at most \(2^{m-h}\) times the image size on these \(h\) blocks. If \(h\le3\) this gives at most \(2^{m+h}\le8\cdot 2^m\). Suppose \(h\ge4\).

In a complement to \(D\), write \(n\) for the effective dimension. The feasible set in that complement is the zero set of the quadratic compatibility functions obtained by annihilating \(\operatorname{im}L\) in the equation-value space. A linear right inverse on \(\operatorname{im}L\), extended to the entire equation-value space, gives a quadratic map on the complement for the \(h\) remaining blocks. The value on each inhabited coset is well-defined because its direction \(E\) projects to zero on these blocks. The original combined polar pencil descends to the complement, retains ordinary rank six, and has zero common radical there. It contains the polars of the new constraints and of the \(h\)-block map. It therefore suffices to show that this map has at most \(15\cdot2^h\) labels.

If the rank-six generic row space of the effective pencil contains a nonzero fixed binary covector, its kernel is a hyperplane on which the ordinary rank drops to four. In the six-dimensional symplectic quotient of the generic form, that hyperplane is the perpendicular of a nonzero vector. The restriction has one-dimensional radical there and rank four. The two affine cosets give at most \(2\cdot5\cdot2^h=10\cdot2^h\) labels by Part I.

Otherwise apply the rank-only structure argument of Part II to this effective pencil. Its hypotheses are ordinary rank six, zero common radical, and absence of a fixed binary covector in the generic row space. It gives \(n\le 10\). At \(n=10\), its primitive case gives a pencil all of whose nonzero binary members have rank six. Its other case gives a common isotropic subspace \(J\) of dimension six, a four-dimensional quotient \(V\), and binary coordinates \(J=\bigwedge^2 V^*\) in which every cross map is contraction by some \(v\in V\). Here we use the matrix-structure statements before imposing surjectivity or deriving saturation of the \(J\)-cosets.

Let \(c\) be the dimension of the compatibility functions on the effective domain. The sign mean \(\beta(q)=\mathbb E(-1)^{q}\) of a Boolean quadratic of rank \(2s\) is zero or \(\pm2^{-s}\). Thus the feasible density \(\delta\) satisfies
\[
  2^c\delta=1+\sum_{q\ne 0}\beta(q),
\]
where the sum is over that compatibility space. No nonzero constant belongs to the compatibility space because the feasible set is nonempty. Any visible fiber has at least \(2^{n-c-h-3}\) points: expand the signs of its \(c\) compatibility conditions and one point-indicator condition per visible block, and every sign sum is divisible by \(2^{n-3}\) when that quantity is integral. If the displayed fiber bound is below one, it follows simply from nonemptiness. Write \(I\) for the number of visible labels. We have
\[
  I\le 2^{h+3}\left(1+\sum_{q\ne 0}\beta(q)\right)
  \quad\text{and}\quad
  I\le 2^n\delta .
\]

If \(n\le9\) and a compatibility equation has rank two and positive bias, its zero set is the union of three affine cosets of its polar radical. Restriction to that radical has ordinary rank at most four by the Schur-complement pivot on the rank-two form. The three cosets give at most \(3\cdot5\cdot2^h=15\cdot2^h\) labels. Otherwise all nonzero compatibility biases are at most \(1/4\). For \(c\le2\), the fiber bound gives
\[
  I \le 2^h(6+2^{c+1})\le14\cdot2^h .
\]
For \(c\ge3\), the feasible mass bound gives
\[
  I \le 2^9(1/4+3/(4\cdot2^c))\le176<15\cdot2^h.
\]

Now let \(n=10\). In the primitive case every nonzero compatibility function has bias at most \(1/8\), because its polar is rank six or the function is nonconstant affine. In the other case, all functions restrict to affine functions on each \(J\)-coset. If some coset is empty of feasible points, at most 15 cosets contribute, each giving an affine image of size at most \(2^h\). Suppose all 16 cosets are inhabited. For a compatibility function \(q\), the derivative on \(J\) on the coset with parameter \(p\in V\) has the form
\[
  \lambda_q+v_q\wedge p\in\bigwedge^2 V = J^*
\]
for a fixed \(\lambda_q\in J^*\) and the cross parameter \(v_q\in V\). If \(v_q\ne0\), this derivative vanishes on at most two cosets, since \(p\mapsto v_q\wedge p\) has one-dimensional kernel. On all other cosets the sign average is zero, so \(\beta(q)\le2/16=1/8\). If \(v_q=0\) and \(\lambda_q\ne0\), every coset has sign average zero. If both vanish, then \(q\) is constant on each coset, and it vanishes on all of them since each contains a feasible point. Thus every nonzero compatibility bias is at most \(1/8\) in either structural case that remains.

When \(c\le3\) the fiber bound now gives
\[
  I\le2^h(7+2^c)\le15\cdot2^h .
\]
When \(c\ge4\) the feasible mass bound gives
\[
  I \le 2^{10}(1/8+7/(8\cdot2^c))\le184<15\cdot2^h .
\]
Multiplying by the factor for the discarded blocks proves the claim. Four AND gates require \(4^4=256>15\cdot 2^4=240\) labels. Since alternating forms have even rank, every exact presentation has ordinary generic rank at least eight. The usual four disjoint AND equations attain eight.

## Appendix B. When generic rank six has no binary rank-six member

**Theorem.** Let \(\mathcal B\) be a binary linear space of alternating forms on a finite-dimensional vector space \(V\). If every binary member has rank at most four and the ordinary generic rank is at least six, there is a fixed six-dimensional subspace \(W\subseteq V^*\) such that \(\mathcal B\subseteq\bigwedge^2 W\). In particular the ordinary generic rank is exactly six. Consequently a quadratic presentation of four independent AND gates with arbitrary auxiliary variables and ordinary generic rank six must contain a binary linear combination of its polar forms of rank six.

## The Pfaffian identity over the binary field

View the alternating forms as elements of \(\bigwedge^2 V^*\). For \(j=2,3\), write \(\gamma_j(F)\in\bigwedge^{2j}V^*\) for the form whose coordinates are the principal \(2j\)-Pfaffians of \(F\). These are the divided powers: in a basis write \(F\) as a sum of its basis two-form terms and sum the wedges of all unordered \(j\)-subsets of those terms. The formula is independent of basis. For example, it holds over the integers after multiplying by \(j!\) and comparing with \(F^{\wedge j}\), so the polynomial identities descend to characteristic two. In particular \(\gamma_2(F)\) is the volume form of the covector support of a binary rank-four form. If the rank is lower, it is zero. These facts also follow by an alternating symplectic basis.

Choose a binary basis \(F_1,\dots,F_k\) of the space. The homogeneous cubic
\[
 \gamma_3\left(\sum_i t_i F_i\right)
\]
is nonzero as a polynomial, since a generic alternating form of rank at least six has a nonzero six-dimensional principal Pfaffian. It vanishes at every binary point. Its \(t_i^3\) coefficients vanish by testing the single directions. For \(i\ne j\), the coefficients of \(t_i^2t_j\) and \(t_it_j^2\) must coincide, since these are all the remaining terms on the pair and testing \(t_i=t_j=1\) gives zero. Every squarefree cubic coefficient vanishes, since the squarefree monomials are independent as functions on the binary cube and the two terms from each pair cancel on that cube. The coefficient of a squarefree cubic term for three distinct forms is their wedge product. It follows by multilinearity that
\[
 A\wedge B\wedge C=0\qquad(A,B,C\in\mathcal B).
\]
In expanding this last identity, repeated basis indices give zero because the wedge square of any two-form vanishes in characteristic two.

As the homogeneous cubic polynomial is nonzero, a pair \(A,B\) of basis members has nonzero equal repeated-index coefficients
\[
 \gamma_2(A)\wedge B=\gamma_2(B)\wedge A\ne0.
\]
Both forms have rank four. Let their covector supports be \(P,Q\), and put \(I=P\cap Q\). Choose complementary spaces to \(I\) in \(P,Q\). In the multigrading by these three spaces the left side of the displayed equality has degrees \((\dim I,4-\dim I,2)\), since the volume of \(P\) kills every term of \(B\) with a factor from \(I\). The degrees of the right side are \((\dim I,2,4-\dim I)\). Nonzero equality forces \(\dim I=2\), and \(W=P+Q\) has dimension six.

## The fixed covector support

Take a binary basis \(i,j\) of \(I\). The projections of \(A,B\) to the exterior squares of \(P/I,Q/I\) are nonzero by the preceding equality. Each of those quotients has dimension two. Choose bases \(u,v\) and \(s,t\) lifting bases of the two quotients, and adjust the lifts by elements of \(I\) to absorb all mixed terms in their respective forms. The remaining contribution in \(\bigwedge^2 I\) is nonzero in both forms, by rank four, and hence equals \(i\wedge j\) in each. This gives
\[
 A=i\wedge j+u\wedge v,\qquad B=i\wedge j+s\wedge t .
\]
Write \(E_1=i\wedge j\), \(E_2=u\wedge v\), \(E_3=s\wedge t\). Then \(A\wedge B=E_1\wedge E_2+E_1\wedge E_3+E_2\wedge E_3\). Wedging with this four-form maps \(W\) bijectively to \(\bigwedge^5W\): each of the six basis vectors maps to the basis five-form missing just its paired basis vector.

Choose a complement \(Z\) of \(W\) in \(V^*\) and decompose a form \(C\) in \(\mathcal B\) by its \(Z\)-degree zero, one, and two. The \(Z\)-degree-one component of \(A\wedge B\wedge C=0\) makes the \(Z\)-degree-one part of \(C\) zero by the wedge bijection just proved. The \(Z\)-degree-two component makes the \(Z\)-degree-two part of \(C\) zero, since multiplication by a fixed nonzero element of \(\bigwedge^4W\) is injective on \(\bigwedge^2Z\). Thus \(C\in\bigwedge^2W\). This proves the theorem.

## Consequence for projected AND graphs

Let \(A_0=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider any quadratic system whose solution image under a linear map is \(A_0^4\). Write its direction space as \(V=T\oplus H\) where \(H\) is the common polar radical. The equation vector at \(u+h\) has form \(q(u)+Lh\) for a fixed linear map \(L\). The visible projection of \(\ker L\) stabilizes \(A_0^4\) by translation. It is zero, because the four points of \(A_0\) are affinely independent and a nonzero difference identifies at most one unordered pair. Therefore each effective coordinate \(u\in T\) gives at most one visible point. In particular \(\dim T\ge 8\).

If the generic rank is six but no binary member has rank six, the theorem gives \(\operatorname{codim}H\le6\), contradicting \(\dim T\ge8\). The rank-six case therefore admits a binary specialization of full rank, with no assumption on compatibility dimension.
