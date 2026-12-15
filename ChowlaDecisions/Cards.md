# How many vertices must one random card reveal?

Let an unknown simple graph on $N$ vertices be observed only through the unlabeled graph induced by a uniform subset of $m=m(N)$ vertices. We know $N,m$ and a fixed upper bound $\Delta\ge2$ on maximum degree. Can we reconstruct enough of the graph to recover its zero-error capacity?

**Theorem.** The exact threshold for consistency over bounded-degree hyperfinite families is

$$
 \frac{\log m}{\log N}\longrightarrow 1 .
$$

More precisely, when the displayed condition holds one deterministic estimator returns an $N$-vertex graph differing from the truth in $o(N)$ edges after relabeling, in probability, uniformly on each hyperfinite family of maximum degree at most $\Delta$. The estimator need not know the family or its decomposition bounds. Consequently a single card recovers, with uniform $o(1)$ error, all the following quantities divided by $N$.

* The independence number and the entire sequence $\alpha(G^k)^{1/k}$, uniformly over **all** positive block lengths.
* Shannon capacity and the values of all points of the graph spectrum, uniformly over the spectrum.

If the displayed convergence fails, even estimating just normalized Shannon capacity consistently is impossible. The obstruction already occurs on a hyperfinite family consisting of cycles of bounded lengths and isolated vertices. For every fixed $0<\beta<1$, the obstruction to $m\le N^{1-\beta}$ can itself be realized by two fixed arithmetic graph rules using only translations and residues. For $m=\lfloor N/\log N\rfloor$, the positive result applies to every design in [the arithmetic graph game](Capacity.md), uniformly over the color choices. In fact this last application needs no arithmetic hypothesis, since only the edge geometry matters.

