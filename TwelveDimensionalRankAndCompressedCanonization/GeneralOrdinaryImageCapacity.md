# An ordinary-rank image bound for arbitrary numbers of AND blocks

Put \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Let \(S\) be the common zeros of any finite family of binary quadratics on an affine space, and let \(\Phi\) be quadratic with \(\Phi(S)\subseteq A^m\). The combined pencil contains all polar forms of the defining equations and the output coordinates. For \(r\ge0\) set \(C(r)=(4^r+2^r)/2\).

**Theorem.** If the combined pencil has ordinary rank at most \(2r\), then \(|\Phi(S)|\le2^m C(r)\). Moreover, if a nonzero compatibility function has positive sign mean and binary polar rank \(2d\), then
\[
 |\Phi(S)|\le 2^m C(d) C(r-d).
\]
Consequently any exact quadratic presentation of \(A^m\) with ordinary rank \(R\ge6\) satisfies \(R\ge m+2\) if no positively biased effective compatibility function has polar rank \(R\). The same \(m+2\) bound holds if any positively biased compatibility function has polar rank strictly between zero and \(R\), even when full-rank ones also occur. The result permits arbitrary auxiliary coordinates.

## The capacity induction

If an affine subset lies in \(A^m\), it contains at most \(2^m\) points. Each coordinate projection to one block is affine, and the four points of \(A\) are affinely independent, so the block image has at most two points.

Write \(\beta(q)=\mathbb E(-1)^q\) for the sign mean of a quadratic. Its sign mean is zero or has magnitude \(2^{-d}\) when its polar rank is \(2d\). Indeed squaring the sign mean and averaging by translations retains just the polar radical, where the quadratic after normalization at the origin is a linear character. A nonzero mean implies invariance on this radical. A positive-mean nonconstant quadratic of rank \(2d\) therefore has precisely \(C(d)\) zero cosets of the radical, by counting its zeros on the \(2d\)-dimensional quotient.

For an \(N\)-dimensional affine source, let the compatibility function space have dimension \(c\), so the feasible density is
\[
 \delta=2^{-c}\sum_{q}\beta(q).
\]
For any visible label, one new quadratic equation per block pinpoints that label: compose the affine function that equals the point indicator on \(A\) with the visible block map, and set it to one. All these polars lie in the combined pencil. Expansion of the joint zero indicator into signs shows that each nonempty fiber has at least \(2^{N-c-m-r}\) points, by divisibility if the exponent is nonnegative and by integrality otherwise. Thus the number of image labels is at most \(2^{m+r+c}\delta\). These statements are valid even if some of the point-indicator equations become dependent.

If \(S\) is empty the desired bound holds. For nonempty \(S\), the compatibility space has no constant-one function. If every nonzero compatibility mean is nonpositive, the preceding formulas give \(|\Phi(S)|\le2^{m+r}\le 2^m C(r)\). This includes \(r=0\), as affine nonconstant functions have zero mean.

Otherwise choose any positive-mean nonzero compatibility function \(q\), with rank \(2d>0\). On its polar radical \(H\) the combined pencil restricts to ordinary rank at most \(2(r-d)\). To see the drop, in \(B_q+tB\) for a generic independent pencil member \(B\), pivot on the nonsingular constant block of \(B_q\). The Schur complement on \(H\) begins with \(tB|_H\). A nonzero minor of this restriction yields a nonzero lowest-order term in the corresponding minor of the Schur complement. Thus the full rank bound \(2r\) exceeds the restricted rank by at least \(2d\). The feasible set lies in \(C(d)\) affine cosets of \(H\). Induction bounds the image in each by \(2^m C(r-d)\). Finally
\[
 C(d)C(r-d)\le C(r).
\]
After dividing by \(4^r/4\), this inequality is \((1+2^{-d})(1+2^{-(r-d)})\le2(1+2^{-r})\), equivalent to \((1-2^{-d})(1-2^{-(r-d)})\ge0\). This proves both bounds.

## Consequence for exact presentations

An exact presentation by linear projection can be reduced to the preceding form without increasing ordinary rank. Split off the common polar radical \(D\), writing the original equations as \(q(u)+Lz=0\) for \(z\in D\). The image of \(\ker L\) under the visible projection stabilizes \(A^m\) by translation. Such a stabilizer is zero, since each nonzero difference in \(A\) determines just one unordered pair. Thus a feasible effective coordinate \(u\) has a unique visible label, supplied by a quadratic map from a linear right inverse on \(\operatorname{im}L\). The effective compatibility polynomials are the components of \(q\) modulo \(\operatorname{im}L\), and all relevant polars lie in the original ordinary pencil. We may keep the full original rank \(R=2r\) as an upper bound on the combined effective pencil in the induction.

