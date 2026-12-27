# Separate degenerations and simultaneous weak ordinarity

ProofAtlas 442 asks for a Zariski dense set of closed reductions with bijective Frobenius on top structure-sheaf cohomology for every smooth projective variety in characteristic zero. See [Bhatt, Schwede and Takagi](https://arxiv.org/abs/1307.3763) for context. We give a sufficient criterion and an application in every dimension to multiquadratic covers. The general case remains open here.

## Defect

For a finite dimensional space $V$ over a perfect field of characteristic $p$ with Frobenius-semilinear $F$, put

$$
\delta(V)=\dim V-\dim\bigcap_{a\ge 0} F^a V .
$$

The descending images stabilize by $a=\dim V$. Defect is additive in equivariant exact sequences. Indeed each space is the direct sum of its eventual kernel and eventual image by taking a sufficiently large common exponent. Maps preserve both parts, so exactness holds on each part. In particular a quotient has at most the defect of its source.

For a proper flat finitely presented family $Y\to T$ over a noetherian base of characteristic $p$ with fibers of dimension at most $n$, the defect of $H^n(Y_t,\mathcal O)$ on geometric fibers is upper semicontinuous. Locally the coherent sheaf $M=R^n f_*\mathcal O_Y$ commutes with base change by cohomology and base change in the highest degree. Equivalently a finite free complex for cohomology can locally be shortened above $n$ by splitting off surjections, leaving a cokernel in degree $n$. For $a$ bounding the fiber dimensions of $M$, the cokernel of

$$
(F_T^a)^* M\longrightarrow M
$$

has geometric fiber dimension equal to the defect. This proves the assertion even where the cohomology dimension jumps.

## Joint transfer

Let $T$ be geometrically integral of finite type over a number field $K$, with a smooth projective family $X$ of relative dimension $n$ over a dense open. Suppose finitely many proper flat families $Y_i$ with fibers of dimension at most $n$ are defined on respective nonempty opens of $T$. On a common dense open assume a surjection

$$
\bigoplus_i H^n(Y_{i,t},\mathcal O)\longrightarrow H^n(X_t,\mathcal O)
$$

on geometric fibers, compatible with Frobenius after spreading out. For instance a generically surjective sum of pullbacks along morphisms $X\to Y_i$ works by generic freeness and base change. Fix points $t_i$ defined over $K$ in the respective domains of the $Y_i$, allowing finite field extension first. They need not belong to the common open. For each $i$ one can also take a finite nonempty menu $P_i$ of such points.

For every sufficiently good finite place $v$ of $K$ there is a dense open in the reduction of the common open on which

$$
\delta(H^n(X_t,\mathcal O))\le
\sum_i \min_{u\in P_i}\delta(H^n((Y_{i,u})_v,\mathcal O)).
$$

Here sufficiently good excludes only finitely many places. Indeed spread the data over a localization of the integers of $K$, shrinking it so the base fibers are geometrically integral and each specified open remains dense in each fiber. The chosen points spread to sections. For each $i$, semicontinuity gives a nonempty open attaining at most the best indicated defect. Irreducibility allows all these opens to intersect the common domain simultaneously. Additivity and the surjection finish the proof.

If the right hand side vanishes at infinitely many places, the generic variety satisfies weak ordinarity. Every nonempty open in the integral arithmetic model meets all but finitely many fibers by constructibility, and a nonempty open in a finite-type fiber over a finite field contains a closed point. This argument is unchanged for a model obtained by extending the generic field. Indeed spread the generic isomorphism over a common finitely generated domain containing both rings of definition inside a common overfield, localizing as needed. The map to the original arithmetic parameter space is dominant and the image of every nonempty open contains a nonempty open. Lift closed points in that image to closed points in the prescribed open by taking closed points of the fibers. Their images in the other model are closed since the residue fields are finite. Bijectivity is invariant under finite residue field extension. This gives the required density in either model.

## Keeping the restriction maps

For a projective simple normal crossing witness $Z$ of pure dimension $n$ over $K$, write $Z^{[j]}$ for the disjoint union of intersections of $j+1$ distinct components, ordered once for signs. Assume components defined over $K$ after extension. At all but finitely many places one has the exact identity

$$
\delta(H^n(Z_v,\mathcal O))=
\sum_{j=0}^n \delta\left(
\operatorname{coker}\left[
H^{n-j}(Z_v^{[j-1]},\mathcal O)\to H^{n-j}(Z_v^{[j]},\mathcal O)
\right]\right),
$$

with zero incoming space at $j=0$ and alternating restrictions as maps. Thus a bad direction on an intersection may be irrelevant if already supplied by restriction.

Indeed the augmented alternating complex of structure sheaves is exact by the local coordinate hyperplane description, where each monomial contributes the augmented simplex on the components supporting it. Its spectral sequence has first page $H^q(Z^{[j]},\mathcal O)$. The top diagonal has zero outgoing first differentials by dimension. Over the complex numbers the sequence degenerates at the second page. To see this, resolve each term by smooth $(0,*)$ forms on its stratum. The conjugates of global holomorphic forms constitute a subcomplex with zero vertical differential, preserved by all restrictions, and give a quasi-isomorphism in each column by compact Kähler Hodge theory. This proves degeneration and it transfers to $K$ by scalar extension. After discarding finitely many places all first page dimensions, first differential ranks and abutment dimensions persist by coherent base change and generic freeness. Thus no higher differential can decrease any dimension in the reductions. Frobenius respects the filtration by naturality of the sheaf resolution. Additivity proves the formula.

## Multiquadratic covers with separate witnesses

Let $n\ge1$. On $\mathbb P^n$ take forms $f_1,\ldots,f_r$ of degrees $2d_i>0$ varying algebraically over $T$, with generically smooth branch divisors meeting with simple normal crossings. Let $X$ generically be the simultaneous cover $z_i^2=f_i$ in the line bundles $\mathcal O(d_i)$. This is smooth by transverse local parameters and projective by finiteness. For each nonempty subset $I$ write $d_I=\sum_{i\in I}d_i$. Assume for each $I$ with $d_I\ge n+1$ there is a parameter $u_I$ where

$$
\prod_{i\in I} f_i=H_I^2
$$

and $H_I$ is a product of $d_I$ distinct hyperplanes in general position. These tests can occur at entirely different parameters. Then the generic $X$ satisfies weak ordinarity, with a dense ordinary open in each sufficiently good arithmetic fiber of the parameter space.

Indeed take $Y_I$ to be the finite flat double cover for the product on the left. The map from $X$ uses the product of the $z_i$. The direct image of $\mathcal O_X$ on projective space decomposes by squarefree monomials as the sum of $\mathcal O(-d_I)$ over all subsets, including the empty subset. Pullback from $Y_I$ supplies the indicated summand. The omitted terms have vanishing top cohomology by projective space cohomology.

At $u_I$, the two graphs of $\pm H_I$ are copies of projective space meeting scheme-theoretically in $D=(H_I=0)$ away from characteristic two. The union exact sequence presents $H^n(Y_{I,u_I},\mathcal O)$ as a quotient of $H^{n-1}(D,\mathcal O)$. The hyperplane strata of $D$ have bijective Frobenius in top degree, since they are projective spaces. The restriction formula gives zero defect. Joint transfer applies.

Such families exist over a single affine line for arbitrary positive $d_i$. Assign distinct rational parameters to the tests. At each one partition the prescribed hyperplanes into groups of sizes $d_i$ for $i\in I$, and use the square of each group's product for the corresponding form. At one extra rational parameter prescribe a transverse smooth tuple, available by Bertini and density of rational tuples in coefficient space. Interpolate each coefficient independently. The extra parameter ensures generic smoothness.

This approach requires available specializations or other independent information on Frobenius. For a fixed variety over a number field the parameter space may be a point, leaving the arithmetic existence of good places unresolved.
