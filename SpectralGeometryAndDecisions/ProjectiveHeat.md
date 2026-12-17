# Heat on projective surfaces, curve covers and finite approximations

## 1. The finite-cover criterion

Let $M$ be a closed connected Riemannian manifold, $X$ its universal cover and $G$ its fundamental group. Write $k_t$ for the heat kernel of $X$ and $Z_X(t)$ for its diagonal integrated over a fundamental domain. For a connected finite cover $Y\to M$ write $Z_Y(t)$ for the ordinary heat trace divided by the degree of the cover.

For **any one** positive time the following are equivalent.

* $G$ is residually finite.
* $\inf_Y Z_Y(t)=Z_X(t)$.
* The analogous equality of infima holds for the diagonal at one fixed point of $M$, allowing all choices of a lift in $Y$.

In the negative case, on each compact interval of strictly positive times there is a common strictly positive additive gap at every point, for all finite covers, regular or otherwise.

Here is a proof. For a lift $z$ in $X$ a diagonal on $Y$ is

$$
\sum_{h\in H} k_t(z,hz)
$$

for an appropriate conjugate $H$ of the corresponding finite-index subgroup. This follows by projection of Brownian motion and the sheet-sum calculation of [the heat theorem](Heat.md). No effectivity assumptions are needed. All such sums are bounded by the compact base diagonal.

If $G$ is residually finite, a descending sequence of finite-index normal subgroups can be chosen excluding each nonidentity element eventually. Along it the terms decrease to the identity term after summation by domination at each point. Normality gives the same sum at each lift over a given point. Dominated convergence under the base integral proves the trace assertion. This is the heat version of the finite-cover approximation principle, related to the residual tower framework of W. Lück, *Approximating $L^2$-invariants by their finite-dimensional analogues*, Geom. Funct. Anal. 4 (1994), 455–481.

If residual finiteness fails, fix $1\ne g$ killed in every finite quotient. Since the core of each finite-index subgroup has finite index, $g$ belongs to every such conjugate $H$. Pick a compact set $F\subset X$ projecting onto $M$, using finitely many relatively compact lifted patches. For $0<a\le b$ the minimum of $k_t(z,gz)$ for $z\in F$ and $a\le t\le b$ is strictly positive by continuity and positivity. This lower bounds every excess above the identity term, since arbitrary choices of the lift can be handled by changing $H$. Integration and averaging over lifts prove the trace gap. More generally, intersecting all finite-index normal subgroups gives a regular cover whose diagonal and normalized trace are exactly the two infima by the same descending argument.

## 2. An algebraic Kähler metric with noncomputable universal heat

Assume the projective surface theorem of X. Peng, [A universal Kähler group](https://hexagonmath.org/pdf/2612.02782v1), Theorem 1.1. There exists a smooth projective surface over the algebraic numbers with the following properties for a projectively induced metric.

* Its universal-cover heat diagonal at every computable point and positive computable time has the halting degree, as does the trace per fundamental domain.
* Its finite covers all have computable heat traces individually with the lifted metric. Even allowing every finite cover, the normalized traces stay uniformly above the universal-cover trace on each compact positive time interval.
* There is a smooth very ample curve on the surface such that the connected inverse image of this curve in the universal cover, with its induced metric, also has noncomputable diagonal and normalized heat trace with exactly the halting degree. The universal cover of the curve itself has computable corresponding values.

To see that algebraic coefficients are available, embed the surface in projective space and use the Hilbert scheme for its Hilbert polynomial over the rationals. The open locus of smooth fibers is defined over the algebraic numbers. Stratify its reduction into smooth locally closed varieties over the algebraic numbers by repeatedly removing smooth loci. At the specified complex point of its stratum use étale coordinates and a small analytic inverse neighborhood. Points with algebraic coordinates in the target can be taken arbitrarily close. Every point of the zero-dimensional fiber of an étale map over an algebraic point is algebraic. Over a sufficiently small connected neighborhood the smooth proper family is differentiably locally trivial by Ehresmann's theorem. Thus an algebraic fiber has the same fundamental group. This argument is existential and does not claim to find the equations from a presentation.

Realize complex projective space as the rank-one Hermitian projectors of trace one via $[z]\mapsto zz^*/(z^*z)$. The projector metric induced by the Euclidean Hilbert–Schmidt pairing is a fixed positive multiple of the Fubini–Study metric by unitary invariance. The projective subvariety gives a compact real algebraic submanifold. On each patch with a positive diagonal entry one recovers affine coordinates by dividing the corresponding column by that entry. Conversely the homogeneous defining equations can be imposed on every column, since every nonzero column spans the represented line. The smooth chart descriptions are algebraic. The heat theorem applies directly.

The fundamental group has complete word problem by Peng's Corollary 1.2. It also contains a copy of Higman's infinite group without nontrivial finite quotients. Hence the gap criterion applies. For any given finite cover its subgroup membership test is a finite permutation computation with the covering action supplied, so the sheet-sum algorithm computes each diagonal with a chart marking, and the finite sum of integrated marked diagonals computes the full trace. This uses the general subset version of [the heat theorem](Heat.md). It avoids any need to compute projective equations for the cover.

Choose a smooth very ample section defined over the algebraic numbers by Bertini. Its fundamental group maps onto that of the surface by Lefschetz. Thus the inverse image in the universal cover is connected, corresponding to the kernel of this epimorphism. This kernel is computably enumerable and membership has the degree of the surface word problem. In one direction substitute the fixed images of generators. In the other substitute fixed lifts of surface generators. Its sheet sum gives the regular curve cover in the claim. The curve's own fundamental group has decidable word problem, proving the contrast.

There is a sharp complex dimension threshold among smooth connected projective varieties over the algebraic numbers with projectively induced metric, conditional on the stated input. In dimensions zero and one the universal-cover heat diagonal at computable data is computable. The dimension-two example gives the reverse behavior. Products with projective spaces and the Segre embedding give the same word problem in every higher dimension.

## 3. The curve orbit as an obstruction to finite approximation

Apply the construction in [universal orders on simple curves](Curves.md) on this same algebraic surface, choosing the two divisors, the perturbation and its sufficiently small nonzero parameter over the algebraic numbers. Each simple curve in the orbit has trivial monodromy in every intermediate finite cover of the surface. Its monodromy in the connected inverse image of the very ample curve can have precisely the orders of the given schedule. At one fixed time the diagonal on that infinite curve cover suffices as an oracle to decide, for any of the orbit curves and any positive $k$, whether its $k$-fold traversal closes. Indeed the word to test is computable from the fixed mapping class and $k$, and the sheet-membership algorithm uses only this one diagonal. This consequence is a Turing reduction, with no precision bound asserted.