This is an information theorem. Reconstruction may use exhaustive search. Estimating the finite-power values from the reconstructed graph uses only finite enumeration. An algorithm for evaluating unrestricted Shannon capacity does not follow. The count estimator is an inclusion-probability estimator. See Klusowski and Wu on [motif counting](https://arxiv.org/abs/1802.07773) and [estimating component counts](https://arxiv.org/abs/1801.04339) under subgraph sampling. Here the sample size is fixed, the upper bound reconstructs an entire graph up to edit distance and the lower bound separates zero-error capacities. We use the hyperfinite approach of [Newman and Sohler](https://doi.org/10.1137/120890946) and give the local partition argument to make the unknown-family quantifier explicit.

## 1. From a single card to local statistics

For each finite connected simple graph $H$ of order $h$, let $X_H$ count injective edge-preserving maps to the host. Write $p_h=(m)_h/(N)_h$ using falling factorials. Estimate $X_H/N$ by the card count divided by $Np_h$ when $m\ge h$, and use zero otherwise. The estimator is unbiased when defined by division. For fixed $H$ there are $O_{H,\Delta}(N)$ maps by exploration on a spanning tree, and each overlaps only boundedly many others. Disjoint images have nonpositive covariance of inclusion indicators by sampling without replacement. For intersecting images the covariance is at most $p_h$. Thus the variance is at most $C_{H,\Delta}/(Np_h)$, tending to zero since $p_h=N^{-o(1)}$ for each fixed $h$.

Normalize each coordinate further by $h!(1+\Delta)^h$, an upper bound on the host count per site, and clip to $[0,1]$. Order all connected test graphs by size with fixed tie breaking, and use the weighted sum of absolute discrepancies with weights $2^{-j}$ starting at $j=1$. Truncation of the summable tail and the variance bounds show that the discrepancy from the true vector tends to zero in probability uniformly over all degree-bounded hosts. Choose the first degree-bounded graph on $N$ vertices minimizing discrepancy from the estimated vector, in a fixed enumeration. Only tests of size at most $N$ are relevant. The true graph is a candidate, so the two host vectors have vanishing distance by the triangle inequality.

These counts recover every fixed rooted ball frequency by finite linear combinations. For a candidate connected rooted ball, count injective copies, require all missing internal edges to be absent and forbid every neighbor outside the copy of each vertex at distance less than the radius. The last condition concerns edges from interior vertices to outside vertices. Expand the forbidden-edge indicators by inclusion-exclusion. In an actual embedding there are at most $\Delta$ times the ball size such incident edges, so the expansion terminates at this fixed order. For each term group any repeated outside endpoints, require the distinct ones to be new, and count the resulting connected graphs, dividing by ordering multiplicities. The root is summed over all sites. Divide by the number of rooted automorphisms to count each ball once. The distance conditions in the candidate are sufficient because no path of length at most the radius can escape through a boundary vertex. This proves the asserted recovery.

## 2. Local agreement implies edit agreement

Suppose $G_N$ is hyperfinite with a uniform bound on degree, and $G'_N$ has the same degree bound and asymptotically identical fixed-radius ball frequencies. We show directly that the two graphs agree up to relabeling and $o(N)$ edge edits.

Fix $\varepsilon,\tau>0$. By hyperfiniteness there is a fixed $M$ such that $G_N$ can be split into parts of size at most $M$ by removing at most $\varepsilon\tau N/4$ edges. Indeed isolate the vertices of a sufficiently small vertex separator. In any induced remainder with at least $\tau N$ vertices, intersect the parts with the remainder and take connected components. The sum of their boundaries within the remainder is at most $\varepsilon\tau N/2$. At least half the remaining vertices therefore lie in connected sets of size at most $M$ with boundary at most $\varepsilon$ times their size.

Perform the same randomized local procedure on each graph. At each round give fresh independent continuous uniform priorities to all such eligible sets of the current remainder. Select every set with least priority among sets meeting it, record it as a part and remove its vertices. The selected sets are disjoint. There is a constant $L=L(M,\Delta)$ bounding the number of competing sets including the set itself, since all lie within bounded distance. While the remainder of $G_N$ has size at least $\tau N$, each vertex in the covered half has conditional removal probability at least $1/L$. Thus after $r$ rounds its expected remaining fraction is at most $\tau+(1-1/(2L))^r$, by bounding the expectation at the next step by $(1-1/(2L))$ times the present expectation plus $\tau/(2L)$. Take $r$ fixed and large enough to make the bound $2\tau$. Make all remaining vertices singletons.

For fixed $r,M$ the part of each vertex, including whether it was left over, is determined by a bounded ball with independent priorities indexed by connected subsets and rounds. This follows by induction since each round inspects intersecting sets and their immediate boundaries. Hence both graphs have the same expected part frequencies up to $o(1)$ and both have expected leftover fraction at most $2\tau+o(1)$. Each frequency has variance $O(1/N)$ because sufficiently distant tests are independent and each test has only boundedly many nearby tests. Choose realizations attaining all expectations up to $o(1)$. Cuts made at selected sets cost at most $\varepsilon N$ edges in either graph, and the leftovers cost at most $(2\tau+o(1))\Delta N$. Match whole parts of each isomorphism type in the two graphs. Only $o(N)$ vertices remain unmatched. Arbitrarily completing the bijection and then taking $\varepsilon,\tau$ arbitrarily small proves the edit assertion.

This deterministic implication gives the uniform statistical conclusion by contradiction. A sequence with failure probability bounded below would provide realizations with vanishing count discrepancy and a fixed positive edit discrepancy along a subsequence, contradicting the implication. The algorithm does not use $M$ or $r$.

For the arithmetic application, Section 3 of [the affine partition proof](Affine.md) cuts the underlying graph into bounded parts at arbitrarily small edge cost, without inspecting any signs. Deleting edges by any design preserves this property.

## 3. Simultaneous control of every block length

If $a$ vertices are deleted from $G$ leaving a nonempty induced graph $F$, then

$$
 \alpha(G^k)\le\sum_{j=0}^k\binom{k}{j}a^j\alpha(F^{k-j})
 \le\alpha(F^k)(1+a/\alpha(F))^k .
$$

The first bound fixes the positions and values of deleted symbols. The second uses products of independent sets with $\alpha(F^0)=1$. Taking roots, the loss is at most $a|V(F)|/\alpha(F)\le a(\Delta+1)$ for every $k$. Endpoints of the edited edges give a common induced graph after deleting $o(N)$ vertices. Taking limits in $k$ also controls capacity. The deletion bound for spectral points in [the design proof](Capacity.md) gives the remaining claim.

## 4. An indistinguishable pair of cycle unions

Pass to a subsequence with $m\le N^{1-\beta}$ for some fixed $0<\beta<1$. Choose an odd integer $l\ge5$ with $\beta l>1$. Compare equal blocks of $B=l(l+1)$ vertices. A block of the first kind is $l+1$ disjoint copies of $C_l$. A block of the second kind is $l$ copies of $C_{l+1}$.

The two blocks have identical induced cards in distribution at each size $j<l$. To verify this, first count graph homomorphisms from connected simple graphs on at most $j$ vertices. Fix the image of one vertex and lift along a spanning tree to the infinite path with steps $\pm1$. Each remaining edge requires the signed sum around its fundamental cycle to vanish modulo the target cycle length. The absolute sum is at most $j$, strictly smaller than either length, so the condition is exactly zero. The number per fixed root image is therefore identical. Counts multiply across components. Recover injective counts by subtracting maps with nontrivial equality partitions of the domain, inducting on size and treating looped quotients as impossible. Inclusion-exclusion over missing edges gives induced counts. Thus the block laws agree as claimed.

Use $\lfloor N/B\rfloor$ equal blocks of one kind or the other, with identical isolated leftovers. Couple the numbers sampled in each block exactly. The probability that any block supplies at least $l$ vertices is at most

$$
 \lfloor N/B\rfloor\binom{B}{l}(m/N)^l=o(1)
$$

by a union bound over $l$-subsets. Otherwise the unlabeled samples can be coupled identically within every block. Hence the total variation distance of the observed laws tends to zero.

Even cycles have normalized capacity $1/2$ by a maximum independent set and a perfect matching giving a clique partition, also on unions. Odd cycles have a strictly smaller upper bound. Put $c=\cos(\pi/l)$ and let $A$ be the adjacency matrix of $C_l$. The Gram matrix $I+A/(2c)$ is positive semidefinite by the Fourier eigenvalues $2\cos(2\pi j/l)$, with unit diagonal and zeros on distinct nonedges. The squared overlap with the normalized sum is $(1+1/c)/l$. On a disjoint union of $q$ copies use orthogonal blocks and the normalized sum of their handles. Bessel's inequality on product vectors gives capacity at most $qlc/(1+c)$. Isolated leftovers change either normalized value by $o(1)$. The fixed gap $1/2-c/(1+c)>0$ contradicts consistency because a midpoint test would distinguish the two observed laws.

Consecutive $B$-blocks and all cycle edges are definable by fixed residues and bounded translations. Whether a block is complete is visible by testing the existence of its last vertex using the appropriate translation. Thus even this lower bound belongs to the affine model.
