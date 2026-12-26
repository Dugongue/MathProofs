# Equivariant recovery with polynomial loss in rank

**Theorem.** A symmetric bilinear form $A$ is observed on a direct sum of explicitly based site spaces over any field. An explanation consists of a symmetric form $L$ of rank at most $r\ge1$ and at most $p$ corrupted sites. On the other sites the graph of distinct pairs with erroneous blocks is $d$-degenerate. Diagonal observations are arbitrary. Given the three bounds, a deterministic algorithm returns a marked principal set and a symmetric form of rank at most $r$, zero off its square, equivariantly under site permutations and independent local basis changes. For every explanation the output agrees with $L$ on a principal square in the marked set missing at most
$$ O\big(rp+r^2(d+1)\big) $$
sites in total. The cost is $f(r,p,d)N^{O(1)}$ exact field operations, equality tests and discrete bit operations. Neither field size nor block dimensions enter the parameter factor.

This trades the polynomial running time of [continuous-weight recovery](../IntrinsicBlockRecovery/README.md) for polynomial dependence of the **deletion bound** on rank. The [order-dependent block theorem](../TensorFieldRecovery/README.md) still has a smaller deletion bound. The main issues are how to recognize an intrinsic family of predictions without enumerating arbitrary sets of exceptional labels, and how to separate their omissions from their errors in a vote.

## 1. Weights and fitting at constant radius

Use the principal weights $w$ of Section 1 of continuous-weight recovery on a family of block rows spanning a coefficient space of dimension $s$. Thus $\rho(X)$ is the dimension spanned on a site set $X$. The weight of a site is its entry parameter in the largest minimizer of $\rho(X)-\lambda|X|$. We use that $w(X)\le\rho(X)$, the total is $s$, each nonzero functional has support of mass at least one, and deleting sites can only increase surviving weights. For span-preserving deletion the change in extended weights in $1$-norm equals twice the deleted mass.

Two further observations will be useful.

- Passing the row vectors through a linear map can only decrease the weights. Indeed the rank increment on adjoining any set can only decrease. Comparing the old largest minimizer with the intersection and the new one with the union gives the inclusion of the old minimizer in the new one, by the two optimality inequalities. Also, keeping just the largest minimizer at $\lambda>0$ deletes at most $s/\lambda$ sites by comparison with the whole set. On the retained set the weights are at most $\lambda$, since that whole set minimizes there at $\lambda$.
- For a rank-$s$ symmetric factorization $VJV^{\mathsf T}$ with full column rank and invertible $J$, the weights refer to the block rows of $V$. Upon principal restriction the new coefficient rows can be taken as the restricted rows followed by a linear map. Restrict the pairing to their span and quotient by its radical. Full factorizations differ only by a common change of coordinates, so these definitions are intrinsic.

**Fitting lemma.** For any observed site row, define the score of a coefficient block $U$ as the mass of indices $j$ at which the observation differs from $UJV_j^{\mathsf T}$. One can find a fit of score at most any specified threshold below $1/2$, or certify absence, in polynomial time. It is unique since two coefficients disagree on weight at least one.

Here are details to justify the algorithm on arbitrary blocks. Decompose $w$ into a convex combination of integral greedy vectors of the polymatroid base. A greedy vector gives each site the rank increment along an ordering. Its positive sites span. If a fit of score less than one exists, some greedy vector in the combination gives its error set weight zero by integrality. Solve the equations on each positive support and verify the full score.

