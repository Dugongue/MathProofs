# Quantitative Fourier cancellation after observing a point of a copy

We give a quantitative form of the [conditional cancellation argument](../ErdosConditionalObservations/ConditionalCancellation.md) when the host has a power modulus in measure. Its mechanism is a random family of affine maps. The estimate is in operator norm, allowing the test and the underlying law to be chosen after the random maps are fixed.

Take a bounded infinite pattern $A\subset\mathbb R$, a compact host $K$ and a closed bounded scale interval $I$ separated from zero. Suppose the infimum $c$ of lengths of open sets hitting every copy $x+tA\subset K$ with $t\in I$ is positive. Write $h_{b,d}(y)=b+\exp(d)y$ and $e(z)=\exp(2\pi i z)$. Assume for some $0<\alpha\le1$,
$$
 \sup_{|b|,|d|\le r}|K\setminus h_{b,d}^{-1}K|=O(r^\alpha)
 \quad(r\downarrow0).
 \tag{1}
$$
For example if $K$ is a compact interval with open gaps of lengths $l_j$ removed, it suffices that $\sum_j\min(l_j,r)=O(r^\alpha)$, by summing the changes near the endpoints of each gap and bounding the displacement on the original interval.

**Theorem.** For every $0<\beta<\alpha$, every compact band $J$ containing $I$ in its interior and avoiding zero, and each countable set of anchors $a\in\overline A$ with positive weights $w_a$ summing to one, there is one probability $\mu$ on copies in $K$ with scales in $J$ such that for $Y_a=x+at$ and $L=\log|t|$,
$$
 (Y_a)_*\mu\le\frac{4}{c w_a}\,dy,\qquad
 \left\|\frac{d(Y_a)_*(e(vL)\mu)}{dy}\right\|_2
 \le C w_a^{-1}(1+|v|)^{-\beta/2}.
 \tag{2}
$$
The constant $C$ is independent of the anchor and the real frequency. The joint probability may depend on $\beta$. The second bound means that the phase remains small against every test of the exact observed point of unit $L^2$ norm.

Consequently the log scale set in $J$ has Fourier dimension at least $\alpha$ whenever the cost on $I$ is positive. More locally, for almost every observed point under its marginal, the conditional log law has finite $s$-energy for every $s<\beta$ with $s>0$. Indeed if the marginal density is $f$, the density in (2) is $f$ times the conditional Fourier transform up to sign. Square and integrate against $|v|^{s-1}\,dv$, then apply Tonelli and the Fourier formula for Riesz energy. The latter follows by expressing $|x|^{-s}$ as a positive mixture of Gaussians and using Fourier inversion on each Gaussian. On $f>0$ the result follows by division by $f^2$. Hence an obstruction at even one prescribed anchor on almost all bases suffices to force zero cost if its log fibres have dimension strictly below $\beta$. These conclusions require (1).

## An affine averaging estimate

Fix a bounded closed interval $B$ with nonempty interior containing $K$, a small square $[0,r]^2$ in map coordinates, and a bounded interval $B'$ containing all images of $B$ by the maps in the square. Choose integers $b\ge2$ and $m\ge2$ so that
$$
 \beta<\tau=\log_b m<\alpha .
