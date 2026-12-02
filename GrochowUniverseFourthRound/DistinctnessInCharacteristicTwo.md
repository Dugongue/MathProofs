# Exact ranks of the distinctness tensor in characteristic two

Let \(3\le d\le n\). Over a field \(k\) of characteristic two, let \(D_{n,d}\) be the order-\(d\) tensor on \(k^n\) with entry one on pairwise distinct indices and zero elsewhere. Put \(n_*=n\) if \(n\equiv d\pmod2\) and \(n_*=n-1\) otherwise. Then
\[
 \operatorname{pr}(D_{n,d})=\underline{\operatorname{pr}}(D_{n,d})=
 \begin{cases}d-1,&d\text{ even},\\d,&d\text{ odd},\end{cases}
 \qquad
 \operatorname{gr}(D_{n,d})=
 \begin{cases}2,&n_*=d,\\3,&n_*>d.\end{cases}
\]
The border partition rank and geometric rank are taken over an algebraic closure. There is also an exact finite-field bias formula in terms of symplectic frame counts below. In particular the partition-to-geometric rank ratio can grow linearly in \(d\) even when the tensor order is much smaller than the side dimension. This gives exact higher-order ranks for the distinctness indicator used in the partition-rank method. [Naslund's distinctness indicator](https://doi.org/10.1016/j.jcta.2019.105190) · [Complete triple example](CompleteTripleRanks.md)

## Pfaffian form and exact partition ranks

Write \(s(x)=\sum_i x_i\) and \(\omega(x,y)=x^{\mathsf T}y+s(x)s(y)\). The form \(\omega\) is alternating in characteristic two. For even \(d\), evaluate \(D_{n,d}\) on \(x_1,\ldots,x_d\) as the Pfaffian of the alternating Gram matrix \((\omega(x_i,x_j))\). For odd \(d\), append one formal argument whose pairing with \(x_i\) is \(s(x_i)\), then take the Pfaffian of the resulting even matrix.

It suffices to check these identities at standard basis vectors. There \(\omega(e_i,e_j)=1\) for distinct indices and zero for equal indices. If the indices are all distinct, the Pfaffian is one: it counts the perfect matchings modulo two on an even number of vertices, and the number of perfect matchings is an odd double factorial. If two indices coincide, the corresponding rows and columns agree. The determinant vanishes, hence so does the Pfaffian, because its square is the determinant of the alternating matrix. This proves both identities over the ground field.

For even \(d\), expansion along a row gives at most \(d-1\) partition terms. The matrix of \(\omega\) is \(I+\mathbf1\mathbf1^{\mathsf T}\), of rank \(n_*\). Choose a nondegenerate symplectic \(d\)-subspace. On that subspace the pullback of the Pfaffian Gram form is a nonzero scalar multiple of the column determinant. In fact the Pfaffian congruence formula is \(\operatorname{Pf}(C^{\mathsf T}JC)=\det(C)\operatorname{Pf}(J)\), valid in characteristic two by its integral polynomial identity. The known border partition rank of this even determinant is \(d-1\).

For odd \(d\), expansion along the appended row gives at most \(d\) partition terms. Let \(W=\ker s\). The restriction of \(\omega\) to \(W\) is the standard dot product there. Its radical has dimension zero for odd \(n\) and one for even \(n\), since the dot-product orthogonal of \(W\) is the line of constants. Thus its rank is \(n_*-1\). Choose a nondegenerate \((d-1)\)-dimensional subspace within \(W\) and one vector \(u\) with \(s(u)=1\). On their direct sum the tensor is alternating, and evaluation on a symplectic basis and \(u\) is nonzero by expansion along the last row. Hence this restriction is a nonzero scalar multiple of the odd determinant, of border partition rank \(d\). Restriction cannot increase border partition rank because it takes each bounded partition-rank locus into the corresponding locus and is a morphism. This proves both exact rank bounds over any field of characteristic two. [Determinant border partition-rank theorem](https://github.com/Dugongue/MathProofs/blob/49b403aaa638d5456774ed5aa18eb171040060e5/HeadlineResearchProofs/DeterminantBorderRank.md)

## Geometric rank

For even \(d\), suppress the radical of \(\omega\), leaving a nondegenerate symplectic space of dimension \(N=n_*\). This projection does not change the codimension of the zero-contraction locus: the projection on the argument spaces is surjective and every fiber is an affine space of the same dimension. On dependent lists of \(d-1\) vectors the contraction is zero, by alternation. This determinantal locus has codimension \(N-d+2\).

On independent lists \(v_1,\ldots,v_{d-1}\), expand the Pfaffian in the last argument. Nondegeneracy makes the functionals \(\omega(v_i,-)\) independent. Hence the contraction vanishes exactly when all maximal Pfaffians of the \((d-1)\)-square alternating Gram matrix vanish, or equivalently its rank is at most \(d-4\). In the space of such alternating matrices the rank bound has codimension three. Indeed, the stratum with three-dimensional radical is parametrized by that radical, then a nondegenerate form on the quotient. Its codimension is \(\binom32\); larger radicals have larger codimension.

The Gram map on the independent-list open set is smooth. For each vector variation \(\delta v_i\), its pairings with the independent \(v_j\)'s can be prescribed freely. Prescribing these variations on only one side of each off-diagonal pair realizes every alternating Gram variation. The Jacobian criterion gives smoothness in characteristic two as well. Therefore a nonempty inverse image of the exact three-dimensional-radical stratum has codimension three, and the inverse image of the entire rank bound has codimension at least three. At \(N=d\), a hyperplane has a one-dimensional radical, so the independent-list contribution is empty. At \(N\ge d+2\), take an isotropic three-space and add a nondegenerate \((d-4)\)-space from a symplectic complement to three hyperbolic pairs containing it. This realizes a \((d-1)\)-space with radical dimension three. Comparing with the dependent locus proves the even case.

For odd \(d\), choose a decomposition \(V=ku\oplus W\) with \(s(u)=1\). The Pfaffian identity expresses the tensor as the alternating product of \(s\) with the order-\((d-1)\) Pfaffian form on \(W\). This follows by expanding along the appended row, or by multilinearity from the identity when one argument is \(u\) and all others lie in \(W\). The radical in \(W\) can again be suppressed. Set \(M=n_*-1\) and \(m=d-1\), so this even form on \(W\) has order \(m\) and \(W\) has dimension \(M\).

On the open chart where some one of the first \(m\) vectors has nonzero \(s\), change the basis of their argument list so that vector has \(s=1\) and the other \(m-1\) lie in \(W\). This list change is invertible and rescales the contraction by a nonzero scalar. The contraction vanishes exactly when the even form on \(W\) vanishes on those \(m-1\) vectors and an arbitrary last vector in \(W\). Indeed its remaining value on \(u\) is the same functional applied to the \(W\)-part of the vector with \(s=1\), up to a sign. The chart is a product in these changed coordinates, so the codimension is the one already computed for even order \(m\). For \(m=2\) the even form is just a nondegenerate bilinear form, and its zero-contraction codimension is \(M\). On the closed chart where all \(m\) vectors lie in \(W\), vanishing imposes one extra Pfaffian equation, nonzero because \(M\ge m\); this gives codimension \(m+1\) in the full tuple space. The minimum of these codimensions is two for \(M=m\) and three for \(M>m\), including \(m=2\).

## Exact bias in characteristic two

For a finite field of even order \(q\), write \(g_j=|\mathrm{GL}_j(\mathbb F_q)|\) and \(s_j=|\mathrm{Sp}_j(\mathbb F_q)|\) for even \(j\), with both group orders one at \(j=0\). Let
\[
 E(N,d)=q^{-N(d-1)}\frac{q^N-1}{q-1}\frac{s_{N-2}}{s_{d-2}s_{N-d}}\,g_{d-1}
 \qquad (2\le d\le N,\ d,N\text{ even}).
\]
This is the probability that the contraction of the even Pfaffian form by a uniform list of \(d-1\) vectors is nonzero. Indeed, such a list is an ordered basis of a \((d-1)\)-subspace with radical a line \(R\). Choose \(R\) and a nondegenerate \((d-2)\)-subspace in the symplectic space \(R^\perp/R\). Taking inverse image gives the desired subspace, and every such choice is recovered. The symplectic group acts transitively on the nondegenerate subspaces, with stabilizer the product on the subspace and its orthogonal complement. This yields the displayed count. It also applies at \(d=2\), when the one-vector contraction is nonzero exactly away from zero.

For even \(d\), the bias of \(D_{n,d}\) is \(1-E(n_*,d)\). For odd \(d\), use \(m=d-1,M=n_*-1\) as above. With probability \(1-q^{-m}\), some \(s\)-value on the first \(m\) arguments is nonzero. Conditional on their \(s\)-values, the invertible list change acts invertibly on their \(W\)-parts, so the resulting \(m-1\) vectors are uniform in \(W\). The nonzero-contraction probability is \(E(M,m)\). With probability \(q^{-m}\) all arguments lie in \(W\). Their Pfaffian is nonzero exactly when they are an ordered basis of a nondegenerate \(m\)-subspace of \(W\), which gives probability \(q^{-Mm}s_M g_m/(s_m s_{M-m})\). Therefore the odd-order bias is
\[
 1-(1-q^{-m})E(M,m)-q^{-m-Mm}\frac{s_M}{s_m s_{M-m}}g_m .
\]
These biases equal the fractions of zero contractions because averaging a nontrivial additive character over the final vector gives one for the zero functional and zero otherwise. In either parity the analytic rank is the negative base-\(q\) logarithm of the stated bias. The [exact checks](check_distinctness.py) compare the bias with exterior-power enumeration, independent of the symplectic frame count, for ten binary cases. This is a written proof using the determinant border rank theorem for the partition lower bounds.
