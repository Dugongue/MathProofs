# Random maximal packings in arbitrary complete doubling spaces

**Theorem.** Suppose every closed ball of a complete metric space $X$ is covered by at most $D$ balls of half the radius. For every $m>0$ there is an isometry-invariant random locally finite set $S$ with the following properties almost surely.

* Distinct points are at distance strictly greater than $m$.
* Every point of $X$ is within distance $m$ of $S$.

Restrictions to any two Borel sets at distance greater than $C(D)m$ are independent. In particular the set is a maximal packing in the sense of the first condition. Neither transitivity nor a specified volume measure is required.

We extend the [finite-range net construction](../FiniteRangeNets/Proof.md). Two issues arise in a general space. There may be isolated points, and a closed ball can contain a relatively open piece of zero ambient measure. We use repeated trials at the starting scale and open balls for the final filling.

## An invariant sampling measure

Assume $X$ nonempty. Closed bounded balls are totally bounded by iteration and compact by completeness. Hence $X$ is separable by exhaustion. Let $G$ be the group of surjective isometries with uniform convergence on compact sets. For a base point $o$, the set of isometries moving $o$ by at most $r$ is compact. Indeed the images of each fixed point by both the maps and their inverses lie in a common compact ball. Diagonal extraction on a countable dense set gives limits of both, uniformly on compact sets by equicontinuity. These limits are inverse isometries. This proves compactness since the topology is metrizable by compact exhaustion. Composition and inversion are continuous by the isometry identity.

Thus $G$ is locally compact and has a left Haar measure. For a dense sequence $(x_i)_{i\ge1}$ push this measure forward by $g\mapsto gx_i$ to obtain $\lambda_i$. These invariant measures are finite on compact sets since inverse images of compact sets are closed and have bounded displacement at $o$. With $B_i$ the closed radius $i$ ball about $o$ put

$$
\lambda=\sum_{i\ge1}\frac{2^{-i}\lambda_i}{1+\lambda_i(B_i)}.
$$

This is finite on compact sets. Every nonempty open set contains some $x_i$, so its inverse image contains a neighborhood of the identity and it has positive measure. We only need the existence of one invariant full-support Radon measure, and do not require it to be doubling.

## Small separated sets approaching every open ball

Take $s=2^{-n}m$. In each of $n$ independent rounds take a Poisson process of intensity $\lambda$. Keep as candidates the points with no other arrival at distance at most $s$, counting multiplicities at atoms. Add simultaneously all candidates farther than $s$ from the points already kept in earlier rounds. The final set has separation greater than $s$ and is invariant. Its restriction to a window is read within distance $ns$ of it, by tracing the rounds backwards. Hence its dependence range is at most $2ns$.

For any fixed open ball of radius $r>0$ consider the event in one round of exactly one arrival in the concentric open ball of radius $r/3$ and no other arrival anywhere in the original ball. This has a fixed strictly positive probability. For $s<r/3$ it forces a kept point in the original ball, since an earlier blocker would itself be there. The probability of missing that ball tends to zero as $n$ tends to infinity.

## Doubling and filling

We use the coloring lemma of [Section 1 of the net construction](../FiniteRangeNets/Proof.md), based on the [Holroyd–Liggett coloring](https://arxiv.org/abs/1403.2448). For a set with separation at least $u$, connect pairs within distance $L\le7u$. A ball of radius $7u$ is covered by $D^4$ balls of diameter at most $14u/16<u$. Thus degrees are bounded by $D^4$. The lemma gives an invariant proper marking with $Q=4^{D^8}$ colors at a cost of $2L$ in dependence range. Its path argument uses only the degree bound and the edge length bound, and measurable enumeration is available in the separable proper space by ordering the finite point sets in successive bounded shells using a Borel injection into the real line.

Starting at $u=s$, use $L=2u$ and greedily keep a maximal independent set in color order. This reads the marks within $QL$, so costs at most $4(1+Q)u$ in dependence range including coloring. Every former point is within $2u$ of a survivor. Double $u$ and repeat for $n$ steps in total. The final separation exceeds $m$, the accumulated displacement is less than $2m$, and the range is bounded by $2ns+4(1+Q)m\le(6+4Q)m$.

Take a subsequential weak limit in the vague topology. The uniform packing bound on every compact ball gives compactness by diagonal extraction, and separation at least $m$ persists. Invariance passes to the limit by continuity. Independence passes by factoring Laplace functionals of nonnegative continuous compactly supported tests on open neighborhoods still separated by more than the range bound. Such tests generate the restriction sigma fields, as in Section 3 of the linked proof. For each fixed $x$ and $\eta>0$ the probability of hitting the closed ball of radius $2m+\eta$ about $x$ tends to one by the small-scale construction. This event is closed by compactness of the ball. Taking a countable dense set of centers and rational $\eta>0$ gives covering within distance $2m$ almost surely.

Color these limit centers with $L=7m$ and start an empty output. In color order process the open balls of radius $3m$ about the centers. In each ball sample an independent infinite sequence from normalized $\lambda$ restricted to the ball. Accept successive points farther than $m$ from all previously accepted points. Different balls in a round are farther than $m$ apart, so choices there do not interact. Each sequence is almost surely dense in its open ball by full support and second countability. Packing gives finitely many acceptances per ball. An uncovered point at distance greater than $m$ from the final output would have an open neighborhood in one processing ball still at distance greater than $m$, contradicting density. The balls cover because their radii exceed $2m$.

This procedure is invariant. Attaching independent sample sequences conditional on centers preserves the marked dependence range. The output in a window reads these data within $(3+7Q)m$, since interacting centers are at distance at most $7m$. Adding the $14m$ coloring cost and twice the reading radius shows that $C(D)=26+18Q$ suffices. $\square$