$$
There is a probability $\rho$ on that square, supported by a tree of at most $m^n$ squares of side $r b^{-n}$ at level $n$, such that
$$
 T_v F(y)=\int e(vd) F(u+\exp(d)y)\,d\rho(u,d),
 \qquad \|T_v\|_{L^2(B')\to L^2(B)}
 \le C(1+|v|)^{-\beta/2}.
 \tag{3}
$$
The construction uses the same type of random subdivision as in fractal Fourier estimates. Compare [Shmerkin and Suomala](https://arxiv.org/abs/1409.6707). We give the operator argument in detail.

For a square of side $s$ use normalized area in place of $\rho$, obtaining $T_{v,S}$. Its integral kernel in variables $y,z$ is
$$
 s^{-2}\int_{d_0}^{d_0+s} e(vd)
 1_{[u_0,u_0+s]}(z-\exp(d)y)\,dd.
$$
For each $y,z$ the range in the integral is an interval, possibly empty. Hence the kernel is bounded by $C s^{-1}\min(1,1/(s|v|))$, interpreted by continuity at zero frequency. Its support satisfies $|z-u_0-\exp(d_0)y|\le C s$. By integrating the absolute kernel in either variable and by integrating its square, respectively, the operator and Hilbert–Schmidt norms are at most
$$
 C M(s,v),\qquad C s^{-1/2} M(s,v),\qquad M(s,v)=\min(1,1/(s|v|)).
 \tag{4}
$$

Subdivide each square into $b^2$ equal squares and choose $m$ children independently uniformly with replacement. Keep repetitions as separate branches, with independent futures. Give each node at level $n$ mass $m^{-n}$ distributed uniformly on its square. These probabilities converge weakly to the distribution of the limiting point on a uniformly sampled branch, by uniform continuity of test functions. Write $T^{(n)}_v$ for their operators. Conditional on level $n$, the increment is the average of $L_0=m^{n+1}$ independent centered operators $Z_i$, each a child operator minus its parent's operator. Put $s=r b^{-n-1}$. By (4) each $Z_i$ has the bounds there with doubled constants.

For every integer $k\ge1$ the average $Z=L_0^{-1}\sum Z_i$ satisfies
$$
 \mathbb E\|Z\|^{2k}
 \le \mathbb E\operatorname{tr}((Z^*Z)^k)
 \le s^{-1}(Ck)^{2k}M(s,v)^{2k}L_0^{-k}.
 \tag{5}
$$
Indeed a word in the expanded trace with any singleton index has expectation zero by centering. A word without a singleton uses at most $k$ labels. There are at most $(2k)^{2k} L_0^k$ such words by coding the partition of positions and then the labels. Each absolute trace is bounded by two Hilbert–Schmidt norms times the remaining operator norms, by Cauchy–Schwarz for Hilbert–Schmidt operators. This proves (5).

With $k=n+1$, Markov's inequality gives almost surely for all sufficiently large $n$
$$
 \|T^{(n+1)}_v-T^{(n)}_v\|
 \le C(n+1)^2 m^{-(n+1)/2} M(r b^{-n-1},v)
 \quad (|v|\le b^{4(n+1)}).
 \tag{6}
$$
In detail use a mesh of spacing $b^{-8(n+1)}$ on the displayed range. The failure probability at a mesh point is bounded by $s^{-1}(C/(n+1))^{2(n+1)}$, summable even after multiplication by the mesh cardinality. The operator norms of the frequency derivatives are uniformly bounded by Minkowski's inequality since $d$ is bounded and the maps have bounded inverse Jacobian. Mesh errors are absorbed into (6) and $M$ is comparable at neighboring frequencies.

For $R=|v|$ large, start at $n=\lceil(\log_b R)/4\rceil$. The initial average has norm $O(b^n/R)$ by (4). Sum (6) from there. Up to $b^{n+1}\le R$ the bounds sum to $O((1+\log R)^2 R^{-\tau/2})$ by a geometric series since $\tau<2$. Beyond that scale use $M\le1$ and sum the decreasing geometric bound. For continuous $F$ weak convergence identifies the limit pointwise with $T_v F$, and the estimate extends to $L^2$ by density and the uniform Jacobian bound. Absorb the logarithms using $\beta<\tau$ to obtain (3).

## Retaining all images of a common copy

Take $r$ small enough that every slope multiplier in the square sends $I$ into $J$. Assign the lower left corner map to each node, beginning with the identity. For parent $h$ and child $h'$ at depth $n+1$,
$$
 |h^{-1}K\setminus (h')^{-1}K|
 \le C (r b^{-n})^\alpha
$$
by applying (1) to $h'h^{-1}$ and changing variables. The total over all edges is at most $C r^\alpha m\sum_{n\ge0}(m/b^\alpha)^n$. Take $r$ so small this is below $c/2$ and cover the differences by an open deletion of length less than $c/2$. Every point of $K$ outside the deletion is carried into $K$ by every node, hence by every limiting map by closedness. The support of $\rho$ is contained in the compact set of limiting maps.

On the copies in $K$ at scales in $I$ missing this deletion there is a probability $\sigma$ with anchor densities at most $4/(c w_a)$, by the separation argument of [Conditional cancellation, Section 1](../ErdosConditionalObservations/ConditionalCancellation.md). The remaining cost exceeds $c/2$. Average its images under the maps of $\rho$, acting by composition on the left, to obtain $\mu$. These maps expand length, so the marginal bounds persist. For a test $F$ we have
$$
 \int F(Y_a)e(vL)\,d\mu
   =\int e(vL)\,T_v F(Y_a)\,d\sigma .
$$
The right side has modulus at most $(4/(c w_a)) |B|^{1/2}\|T_vF\|_2$ by the marginal estimate. Now use (3) and duality. This proves (2).

The construction spends the host's continuity budget on the tree edges. No uniform positive power in (1) is assumed for arbitrary compact sets.
