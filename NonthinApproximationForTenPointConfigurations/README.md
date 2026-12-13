# Simultaneous rank jumps for configurations V and IX

Consider
$$
S\colon\quad w^2=tk\left[tk-4(t-1)^2(k-1)^2\right].
\tag{1}
$$
This symmetric surface is a model for each of the two K3 surfaces attached to the configurations $\mathcal L_V,\mathcal L_{IX}$. Indeed put
$$
x=-4tk,\qquad y=4tw/(t-1)
$$
in equation (2.2) of [E. Sink, *Line configurations and K3 surfaces*, version 2](https://arxiv.org/pdf/2312.07542v2). The identification of the two generic fibres over the rational function field is in the proof of Theorem 1.1 and Computation A.4, using $u/v=1-t$ for IX. The generic rank of each pencil in (1) is one by Table 1 and symmetry.

**Theorem.** Rational points where both smooth elliptic fibres in (1) have rank at least two form a nonthin set in every nonempty real open of the smooth surface. The assertion transfers to the normalized realization spaces of configurations V and IX on the common domains of their rational pencils.

**Corollary.** For every $10_3$ configuration with nonempty real realization space, the rational realizations in any nonempty real open of the normalized realization space form a nonthin set.

For the corollary, the other K3 cases follow from *Simultaneous rank jumps and nonthin approximation for configuration VIII* and *Nonthin rational realizations and rank jumps in every real neighbourhood* for X. In Sink's classification I, II, III, VI and VII are smooth rational cases with rational parameters over $\mathbb Q$. Here the assertion follows from Hilbert irreducibility with real approximation on affine space. IV has no real realizations. In all these applications we may pass to a birational open, since the spaces are smooth and the omitted proper algebraic sets have empty real interior. No statement of simultaneous rank jumps for two pencils on X is needed.

A thin set is contained in finitely many proper closed subsets and rational images of generically finite dominant covers of degree greater than one. We give the proof for (1). The method uses two elliptic fibrations as in [J. L. Demeio on the Hilbert property](https://arxiv.org/abs/1808.09808) and [H. Pasten and C. Salgado on rank jumps](https://doi.org/10.1007/s00229-024-01554-2).

## Arithmetic of the symmetric fibres

Use $s$ for the fixed coordinate and $u$ for the other one. The fibre is birational to
$$
y^2=x^3+\frac{8s^3-15s^2+8s}{(s-1)^2}x^2+16s^2x,\qquad x=-4su .
\tag{2}
$$
Exclude singular fibres. Further exclude square values of $s(16s^2-31s+16)$, a thin set. The residual quadratic in (2) then has nonsquare discriminant, so rational two-torsion has dimension one.

The descent map at $(0,0)$ sends a point with nonzero abscissa to the rational square class of $x$. Its value at infinity is one and at $(0,0)$ is the class of $16s^2$. This is a homomorphism by the chord rule, since the three abscissas of intersection with a nonvertical line avoiding $(0,0)$ have square product, and a line through $(0,0)$ gives product $16s^2$ for the other two roots.

Fix a finite-dimensional subgroup $C$ of rational square classes containing the sign class. Take
$$
 R\colon (u,w)=(1,s),\qquad
 P\colon (u,w)=(1-s,s(1-s)(2s-1)).
$$
Both satisfy (1), and $2R=(0,0)$ on (2) by doubling. Their descent classes modulo $C$ are $[s]$ and $[s(s-1)]$. If $[s],[s-1]$ are independent modulo $C$, then $P$ has infinite order. Indeed the torsion subgroup contributes just one dimension modulo doubling by finite generation and the rational two-torsion calculation. A point with $[u]$ independent of $[s],[s-1]$ gives the third independent descent class $[su]$, proving rank at least two.

When $s<0$, the real fibre is connected. When $s>0$ the residual quadratic has two negative roots by its positive sum coefficient and product and positive discriminant. The component containing infinity has $x\ge0$, so $R$ lies on the other one. Thus, if $P$ has infinite order, from a given point we can approach either desired real component by adding zero or one copy of $R$ and then even multiples of $P$. The even multiples alone are dense in the identity circle. The class of $u$ changes only by $[s]$ modulo $C$ under these moves.

## Common covers

Work over $\mathbb C$ for the geometric part. Use the normal double cover $Z$ of $\mathbb P^1_t\times\mathbb P^1_k$ given by homogenizing (1) to bidegree $(4,4)$. The branch locus consists of the four lines at zero and infinity and the bidegree $(2,2)$ curve
$$
 tk-4(t-1)^2(k-1)^2=0 .
$$
It is reduced, as seen from the separable quadratic in $k$ over $\mathbb C(t)$ and the absence of a vertical component in the displayed factor. The total space is normal by the hypersurface criterion.

Suppose a connected finite cover of $Z$ restricts to connected étale covers of general complete fibres in both pencils. A branch curve would dominate one parameter line, since $Z$ is finite over their product. Thus [purity](https://stacks.math.columbia.edu/tag/0BJE) gives a finite étale cover on the smooth locus $U$. Let $G$ be its finite monodromy group acting faithfully on the sheets. Let $N_t,N_k$ be the images of the fundamental groups of general fibres over $t,k$ respectively. Both are transitive abelian normal subgroups. Indeed each is obtained from the homotopy sequence of a smooth proper family over a punctured parameter line, and the inclusion of that open surface into $U$ surjects on fundamental groups by general position.

Each of $N_t,N_k$ has index at most two. Modulo $N_t$ the base meridians away from $0,\infty$ vanish, since each corresponding fibre contains a general unbranched point admitting a local section. The meridians at zero and infinity have square trivial modulo $N_t$, since locally at a general point the base parameter is the square of a transverse coordinate. The two remaining generators are inverse to each other by the sphere relation. The same holds for $k$.

These two normal subgroups generate $G$. The only alternative is equality as the same proper index-two subgroup. Its double quotient would be both the pullback of $\sqrt t$ and the pullback of $\sqrt k$, since the respective two-punctured spheres have unique connected double covers. These extensions of $\mathbb C(Z)$ differ. Indeed $tk$ is not a square over $\mathbb C(t,k)$, and its ratio to the defining radicand in (1) is not a square either, by the simple zeros of the bidegree $(2,2)$ factor. Thus it cannot be a square in $\mathbb C(Z)$.

The odd-order part of $N_t$ is contained in $N_k$, hence central in $G$. Monodromy at $t=0$ on the homology of the general fibre has both eigenvalues $-1$. To verify this, remove the twist by $t$ in (1). The resulting double cover of the $k$-line has fixed branch points $0,\infty$, and the two other branch points coalesce at $1$ as $t\to0$. Lift an arc joining $0$ to $\infty$ through $-1$ and avoiding a neighbourhood of $1$. Its inverse image is a nonseparating circle, because the cover cut along it stays connected via the other two branch points. In the untwisted family an orientation returns unchanged around a small loop at zero, since a square root at $k=-1$ is nonzero and holomorphic across zero. Reintroducing $\sqrt t$ reverses the orientation. Therefore the integral monodromy $M$ has one eigenvalue $-1$, and determinant one by the intersection form gives the other. A central quotient of the fibre homology must factor through the cokernel of $M-I$, which has order four. Applying this to the projection onto the odd part of $N_t$ shows that part is trivial. Hence $G$ is a 2-group.

Any nontrivial such cover admits a quadratic intermediate cover over $\overline{\mathbb Q}$, since a maximal subgroup containing the point stabilizer has index two. Here we use the correspondence of complex finite étale covers with finite topological covers and the invariance of geometric finite étale covers under extension of algebraically closed fields in characteristic zero. The quadratic subcover is given by adjoining a square root of one of $t,k,tk$ modulo squares. Indeed on the generic $t$-fibre, half the divisor of its radicand gives a rational two-torsion class, possibly zero. The only nonzero rational two-torsion point over $\overline{\mathbb Q}(t)$ is the point at $k=0$, because the residual discriminant in (2) is nonsquare. Its class relative to infinity is given by half the divisor of $k$. Subtracting this if necessary, we obtain a principal half-divisor and hence a radicand of the form $k^e h(t)$ modulo squares. Every fibre except $0,\infty$ has a multiplicity-one component where $k$ is a unit generically. Étaleness forces the valuation of $h$ there to be even. This proves the classification.

If the original cover is defined over $\mathbb Q$ with geometrically integral source, the geometric square root on the source changes at most by sign under arithmetic Galois action. Multiplying by a suitable constant square root makes it rational over $\mathbb Q$. Thus on its rational image one of $t,k,tk$ has a fixed square class, up to a proper closed exclusion.

## Avoidance along the lines and fibres

On the $u$-line take any finite collection of thin restrictions. For $s$ outside a fixed finite set, they can be avoided on the smooth fibre $E_s$ by excluding finitely many constant classes of $u$ and finitely many points of $E_s(\mathbb Q)$. To see this, take smooth complete models of the defining covers of the line. The branch values of $E_s\to\mathbb P^1_u$ are $0,\infty$ and the two roots of $su-4(s-1)^2(u-1)^2$. These last two avoid any prescribed finite branch set for general $s$, by substitution at each fixed $u$. Hence the pullback of a geometrically integral cover is geometrically integral, since its field cannot contain the quadratic fibre field ramified at those two moving values. A ramified pullback has genus at least two by Riemann–Hurwitz and contributes only finitely many rational points by [Faltings' theorem](https://doi.org/10.1007/BF01388572). Otherwise the original cover has ramification of index at most two only at $0,\infty$. It is a double cover obtained geometrically by adjoining $\sqrt u$. As above, its rational images give one constant square class. Non-geometrically-integral sources contribute only finitely many rational images.

We can separately exclude $[u-1]$ belonging to any fixed finite subgroup on a given fibre. A quadratic cover testing such a class branches at $1$, away from the four fibre branch points, so again only finitely many points are lost.

Fix now any finite collection of surface covers and proper closed subsets to avoid. Use normalizations, removing extra proper closed loci for the birational changes. Non-geometrically-integral sources contribute at most proper closed images, by intersecting conjugate components. Along either pencil, covers with disconnected geometric generic fibre factor through a nontrivial cover of the base from relative algebraic closure. Put these thin subsets on the appropriate parameter lines, together with the square-discriminant exclusions for (2). For covers geometrically connected along a pencil, the restrictions are either étale or ramified on general smooth complete fibres. These alternatives persist away from finitely many parameters by spreading out and constancy of genus. Add all finite exceptional sets to the line restrictions, including fibres contained in proper closed exclusions. Enlarge $C$ by all constants from the line argument and the common-cover classification.

## Three moves

Take a target $(t_*,k_*,w_*)$ in the given real open with nonzero ordinate, avoiding proper algebraic exceptions.

First choose a rational $t_0$ with $[t_0],[t_0-1]$ independent modulo $C$ and the residual discriminant nonsquare. These are simultaneous Hilbert irreducibility conditions, since all relevant nonempty products of $t_0,t_0-1$ are nonconstant modulo squares and the discriminant has odd valuation at zero. Also avoid the finite exceptional $t_0$ of the parameter-line argument. Choose $t_0$ of opposite sign to $k_*$, so the radicand of (1) is positive at $(t_0,k_*)$. The real interval condition is compatible with Hilbert irreducibility by substituting $t_0=a+1/m$ with $a$ rational of desired sign and using arbitrarily large integer specializations.

Start at $k_0=1-t_0$ on the section $P$. Move along the $t_0$-fibre to a rational $k_1$ near $k_*$ by the torsion translation and even multiples described above. Its class is $[t_0-1]$ or $[t_0(t_0-1)]$ modulo $C$, so it avoids the prescribed constants and stays independent of $[t_0]$. The line argument permits avoiding the fixed thin restrictions on $k$ by discarding finitely many points. Require also that $[k_1-1]$ be independent of $[t_0],[k_1]$ modulo $C$, by the separate exclusion using the fixed initial span of $[t_0],[t_0-1]$. Choose $k_1$ outside the finite exceptional set for the next line argument.

Next move on the $k_1$-fibre, from $t_0$ to $t_2$ near $t_*$ on the desired real sheet. The sheet is available by continuity and the nonzero target ordinate. The same translations keep $[t_2],[k_1],[k_1-1]$ independent. Avoid the thin restrictions on $t$ and the finite exceptions for the final line argument. Ensure $[t_2-1]$ is independent of the three classes, using the fixed span before moving. Remove the finitely many rational images from covers ramified on this $k$-fibre and the closed exclusions. The resulting point $B$ is in the real open. It avoids every cover étale on the first pencil, since the common étale types are excluded by independence of $[t_2],[k_1]$, and disconnected types by the line conditions.

Finally keep $t_2$ fixed. The rational image of a connected étale cover of this elliptic fibre of degree $d$ is empty or a coset of a subgroup containing $dE_{t_2}(\mathbb Q)$. Choosing a rational point on the source gives an isogeny up to translation, and its dual gives the inclusion. Let $N$ be an even common multiple of these degrees. The points $B+jNP$, for integers $j$, stay outside these images and are dense on the same real component as $B$. They preserve the square classes of $k,t_2,t_2-1$. Avoid the thin restrictions on $k$ as above and restore independence of $[k-1]$ from these classes. Each ramified first-pencil cover has only finitely many rational lifts by Faltings, and the disconnected types were avoided by choosing $t_2$. Discard the remaining closed exclusions, still leaving a point in the specified real open.

The four classes $[t_2],[t_2-1],[k],[k-1]$ are independent modulo $C$, and both residual discriminants are nonsquare. The rank calculation applies in both directions. This proves the theorem.

## Verification

The accompanying algebra checks verify the elliptic model, the two sections and a simultaneous rank certificate at $(-55,11,27555)$. The nonthinness and approximation arguments are written proofs.
