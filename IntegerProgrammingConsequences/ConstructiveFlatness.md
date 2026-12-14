# A single flag witnessing logarithmic subspace flatness

Let $\Lambda\subset\mathbb R^n$ be a full lattice and $K$ a convex body. For every nonzero subspace $W$ spanned by vectors of the dual lattice, write $d=\dim W$, let $P_W$ denote orthogonal projection, and set

$$
R_W=\left(\frac{\det P_W\Lambda}{\operatorname{vol}_d(P_W K)}\right)^{1/d}.
$$

Write $\mu=\inf\{r>0:\Lambda+rK=\mathbb R^n\}$. Volume comparison in the projection gives $R_W\le\mu$.

**Theorem.** Suppose the lattice basis is rational and $K$ is a full-dimensional linear image of a rational polytope given by rational inequalities, with the image map also rational. Let $L$ be the input bit length and $0<\delta<1/2$. In randomized time

$$
2^{O(n)}\operatorname{poly}(L,\log(1/\delta))
$$

one can find, with probability at least $1-\delta$, a strictly descending flag $W_1\supsetneq\cdots\supsetneq W_h\ne0$ of such subspaces with $h\le1+\lfloor\log_2 n\rfloor$, together with positive rational numbers $u_i$ satisfying

$$
u_i\le R_{W_i}\le C u_i,\qquad \mu\le C\sum_i u_i .
$$

Each interval $[2^j,2^{j+1})$ contains at most two of the dimensions. Moreover, the same output satisfies

$$
\mu\le C T_q\left(\sum_i u_i^q\right)^{1/q}
$$

whenever $K=-K$ and its norm has martingale type $q\in[1,2]$ with constant $T_q$. No type parameters enter the algorithm.

