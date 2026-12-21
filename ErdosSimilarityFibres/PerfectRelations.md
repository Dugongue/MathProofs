# Removing copies by null relations of arbitrary arity

Use the affine group $\mathcal G$ of the real line and write $g=(x,t)$ for $y\mapsto x+ty$, with $t\ne0$. Composition is from right to left. For $r\ge2$ the relative configuration map is
$$
 R_r(g_1,\ldots,g_r)=(g_2g_1^{-1},\ldots,g_rg_1^{-1}).
$$
Simultaneously multiplying all arguments on the right by a common element leaves $R_r$ unchanged. Null sets in group powers refer to ordinary Lebesgue measure in affine coordinates.

The starting points are the affine product construction of theopavlove in [Left to Solve note 2496185](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R1.H2&since=0) and the countable independence test in [Infinite configurations](InfiniteConfigurations.md). The measure form of Mycielski's theorem converts null relations to perfect sets of simultaneous witnesses. See [Todorčević, Introduction to Ramsey Spaces, Theorem 6.40](https://press.princeton.edu/books/paperback/9780691145426/introduction-to-ramsey-spaces). We include the needed selection argument. See also [Perfect affine families](PerfectAffineFamilies.md) for a selection uniform over a positive-measure set of base points and for an example separating countably infinite from perfect independent sets. That version allows additional dependence on the base point. Here we use the same probability on changes of variables for every inner copy and then control the barycentre of the resulting distributions.

**Theorem.** Let $K\subset\mathbb R$ be compact of positive measure and let $A\subseteq\mathbb R$. Suppose $\{g:gA\subseteq K\}$ is covered by countably many analytic sets $S_i\subseteq\mathcal G$. For each $i$ prescribe null sets $N_{i,r}\subseteq\mathcal G^{r-1}$, one for each $r\ge2$. Assume no $S_i$ contains a nonempty perfect set $P$ such that
$$
 R_r(g_1,\ldots,g_r)\notin N_{i,r}
$$
for all $r\ge2$ and every ordered tuple of pairwise distinct elements of $P$. Then for every $\varepsilon>0$ there exists a compact $E\subseteq K$ with $|K\setminus E|<\varepsilon$ containing no nonconstant affine copy of $A$.

One may take every relation except one empty. Even in arity two it suffices to rule out perfect independent sets, allowing countably infinite ones. The same proof applies to log absolute scales alone, replacing the affine group by the additive real line, the action by $a\cdot y=e^a y$, and the relative configuration by ordinary differences.

## A measure on changes of variables

Enlarge the null sets to Borel null sets. Choose independent random affine maps $h_j$ with absolutely continuous laws in sufficiently small open neighbourhoods of the identity. Their sizes can be chosen deterministically as follows. For all binary words of length $j-1$, let $P$ denote the ordered product of the corresponding $h_l$ with bit one, in increasing order from left to right. We keep the constraints $P y\in K$ and add $P h_j y\in K$. For each $P$, this costs at most
$$
 |P^{-1}(K)\setminus h_j^{-1}P^{-1}(K)|.
$$
Take the coordinate distances of the $h_l$ from the identity below $2^{-l-4}$ throughout. Then all $P$ range in a fixed compact set of transformations whose slopes stay bounded away from zero. By continuity in measure of affine images of compact sets, uniform on compact parameter sets, the last display can be made less than $\varepsilon\,2^{-2j-1}$ for every $P$. For completeness, approximate the indicator of $K$ in $L^1$ by continuous compactly supported functions and use the uniform Jacobian bounds and uniform convergence of the transformed continuous approximants. This proves the required uniformity. There are at most $2^{j-1}$ constraints at this stage. The resulting compact intersection $E$ has total loss below $\varepsilon$ for every realization.

For $w\in\Omega=\{0,1\}^{\mathbb N}$ put $P(w)=\prod_{j\ge1}h_j^{w_j}$ in the indicated order. The products converge uniformly, since slopes are products of factors with summable deviations from one and translations are sums of uniformly bounded prefix slopes times summably small increments. Hence $P$ is continuous and $P(w) E\subseteq K$ for every $w$.

Give $\Omega$ fair product probability. For $r$ independent sequences $w_l$, almost surely for each $l$ there exists an index $j_l$ where exactly $w_l$ among these sequences has bit one. Indeed each index has probability $2^{-r}$ of that prescribed column and the columns are independent. Fix such sequences, choose the first such indices, and condition on all random affine factors except those $r$ indices. Each $P(w_l)$ is now a fixed left and right translate of $h_{j_l}$ and does not depend on the other distinguished factors. The joint law is absolutely continuous. The map
$$
 (g_1,\ldots,g_r)\mapsto(g_1,R_r(g_1,\ldots,g_r))
$$
is a smooth diffeomorphism. Thus the relative configuration misses every prescribed null set of that arity almost surely. It also misses coincidences, which can be added to the null sets.

By Fubini and countability, fix a realization of the $h_j$ for which these conclusions hold at almost every input tuple at each arity. Suppose $gA\subset E$. The continuous map $w\mapsto P(w)g$ sends $\Omega$ into the union of the $S_i$. Since analytic subsets of Polish spaces are universally measurable, some preimage has positive probability. Choose a compact positive-probability subset $B$ of that preimage. By right invariance the same full-measure configuration conclusions hold for tuples sampled from the normalized restriction to $B$.

## Selecting a perfect set

