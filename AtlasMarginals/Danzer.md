# Joint correlation constraints for Danzer sets

Let $d\ge2$. A Danzer set meets every closed convex body of volume one in $\mathbb R^d$. The question is whether one can have finite upper density, measured in growing balls about the origin. See [Solomon and Weiss](https://arxiv.org/abs/1406.3807) for the finite-net correspondence and [Solan, Solomon and Weiss on affine dynamics](https://arxiv.org/abs/1510.07179) for the obstruction to uniformly bounded counts in all unit-volume bodies.

We give an exact reduction to a stationary law with additional symmetries. At minimum intensity its second-order statistics, when finite, are exactly those of a Poisson process. Nevertheless some higher joint statistic of bounded order must have large mass at every large scale. The argument permits singular correlations. Existence of the law remains open.

## A minimizing law

Suppose some finite upper density is possible. Let $\lambda$ be the infimum of such densities, using volume as denominator. Then there is a stationary simple locally finite point process supported on Danzer sets of intensity $\lambda$, invariant also under every upper triangular determinant-one matrix with positive diagonal. Conversely a stationary Danzer process of finite intensity gives a finite upper density example.

Indeed take uniform translates by vectors in growing centered balls of a fixed example of upper density $L$. For each nonnegative continuous compactly supported test function $f$ the limsup of the expected integral is at most $L\int f$, by enlarging the averaging ball by the support radius. These bounds give tightness for vague convergence of locally finite counting measures allowing multiplicities. Explicitly bound the counts on each closed integer ball by a continuous majorant and Markov's inequality with summable error probabilities. The resulting simultaneous local bounds give relative compactness by diagonal extraction. The hit condition for a fixed compact body is closed by upper semicontinuity of the count there, hence the intersection of **all** hit conditions is closed. Every limiting law is stationary by the negligible relative volume of the boundary layers, and the intensity bound passes by lower semicontinuity of expected nonnegative integrals.

The stationary laws with those hit conditions and intensity at most $L$ form a compact convex set by the same argument. Taking decreasing bounds approaching $\lambda$ gives a nonempty such set at $\lambda$. The triangular group acts continuously and affinely on it by pushforward, since stationarity and Lebesgue volume are preserved. It fixes a law. Indeed a commuting family of continuous affine self-maps of a compact convex set has a common fixed point by averaging iterates, induction for finite families and compactness. Apply this first to the last nontrivial derived subgroup and then to successive quotients on the common fixed sets, which are invariant by normality. The group is solvable since its commutator lies in the unitriangular group.

By the spatial pointwise ergodic theorem for translations over balls, a stationary counting measure of finite intensity has an almost sure density with expectation its intensity. One can apply the theorem to the count in a translated unit cube, then squeeze ball counts using radii shifted by the cube diameter. Applying this also to the support process after deleting multiplicities proves the converse and shows that at the infimum both densities equal $\lambda$ almost surely. Thus the expected multiplicity excess is zero and the law is simple. Necessarily $\lambda\ge1$ by counting in one body.

## A test without higher moments

Take any stationary Danzer law of finite intensity $\lambda$. Fix an integer $m>2\lambda$, put $a=2^{-m}$ and $\eta=a/(2\lambda)$. Inside a volume-one box of length $R$ split the long interval into $m$ equal parts and keep the closed central fraction $1-\eta$ of each part, forming boxes $B_i$. The void events $E_i$ have probabilities at least $1-\lambda/m$, so the product of the probabilities exceeds $a$. Yet their intersection has probability at most $\lambda\eta$ since the deleted gaps must then contain a point. Telescoping successive products shows that for some $2\le i\le m$,
$$
 \operatorname{Cov}\left(1_{\cap_{j<i}E_j},1_{E_i}\right)
 \le -a/(2(m-1)).
$$
The two observation regions have volumes at most one and distance at least $\eta R/m$. This rules out uniform mixing for such regions even when the regions may only be unions of a bounded number of parallel boxes. For the triangular invariant law with axis-parallel boxes one index works at every length by diagonal scaling.

## Pair rigidity

For the minimizing law assume local second moments finite. The expected counting measure of ordered distinct pairs in coordinates $(x,y-x)$ factors by stationarity as $dx\,\nu(dz)$. The locally finite measure $\nu$ is triangular invariant, even by exchange of the points, and has no atom at zero. Its restriction to $z_d=0$ vanishes since the whole hyperplane can be contracted by the diagonal subgroup, forcing any mass in a ball there into the origin. On either open half-space upper triangular shears translate the first $d-1$ coordinates by any fixed vector times $z_d$. In coordinates $(z'/z_d,z_d)$ the measure thus factors into Lebesgue measure in the first variable and a measure in the last. Equivalently in original coordinates it has form $dz'\,\sigma(dz_d)$. Scaling $z_d$ by $s>0$ while scaling horizontal volume by $1/s$ gives $\sigma(sA)=s\sigma(A)$. Hence $\nu=c\,dz$ by uniqueness of Haar measure on the multiplicative half-line applied to $\sigma(du)/|u|$, and evenness.

The ball densities converge in $L^2$ to $\lambda$ as well. Apply the mean ergodic theorem to unit cube counts, whose averages also converge almost surely to $\lambda$. The squeeze by shifted radii again gives the claim. For a ball of volume $V$, the expected square of its count divided by $V^2$ is $\lambda/V+c$. Thus $c=\lambda^2$.

## A forced higher correlation on every large annulus

Choose any odd $M$ with
$$
 \sum_{j=0}^M(-\lambda)^j/j!>0.
$$
Such a choice exists with $M=O(1+\lambda)$ by Taylor's theorem and the factorial bound $n!\ge(n/e)^n$. Either the minimizing law has infinite $M$-th count moment on a bounded ball, or the following holds.

Write $\alpha_j$ for the expected counting measure on ordered distinct $j$-tuples and define the factorial cumulant measures $\kappa_j$ recursively by
$$
 \alpha_j=\sum_{\pi}\bigotimes_{B\in\pi}\kappa_{|B|},
$$
using all set partitions and placing factors on their indicated coordinates. Thus $\kappa_1=\lambda\,dx$ and $\kappa_2=0$. In coordinates $(x_1,z_2,\ldots,z_j)$ with $z_i=x_i-x_1$, write $\kappa_j=dx_1\,\gamma_j(dz)$ by stationarity. This factorization works for signed measures by applying translation invariance to their positive and negative parts.

**Claim.** For some $3\le j\le M$, $1\le r\le\min(j-1,d-1)$ and constants $b,B,c>0$, for every $R\ge 2$,
$$
 |\gamma_j|\left\{z:bR\le\max_i |z_i|\le BR\right\}\ge cR^{dr}.
$$
If almost surely the projection onto the last $d-1$ coordinates has no three collinear points (counting coincidences as collinear), one can take $r\ge2$ when $d\ge3$.

Let $D$ be a centered volume-one ball. If all $\kappa_j(D^j)$ vanished for $3\le j\le M$, the factorial moments of its count through order $M$ would equal $\lambda^j$. The odd Bonferroni bound would then give strictly positive void probability. Thus some indicated $\gamma_j$ has positive variation on bounded configurations. It gives no mass to coincidences since the original factorial measures avoid them and products on different blocks have diffuse one-point marginals locally by stationarity. Under the additional no-collinearity hypothesis it also avoids triples collinear in that projection. Indeed within one block this holds by the hypothesis, while for triples divided among blocks an independently translated singleton of the triple projects onto a prescribed line with probability zero. These assertions follow by expanding the recursion into products of factorial measures.

Every pair of points has distinct last coordinates almost surely by the pair formula. Products of factorial measures retain this property by diffuse projected marginals on bounded sets. Hence on a bounded set $A$ of finite positive variation we may select $r\ge1$ displacement columns whose projections onto the last $d-1$ coordinates have $r$-volume at least $\delta>0$. Under the extra hypothesis take two. Bound all original lengths on $A$ by $B_0$.

Write $z_i=(s_i,p_i)$ with $s_i$ its first coordinate. For each $w\in[0,1]^{d-1}$ use the upper triangular map
$$
 T_w(s,p)=(R^{-(d-1)}s+R w\cdot p,Rp).
$$
The reduced measure and its variation are invariant under simultaneous application of $T_w$, by the determinant-one change in the anchor coordinate and uniqueness of the factorization. Thus every $T_w A$ has the same positive mass. Each lies in the claimed annulus for suitable fixed $b,B$, since the selected projected columns after expansion have volume at least $\delta R^r$.

For a fixed output tuple $(a_i,q_i)$ in the union, admissible $w$ satisfy
$$
 |a_i-w\cdot q_i|\le B_0 R^{-(d-1)}
$$
for all selected columns. The map to the $r$ scalar products has $r$-Jacobian at least $\delta R^r$. Integrate along its kernel, whose slices in the parameter cube have uniformly bounded volume, to see that admissible parameters have volume at most $C R^{-dr}$. Averaging the common positive mass over the cube and using Tonelli gives the claimed bound. $\square$

The argument uses a common law for all the affine images and a common tuple for all the shear constraints. Bounds for unrelated configurations in separate shapes would not justify the averaging. In particular, if the relevant count moments exist, subvolume growth of the total variations on balls through order $M$ is impossible for the minimizing law. Neither finite intensity nor the pair calculation controls these higher variations, so the obstruction alone does not decide existence.