For completeness the decomposition can be obtained by the following face procedure. At the current rational base $x$, call sets tight when $x(X)=\rho(X)$. These sets are closed under intersection and union. For each label find the smallest tight set containing it by testing which other labels can be excluded, using constrained [submodular minimization](https://arxiv.org/abs/math/0004089). Order the resulting prerequisite classes with prerequisites first, breaking mutual requirements arbitrarily. Each tight set is a union of whole classes closed under prerequisites. At the class boundaries the prefixes are tight, being unions of smallest tight sets. The greedy vector $g$ for the order therefore agrees with $x$ on each class total and on each tight set. Its feasibility follows by diminishing returns. Zero coordinates of $x$ are zero in $g$, since their complements are tight.

If $g=x$ stop. Otherwise take the largest $\theta<1$ for which $(x-\theta g)/(1-\theta)$ is a base, record the convex split and continue with the residual. The maximum exists below one by boundedness and is positive by preservation of tight constraints. At least one new independent constraint becomes tight on the residual face, so at most the number of sites many splits are needed. For exact implementation if $x$ has common denominator $D$, the limiting ratios come from nonnegativity or subset constraints, with denominators at most $Ds$ for $s>0$. Test feasibility by submodular minimization and recover the endpoint by bisection and rational reconstruction. In unreduced form the ratio is $a/(Db)$ with $1\le b\le s$. The next denominator divides $Db-a$, giving polynomial bit lengths since the weights initially have denominator dividing $n!$ on $n$ sites. Rank zero needs no split.

## 2. A local sparsity test

Write $R=r+1$. An auxiliary graph $G$ on all sites will be specified by a full prediction. Fix a budget $K$ as below. Solve the fractional problem
$$
 0\le z_i,f_{ij}\le 1,\quad
 \sum_i z_i\le K,\quad \sum_j f_{ij}\le d,\qquad
 z_i+z_j+f_{ij}+f_{ji}\ge1\quad(ij\in E(G))
$$
with directed variables on edges. Reject infeasibility. Deletions of at most $K$ sites leaving a $d$-degenerate graph give feasibility by taking indicators and orienting the rest with outdegree at most $d$.

Use an intrinsic solution. For instance maximize the minimum unfixed coordinate, keep the resulting set of choices satisfying that lower bound on all unfixed coordinates, and fix all those forced to equal the bound there. Separate maximizations test which are forced. Some coordinate is forced by convex averaging, and all others can simultaneously exceed the bound. Iterate. For bit size, the final point is a vertex of the original polytope intersected with the weak ordering of its coordinates. Indeed, in any midpoint decomposition respecting that order, all coordinates in each tied class stay tied at both ends. Successive maximizations then force their values at both ends starting from the smallest class. The same argument applies to each fixed class of the final point, so all added bounds have polynomial bit size by determinants. This uses only polynomially many rational linear programs.

Let $C=\{i:z_i\ge1/4\}$. It has at most $4K$ sites and every $U$ outside it induces at most $2d|U|$ edges by summing the constraints. Use the following hereditary test with **this same $C$** on every subset. A set $S$ passes if for every $X\subseteq C\cap S$,
$$ \sum_{i\in S} (\deg_X(i)-2d)_+\le 2d|X|. $$
Here $\deg_X$ counts neighbors in $X$. Every induced $d$-degenerate graph on $S$ passes. For the indices $Y$ with positive summands the incidences into $X$ number at most $2d(|X|+|Y|)$. Failure has a witness of size at most $4K+8dK+1$ within $S$, by taking $X$ and at most $2d|X|+1$ positive summands. We can try every $X$ in parameter time times a polynomial. Conversely on any passing set every $U\subseteq S$ induces at most $6d|U|$ edges. Indeed take $X=C\cap U$. Edges meeting $X$ number at most $2d|U|+2d|X|$ and the others at most $2d|U|$.

Suppose $G$ records the off-diagonal disagreements between $A$ and a symmetric prediction $P$ of rank at most $r$. On any passing set, $P$ and any explanation agree after deleting at most
$$ Z_1=p+4r(28d+1) $$
sites. Discard corruptions and take a maximal matching of differing blocks between $P$ and $L$, allowing loops. If its size is $l>0$, on its at most $2l$ endpoints the graph of distinct differing pairs has at most $14dl$ edges. Select one nonzero scalar entry from each matched block difference. Join two selections if either cross entry is nonzero. This graph has at most the same edge bound since endpoints of different selections are disjoint. Its independent set size is at least $l/(28d+1)$ by the random ordering bound. The corresponding square is diagonal nonsingular, hence has size at most $2r$. Removing all matching endpoints proves the claim.

## 3. Intrinsic family

Let $Z$ be $Z_1$ plus an integer upper bound for the preliminary recovery loss in [block recovery, Corollary 2](../TensorFieldRecovery/README.md), of order $O(p+R(d+1))$. That bound is an algorithmic budget from the scalar recovery and lifting constructions. Put
$$ e=1/100,\qquad \eta=e/(100Z),\qquad K=\lceil100R/\eta\rceil,\qquad \gamma=e/(20(K+1)). $$

Consider an eligible set $E$ and a symmetric prediction $P$ of rank $s\le r$ supported on $E$, with zero blocks elsewhere. Form $G$ as in Section 2 and require fractional feasibility. We specify a finite intrinsic test of this pair.

Starting at $E$, list all inclusion-minimal additional deletions giving a passing set with at most $K$ total omissions. Branch on a witness whenever the test fails, check minimality and remove duplicates. Every minimal solution is reached since every extension must hit the chosen witness. From each passing result also allow repeated single deletions of any current site of weight greater than $\gamma/(10K)$, respecting the same budget. Use the coefficient rows of the full $P$ restricted to the current labels to compute these weights. At most $10rK/\gamma$ choices exist at each node. Include all intermediate sets.

Accept if one listed set $S$ satisfies the following requirements, using the ordinary weights on $S$ and a factorization $P=VJV^{\mathsf T}$.

- $S$ spans the coefficient space, misses at most $K$ sites and has maximum weight at most $\eta$.
- For some threshold $\tau$ in the list $2e+10j\gamma$, $0\le j\le K$, each $i\in E$ has score at most $\tau$ at $V_i$ against $S$. No $i\notin E$ has any coefficient of score less than $\tau+2\gamma$ against $S$.

Use the fitting lemma also for strict comparisons by checking the returned score. The test has parameter-dependent branching and polynomial work per node. Its meaning is invariant since the family of minimal deletions, the subsequent heavy choices and all comparisons are intrinsic.

## 4. Existence

Start on the uncorrupted sites with the ideal. Trim to the largest minimizer at $\eta/4$ and take the restricted form. This costs at most $4r/\eta$ sites and leaves maximum weight at most $\eta/4$ by Section 1. Orient the remaining off-diagonal errors with outdegree at most $d$. For each row its ideal score is at most $(d+1)\eta/4$ plus the total weight of sources of incoming errors. These incoming totals sum to at most $dr$. Delete all sites whose score exceeds $e/4$, at most $8dr/e$ sites. Call the remaining set $S_0$. Its total omissions are at most $K$. The last deletion has mass at most $2dr\eta/e< e/20$, so spanning persists. Its change of weights is below $e/10$. Thus each retained row has score below $e$.

The maximum weight on $S_0$ is at most $\eta/2$. Indeed, for any subset of $S_0$ of rank deficit $a\ge1$ in the retained span, its complement in $S_0$ had old weight at least $a-e/20$ by the base inequalities. That complement has size at least $4(a-e/20)/\eta$. This makes the whole of $S_0$ a minimizer at $\eta/2$.

Fit all sites against $S_0$. Among the $K+1$ possible thresholds choose one with no minimum score within $4\gamma$ of it. The intervals are disjoint and only the at most $K$ omitted sites can interfere. A minimum exists even over infinite fields since scores take finitely many values. Use all sites below the chosen threshold as $E$ and take their unique fits to extend the pairing to $P$, zero elsewhere. This preserves the rank and the original restriction. The graph on $S_0$ is $d$-degenerate, so fractional feasibility holds and $S_0$ passes.

There is a listed passing superset of $S_0$ by taking a minimal deletion within its omissions. As long as an extra site has current weight above $\gamma/(10K)$, delete one such site. The resulting listed set $S$ contains $S_0$ and all extras together have mass at most $\gamma/10$. Hence its weights differ from those on $S_0$ by at most $\gamma/5$ in $1$-norm. Its maximum is at most $\eta$ by restriction monotonicity on $S_0$ and the bound on extras. All score tests persist by the gap. This proves existence.

## 5. Finding every accepted pair

The test alone would leave an unbounded search over sets and coefficients. We show how to generate a bounded list containing **every** accepted pair. This list may depend on arbitrary choices. Filtering by Section 3 gives exactly the intrinsic family.

Compute the preliminary symmetric matrix $M$ from the block recovery result used to define $Z$. Fix any accepted pair and witnessing $S$ for the analysis. On some $T\subseteq S$ missing at most $Z$ sites of $S$, $M$ agrees with $P$ by comparison through a promised explanation using Section 2. Thus $T$ spans for $P$ since $Z\eta<1$.

For each $s$ search for principal restrictions of $M$ of rank at most $s$ by branching at any nonsingular minor of order $s+1$ on deletion of one of its at most $2(s+1)$ row or column sites. Stop at success or $K+Z$ deletions. Some successful path retains $T$ throughout since the minor cannot survive there. Its result has rank exactly $s$ by spanning. Keep all successes of rank $s$ and factor each. On the path under discussion its coordinates align with those of $P$ on $T$ by full-rank agreement. In particular the two pairings are identified. The algorithm does not need to know the alignment.

**First pass.** From each such restriction branch down to depth $K+Z$ on deleting any site of current coefficient weight greater than $e/(100(K+Z))$. Try every node retaining full span. There are parameter-boundedly many choices by total weight. Some node retains $T$ and all its extras have total mass at most $e/100$, by deleting only heavy extras until none remain. Comparing through $T$, its weights and those of $S$ differ by at most
$$ 2(e/100+Z\eta)<e/10. $$
This comparison applies to scores of any coefficient since the two lists agree on $T$ and the two masses outside $T$ are included in the comparison through it.

At every node fit **all** observed rows at threshold $4e$. On the indicated node every eligible row is recovered with exactly its prescribed coefficient, by the score bound and uniqueness. Extra successful rows may occur. Keep all successes with their coefficients as a provisional reference family.

**Second pass.** From the provisional family branch to depth $K$ on deleting any site of current weight greater than $\gamma/(10K)$, again trying all spanning nodes. This time the reference contains **all of $S$** with its correct coefficients. Some node contains $S$ with extra mass at most $\gamma/10$. Its scores differ from those on $S$ by at most $\gamma/5$. For each allowed $\tau$ fit all observed rows at threshold $\tau+\gamma$. In the correct trial exactly $E$ is obtained with its true coefficients. Form the full predicted matrix from the fitted rows and the pairing. Apply Section 3 to all resulting pairs, discarding duplicates.

All depths and branching factors are bounded in the parameters. These arguments also apply in rank zero with the unique empty coefficient and zero weights. The two passes serve distinct purposes. The first tolerates the loss of $Z$ possibly important reference labels. The second restores them before the much finer decision about eligibility.

## 6. Abstention before rank repair

The distinction between **abstention** and **incorrect prediction** saves a rank factor. There may be $K$ omissions per witness, but there are only $Z_1$ exceptional sites inside its reference square. Apply the expensive rank correction only to the second budget.

Use the uniform distribution on all distinct triples $(E,P,S)$ passing Section 3, with $S$ from the specified intrinsic lists. Ignore the choice of successful threshold when counting. The family is nonempty and can be generated in the stated time. Discard every site omitted from $S$ with probability at least $1/8$, costing at most $8K$ sites. On the remainder, vote for each block, including loops. Each triple votes its prediction only when both endpoints lie in $S$. Use a value receiving strictly more than half of the **entire** probability mass, zero if none exists. Denote the resulting symmetric matrix by $B$.

Fix any explanation. For every triple choose at most $Z_1$ bad sites inside $S$ as in Section 2. Discard for analysis the sites bad with probability at least $1/8$, numbering at most $8Z_1$. Each pair of remaining sites is present and good together with probability greater than $1/2$, by the four marginal bounds. Thus $B$ agrees with the ideal on this square. In particular a further deletion of at most $8Z_1$ sites brings its rank to at most $r$.

For an intrinsic repair list all inclusion-minimal rank-restoring deletions of size at most $8Z_1$ by the minor branching in Section 5 and minimality checks. Discard the sites occurring in a fraction at least $1/(2(r+1))$ of this family, at most $16(r+1)Z_1$ sites. If a nonsingular minor of order $r+1$ survived, its at most $2(r+1)$ labels would be hit with probability strictly below one, an impossibility. This is the exact-cap argument of [simultaneous width repair](../RobustTensorWidth/README.md).

Mark the remaining sites and retain $B$ on their square, zero elsewhere. The rank is at most $r$ and the overall agreement loss for each explanation is at most
$$ 8K+8Z_1+16(r+1)Z_1=O\big(rp+r^2(d+1)\big). $$
All families used in voting and repair are intrinsic. Equality of blocks and zero fallback commute with the allowed changes of basis. The listing, frequency comparisons and rank repair have parameter-dependent cost times a polynomial of absolute degree. This proves the theorem. $\square$