Here are details of the measure selection step for this setting. Let $\mu$ be the normalized probability on $B$, which has no atoms. For each $r\ge2$ let $G_r\subseteq B^r$ be the Borel set of good input tuples for the chosen piece, including the requirement that the image entries be distinct. It has full $\mu^r$ measure.

Construct nested disjoint binary cylinders relative to $B$ of positive measure, two children of each parent, with diameters tending uniformly to zero. Start with $B$ at level zero. At level $n$ we maintain for every tuple of distinct level-$n$ nodes of arity $2\le r\le n$ a compact subset of $G_r$ having relative product probability at least $1-\gamma_n$ on that tuple of cylinders. For tuples with distinct parents which already have a compact constraint, retain that same compact constraint. Choose $\gamma_n>0$ so small that
$$
 \gamma_n\sum_{r=2}^{n} (2^{n+1})^r<1/2.
$$

To pass to the next level select two independent sample points per parent from its conditional measure, independently across parents. With positive probability every child tuple inheriting a constraint lies in that compact set, by the displayed union bound. Almost surely these points are distinct and each such tuple inside its compact set is a density point for refining product cylinders. The latter assertion follows by martingale convergence for the finite prefix partitions, which generate the Borel sets, applied to the finitely many compact indicators. Fix such a choice and refine to sufficiently small disjoint cylinders around the points at a common depth. All inherited constraints have relative probabilities at least $1-\gamma_{n+1}$. For new tuples pick compact subsets of $G_r$ with that relative probability by inner regularity and the full-measure property. This completes the induction.

Every tuple of distinct limiting paths eventually occupies distinct nodes and thereafter inherits a fixed compact constraint. Since the diameters tend to zero and the constraint meets every descending product, the limiting tuple lies in it. The paths form a Cantor set, and the map $w\mapsto P(w)g$ is injective there by the pair condition. Its image is a nonempty perfect subset of $S_i$ meeting all the required conditions. This contradicts the hypothesis and proves the theorem. $\square$


## Testing the coordinate distributions as well

Here is a combination with the weighted distribution method of lings520, [Left to Solve note 2892200](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R2.H2&since=0). Assume $A$ is countably infinite. Write $\pi_a(g)=g(a)$. Keep the countably many null relations above, including coincidences.

**Sufficient condition.** Suppose there is no probability distribution on probabilities $\nu$ carried by the space of copies in $K$ and having both properties below.

1. For almost every $\nu$ and all $i,r$, the product law $\nu^r$ gives zero mass to the preimage of $N_{i,r}$ under $R_r$.
2. For every $a\in A$ the coordinate distribution of the barycentre is absolutely continuous with respect to Lebesgue measure, with bounded density allowed to depend on $a$.

Then one can remove all copies by a compact restriction losing arbitrarily little measure. One may restrict this test further to distributions supported on probabilities carried by a common compact band $1/M\le |t|\le M$ for some finite $M$. It is enough to rule out such distributions for every $M$.

To prove the condition, suppose some measure loss $\eta>0$ is unavoidable. Use the random product construction with loss below $\eta/2$, fixing a good realization and the resulting compact $E$. On some compact band the cost $c$ of hitting copies in $E$ by relatively open subsets of $E$ is positive, since otherwise we could hit all bands with total loss below $\eta/2$. The space $X$ of copies on this band is compact in affine coordinates by closedness and the bound on translations from any one point of $A$.

Take positive weights $w_a$ summing to one. There is a probability $\mu$ on $X$ with
$$
 \sum_{a\in A}w_a(\pi_a)_*\mu\le c^{-1}\,{\bf 1}_E\,dy.
$$
Indeed for nonnegative continuous $f$ on $E$, the superlevel above $c^{-1}\int_E f+\epsilon$ has length below $c$ for every $\epsilon>0$. Some copy avoids it, so the minimum of $\sum_a w_a f(\pi_a(g))$ over $X$ is at most $c^{-1}\int_E f$. This weighted function is continuous by uniform convergence. For finitely many tests the convex hull of their simultaneous value vectors meets the coordinatewise lower orthant bounded by the respective integral estimates. Otherwise strict separation of the compact convex hull from the orthant gives a nonnegative linear combination contradicting the single-test assertion. Compactness of probabilities on $X$ now gives one probability satisfying all tests, proving the inequality.

For $g$ sampled by $\mu$, let $\nu_g$ be the law of $P(w)g$ under fair bits. This varies continuously in $g$ in the weak topology. All these probabilities are carried by copies in $K$ inside a fixed enlarged compact band. Each has the null-relation property by right invariance. The coordinate distribution at $a$ of their barycentre is the average of $(P(w))_*((\pi_a)_*\mu)$, with density bounded by $2/(cw_a)$ since slopes are at least $1/2$. This proves the test by contradiction. It does not assert absolute continuity for each individual conditional measure. $\square$

## Scope of the perfect set test

The set $U$ of [Affine product patterns at density points](AffineDensity.md) satisfies the opposite configuration property. Given any countable list of null relations, use the thresholds there for $m_j=2$ to restrict our random $h_j$ and set $D_j=\{e,h_j\}$. Every product can then be followed by a common right factor to land inside $U$. The Fubini and perfect selection argument above works unchanged. Consequently even a countable analytic cover of $U$ by pieces with the exclusions in the theorem is impossible. But any barycentre carried by these implanted copies alone has all its coordinates on the null set $F$ from that construction and therefore cannot satisfy property 2. The distributional criterion distinguishes these effects.