Choosing the largest $u_i$ gives a single $W$ with $\mu\le C\log(2n)R_W$ in general and $\mu\le C T_q(\log(2n))^{1/q}R_W$ in the symmetric case. Compare the $O(\log^2(2n))$ constructive estimate in [Augustino and Chakrabarti, Theorem 1.1](https://arxiv.org/abs/2611.41559v1). The algorithm here uses the covering and dual lattice search results of [Letwin, Reis and Rothvoss, version 1](https://hexagonmath.org/2612.01564v1), abbreviated LRR, and the [Poincaré bound of Bizeul, Klartag and Lehec](https://arxiv.org/abs/2610.05474).

## Two thresholds

At a stage in dimension $s$ put the current body $B$ into approximate isotropic position, applying the same linear map to the current lattice $M$. Use fixed constants such that the covariance $\Sigma$ of the uniform law on $B$ lies between $I/2$ and $2I$. Let $c$ be the true centroid. Only the proof uses $c$.

For a lattice $D$ write $\tau(D)$ for the least normalized determinant $\operatorname{nd}(E)=(\det E)^{1/\operatorname{rank}E}$ of a nonzero sublattice, using $\tau(0)=+\infty$. We need two facts in these coordinates.

1. For every nonzero subspace $H$ spanned by vectors of $M$,

$$
\mu(M\cap H,(B-c)\cap H)\le C/\tau(P_H M^*). \tag{1}
$$

Indeed, first take $\Sigma=I$. Apply LRR Lemma 4.3 with $H$ arbitrary in the integration by parts argument of Section 4.3. The parameters $b=1/(2P_B)$ and $r^3=1-3/(4P_B)$ for the Poincaré constant $P_B$ give $b/(1-r)^{3/2}\le4\sqrt{P_B}\le C$. The dual of $M\cap H$ inside $H$ is $P_HM^*$ by primitive basis extension. For general $\Sigma$, apply the estimate after whitening by $\Sigma^{-1/2}$. The restriction from $H$ to its image has singular values in $[1/\sqrt2,\sqrt2]$, so the inverse transpose on the section dual changes every normalized determinant by at most a factor $\sqrt2$ in either direction.

2. Every projection of $B$ onto a space $U$ of dimension $d\ge s/2$ satisfies

$$
c_0^d\le\operatorname{vol}_d(P_U B)\le 128^d. \tag{2}
$$

For the lower bound use the upper density estimate for log-concave marginals in LRR Lemma 3.1. For the upper bound the projected density has at least half its mass within $2\sqrt d$ of the mean by the second moment bound. The ball has volume at most $(2\sqrt{2\pi e})^d$ by Gaussian integration. On a half-sized copy of the image about a point of maximal density the density is at least $2^{-(s-d)}$ times the maximum, by contracting a maximal fiber. Integrating over this copy proves (2).

Apply the LRR block search, Proposition 2.1 and Lemma 2.2, to $D=M^*$. At any rational scale $b>0$ it gives a primitive $N_b\subseteq D$ with

$$
\tau(P_{(\operatorname{span}N_b)^\perp}D)\ge b,\qquad
\operatorname{nd}(N_b/N')\le A b
$$

for each proper primitive $N'\subset N_b$, with $A$ an absolute integer. Here the quotient is the orthogonal projection off the span of $N'$. One can use threshold one on $D/b$, so there is no lower restriction on $b$.

Choose an integer $F>A$. Blocks at scales $b$ and $Fb$ are automatically nested, even if computed independently. Otherwise the projection of $N_b$ off $\operatorname{span} N_{Fb}$ would have positive rank and normalized determinant at least $Fb$. It is obtained by first quotienting by $N_b\cap N_{Fb}$, then projecting further without dropping rank, so its normalized determinant is at most $Ab$. This is impossible.

Run through a geometric progression of ratio $F$. Stop at the first consecutive scales $b,Fb$ with

$$
\operatorname{rank}N_b<s/2\le\operatorname{rank}N_{Fb}.
$$

Use the smaller block to set $H=(\operatorname{span}N_b)^\perp$ and the larger block to report $U=\operatorname{span}N_{Fb}$. Equation (1) bounds the cost of covering the section in $H$ by $C/b$. Equation (2) and $\operatorname{nd}(N_{Fb})\le AFb$ show that the ratio witnessed by $U$ is at least $1/(128AFb)$, since $(P_U M)^*=N_{Fb}$. If $v$ is a power of two with $v\le1/\operatorname{nd}(N_{Fb})<2v$, return $u=v/128$. Then

$$
u\le R_U\le (256/c_0)u,\qquad 1/b\le 256AFu .
$$

The number $v$ is obtained by comparing rational Gram determinants with powers of two.

Continue in the quotient by $H$, of dimension less than $s/2$. Interpreted in the original dual space, the next working space is contained in the just-reported space because $N_b\subseteq N_{Fb}$. For clarity, a stage map from the original space onto the normalized coordinates pulls dual vectors back by its transpose. The reported $W_i$ is the span of the pulled-back large block and its projection ratio equals the stage ratio since isomorphisms of the image preserve this ratio. Later reports have strictly smaller dimension. A reported rank in $[2^j,2^{j+1})$ requires $2^j\le s<2^{j+2}$, proving the multiplicity assertion.

## Summing the costs

To lift a quotient covering of cost $a$ through a section of cost $r$, first subtract $rc$ from the target in the stage space. Lift the quotient representation by a lattice point plus an element of $aB$. Cover the residual in $H$ by a point of $M\cap H$ plus an element of $r(B-c)\cap H$. Restoring $rc$ gives total cost $a+r$. Induction from dimension zero proves the first estimate.

For $K=-K$ all centroids vanish. Whenever $\Gamma+rJ=H$ with $J=-J$, every $w\in H$ is the mean of a random $\gamma\in\Gamma\cap(w+2rJ)$. In fact for each functional one may cover $w+rj$ with $j$ a maximizer on $J$. This gives a lattice point in that finite set whose functional value is at least the value at $w$. Separation proves the convex hull assertion.

Start from a target in the original space. Process stages backwards. The current target projects into the lattice one level below. In the stage space subtract any lattice lift of that projection, giving $w\in H$. Use the preceding unbiased rounding with $J=B\cap H$. The projected error $w-\gamma$ has conditional mean zero given all earlier choices. Lift each outcome to $2rK$ in the original space and subtract the conditional mean of the lift. This subtraction leaves the prescribed stage image unchanged and yields a martingale difference of norm at most $4r$. Subtract it from the current target. The stage image is now integral, as needed to continue. At termination the new target belongs to $\Lambda$. Martingale type bounds the expected $q$-th power of the total error by $T_q^q\sum_i (4r_i)^q$, where $r_i\le C u_i$. Some realization does at least as well. This proves the second estimate.

## Bit lengths and confidence

Here are details ensuring the scales and stage descriptions stay polynomial in the original input length. Use fixed Euclidean coordinates in the original space. A rational polytope lift supplies outer radius $R$ and an inner ball of radius $\rho$ in the image, with $\log(2+R+\rho^{-1})=\operatorname{poly}(L)$, by coordinate optimization and a full-dimensional simplex of projected vertices. These radii persist under all orthogonal projections onto the working spaces. Use the rational position procedure for projected polytopes in [Augustino and Chakrabarti, Appendix B.1](https://arxiv.org/pdf/2611.41559v1). The lift stays fixed, with the current projection composed into its image map. The covariance can be normalized within the indicated factors by constant relative accuracy and rational rounding.

In the original Euclidean metric of each projected space, the uniform covariance eigenvalues lie between $c\rho^2/(s+1)^2$ and $4R^2$. For the lower bound contract the body by $s/(s+1)$ about the endpoint of a width farther from its mean. The copy has constant relative volume and its mean displacement in that direction is at least $\rho/(s+1)$. Jensen's inequality on the copy suffices. Thus the position map and its inverse have operator norms at most $2^{\operatorname{poly}(L)}$ independently of the previous stages.

Before normalization the current dual lattice is $\Lambda^*\cap V$ for a working subspace $V$. Every nonzero sublattice of $\Lambda^*$ has normalized determinant at least the smallest singular value of its input basis matrix, by integral minors. Consequently all current normalized dual lattices have $\tau\ge2^{-\operatorname{poly}(L)}$. A sufficiently small initial scale of polynomial bit length gives the zero block by the quotient bound.

For any current dual lattice $D$, an upper bound on $\operatorname{nd}(D)$ alone could accumulate losses along the chain. Use the smallest singular value bound for ambient dual sublattices and the determinant of the retained block from the preceding stage as follows. The normalized determinant of the retained block is at most $Ab$ by construction. For the next stage only a crossing of **half** the rank is needed. If a block has rank $k<s/2$, then

$$
\det D\ge \tau(D)^k b^{s-k}
$$

by the residual bound. Therefore a crossing occurs by scale $F\max\{1,\operatorname{nd}(D)^2/\tau(D)\}$. For a uniform polynomial bound that avoids squaring at every stage, note that there are at most $1+\lfloor\log_2 n\rfloor$ stages. The initial $\log^+\operatorname{nd}(D)$ is polynomial in $L$, and at each subsequent stage it is at most twice the preceding value plus a fixed polynomial in $L$, accounting also for undoing one position map and applying the next. Thus all crossing scales have polynomial bit length. Only the first crossing is used.

All returned primitive blocks, pulled back to the original dual lattice, consequently have covolume at most $2^{\operatorname{poly}(L)}$. The same holds in integer coordinates of its input basis by the singular value bound. A primitive integer sublattice of this covolume has a polynomial-bit basis. Indeed its maximal minors are bounded by covolume, and Hermite reduction in a nonsingular row minor bounds the remaining entries by Cramer's rule. Recompute bases and projections in original coordinates at every stage. Gram matrices, rational orthogonal projections and lift descriptions then have polynomial length. This controls the input to each normalization and block search independently of the bit lengths of unreduced intermediate bases.

There are polynomially many scales and calls, each taking $2^{O(n)}$ times a polynomial in the input and log inverse error. Allocate the error budget by a union bound over the prescribed call caps, aborting if a size or iteration cap is exceeded. On the event that all subroutines meet their guarantees no such abort occurs. The algorithm outputs a flag and estimates. The martingale argument only proves a bound for that flag.