If \(r\ge3\) and there are no positive compatibility means, we have at most \(2^{m+r}<2^{m+2r-1}\) labels. If there is a positive-mean equation with \(1\le d<r\), then
\[
 C(d)C(r-d)\le C(1)C(r-1)=3\cdot 2^{2r-3}(1+2^{-(r-1)})<2^{2r-1}.
\]
For the first inequality, the product is proportional to \(1+2^{-d}+2^{-(r-d)}+2^{-r}\); the sum of the two powers is largest at \(d=1\) or \(r-1\). The strict inequality follows from \(r\ge3\). Thus under either hypothesis exact coverage requires \(4^m<2^{m+2r-1}\), or \(m<2r-1\). This gives the asserted \(R\ge m+2\) bound.

## A full-rank compatibility pivot with proper collective cross image

There is also a bound for the one case not covered by the preceding \(m+2\) statement. Suppose a positively biased compatibility quadratic \(q\) has polar rank \(2r\), equal to the combined ordinary rank. Write the direction space as \(U\oplus H\), where \(H\) is the radical of \(B_q\), and call \(I\subseteq U^*\) the span of the images of the maps \(H\to U^*\) obtained by pairing with every binary member of the pencil. If \(I\) is proper, then
\[
 |\Phi(S)|\le 2^m\bigl(3\cdot 2^{2r-3}+2^{r-2}\bigr).
\]
When the annihilator of \(I\) contains a two-dimensional isotropic subspace for \(B_q|_U\), this improves to
\[
 |\Phi(S)|\le 2^{m-1}C(r).
\]
Both bounds imply \(R\ge m+2\) for an exact presentation when \(r\ge2\) and the respective hypothesis holds.

The pivot argument makes \(H\) commonly isotropic, since the positive quadratic itself already has full ordinary rank. Its zero set is a lift of a set \(P\subseteq U\) of size \(C(r)\). Pick a nonzero \(u\in U\) annihilating \(I\). Every pencil member vanishes on \(H+\langle u\rangle\). Also
\[
 |P\cap(P+u)|=2^{2r-2}+2^{r-1}.
\]
Expand the product of the two zero indicators of \(q(x)\) and \(q(x+u)\) on \(U\). Their two separate signs have average \(2^{-r}\), while their product has average zero because the derivative of the nonsingular quadratic on a nonzero direction is a nonconstant affine function. Each pair of zeros along \(u\) can therefore be merged into one affine slice, and the other zeros remain single slices. Each lifted slice has affine constraints and affine visible coordinates, so gives at most \(2^m\) labels. The number of slices is \(C(r)-|P\cap(P+u)|/2=3\cdot2^{2r-3}+2^{r-2}\).

For the two-dimensional refinement, let \(D\subseteq U\) be the isotropic plane annihilating \(I\). On each coset of \(D\), the restriction of \(q\) is affine. Its number of zeros there is zero, two, or four. Two zeros lift to one affine slice since their direction annihilates \(I\). Four zeros lift to a coset of \(H+D\). Choosing any line in \(D\) divides that lift into two affine slices of the entire pencil, since \(H\) is isotropic, the plane annihilates its cross image, and every alternating form vanishes on a line. Thus the cost is at most \(2^m\) times half the number of zeros in each plane coset. Summing proves the refined bound.

## Exact rank when compatibility becomes affine on the pivot slices

The nonpositive-bias argument already yields the full \(R\ge2m\) bound when all nonzero effective compatibility functions have nonpositive sign mean, because \(4^m\le2^{m+r}\) implies \(m\le r\).

The full rank conclusion also holds whenever a positively biased rank-two compatibility function has a radical on which all the compatibility polars vanish. In particular it holds if the binary compatibility polar space has upper rank two. For this particular case, any two nonzero support planes intersect, since otherwise the sum of the two polars would have rank four. Each polar therefore restricts to zero on the radical of the chosen rank-two polar.

For the general radical hypothesis, each feasible pivot slice has affine compatibility equations and their common zeros form an affine subspace. The rank of the output pencil on that subspace is at most \(2(r-1)\) by the pivot argument. The fiber calculation with no remaining equations bounds each such image by \(2^{m+r-1}\). The three slices yield
\[
 4^m\le 3\cdot2^{m+r-1}<2^{m+r+1},
\]
so \(m<r+1\) and \(R=2r\ge2m\). The same proof works if on each of the three full pivot slices every nonzero restricted compatibility function has nonpositive sign mean, using the fiber calculation on that slice with its residual equations.
 
