# Rigid finite group actions for Coulomb transport

Let $A\subset\mathbb R^3$ be bounded Borel with nonempty interior, $\mu$ normalized volume on $A$, and $F$ any finite group of order $N\ge2$. For a symmetric probability law $\pi$ on $A^N$ with marginal $\mu$, write
$$
 V(\pi)=\int\sum_{i<j}|x_i-x_j|^{-1}\,d\pi .
$$

**Theorem.** Every such law of finite energy is a weak limit, with convergence of $V$, of symmetrized orbit laws of free Borel actions of $F$ on **all** of $A$. Each group element acts by finitely many orientation-preserving rigid motions on Borel pieces. Sample a point using $\mu$, list its orbit and uniformly permute the list. In particular the Coulomb infimum is unchanged by this restriction, with exact marginal at every step.

The rigid version uses [Wentao Li, Theorem 1.1](https://hexagonmath.org/pdf/2612.09233v1) on finite Borel equidecompositions, so is conditional on that result. Compare the measurable cyclic infimum theorem of [Colombo and Di Marino](https://cvgmt.sns.it/paper/2127/). We also give a separate unconditional statement about the sharp Lieb–Oxford constants below.

## A separated replacement

For any boundedly supported probability of density at most $M$, a symmetric minimizing coupling exists by compactness and lower semicontinuity, and has finite energy by independent sampling. Work on the compact closure. Its coordinates are almost surely separated by at least $c_N M^{-1/3}$.

Indeed fix an optimal support tuple $x$ of finite cost. Choose a second finite-cost support tuple $y$ with every cross distance at least $r=(3/(8\pi N^2 M))^{1/3}$. The union bound excludes probability at most one half. Swapping coordinate $i$ between these two tuples cannot lower their total cost. A strict improvement persists on disjoint small neighborhoods by continuity of the affected terms. Exchange equal small portions of their laws using the product coupling of the normalized portions, then symmetrize, contradicting optimality. Thus every incident cost sum at $x_i$ is at most $2(N-1)/r$, as the new incident terms on both tuples satisfy that bound together.

Remove from $\pi$ the part with minimum separation below $\delta$. Its mass $a$ and energy both tend to zero. If $a>0$, replace it by weight $a$ of a minimizing coupling for its normalized marginal. The density is at most $1/(a|A|)$, so the added energy is $O_{N,A}(a^{2/3})$. We may therefore start with a separated plan.

## Reserving interior for the pieces

The difficulty is that a positive-volume cell of $A$ may contain no ball. A null remainder may also lie far from all occupied cells. We arrange small exchanges with tuples that have open sets in every coordinate.

Choose $N+1$ groups of $N$ small open balls of equal volume inside $A$ with pairwise disjoint closures and positive mutual distances, leaving positive volume outside. Form a second symmetric plan with the same marginal. For each group take one independent uniform point from each ball and symmetrize, with weight equal to the group's fraction of the volume. On the complement use a minimizing coupling of its normalized volume with the remaining weight. This plan has fixed positive separation. Mix it into the starting plan with arbitrarily small positive weight. This changes weak integrals and energy arbitrarily little. Retain its ball tuples as separate components.

Partition space in the bounded region into finitely many half-open cubes of diameter $h$ much smaller than both separations and the gaps between balls. Record the ordered cell tuples and weights, keeping each ball component separate in fixed ball order before final symmetrization and using its intersections with the cubes as cells there. Drop zero-weight tuples. A tuple of probability $p$ calls for $N$ disjoint Borel pieces of volume $p|A|/N$, one per role inside its respective cell. These requests balance in each cube by the marginal identity, counting the ball requests within their parent cubes.

Allocate the ball requests first, splitting ball-cube intersections in the required proportions and leaving each requested piece with interior. This is possible since in each intersection the total request is precisely the mixing fraction times its volume. Reserve disjoint tiny balls in its interior before filling to volume by nonatomicity. Then allocate the other requests within the unused parts of the cubes. This partitions $A$ except possibly for null sets, which we keep aside by cube. Each tuple still has its original separation up to $2h$.

For each ordinary tuple, at most $N$ of the $N+1$ ball groups come close to any of its cubes. More precisely choose a fixed distance $\eta>0$ less than one quarter the smallest gap between balls and take $h<\eta$. Each cube meets the $\eta$-neighborhood of at most one ball. Choose an untouched group. For each role lacking interior, exchange an arbitrarily small positive volume from that role with a tiny open ball inside a role of a reserved tuple from this group. Use a **separate copy** of a reserved tuple for every exchange. To make these copies split every role of the reserved tuple into the same number of equal-volume pieces with interior, reserving small disjoint balls as before. Each donating piece keeps a second open ball. The incoming balls for different roles in one ordinary tuple are taken from different balls of the group, by using the corresponding role in the original ordered ball component before symmetrizing.

For each leftover null set in a cube use one more separate copy from a group away from that cube. Adjoin the set to one role of that copy. All subdivisions can be planned before making any exchanges. In ordinary tuples the added balls are mutually separated and away from the original cells. In a donating tuple only one role changes, and the incoming set stays away from its partners. Thus all choices of points in partnered pieces have a common positive separation independent of the exchanged volumes and of sufficiently small $h$ for this mixture.

## From pieces to actions

In each tuple identify its roles with $F$. Use Li's theorem to biject the identity piece to every other piece by finitely many Borel rigid motions, using the identity on itself. Transport left multiplication through these charts. The charts and their inverses preserve volume everywhere in the sense of pushforward. The action is free everywhere and compositions still use only finitely many motions.

The chance an orbit uses a changed portion is at most $N$ times the total changed fraction, by invariance. Before accounting for those portions the orbit stays in its prescribed cell tuple, whose weight is exact by the piece volumes. Couple conditionally on the tuple label with the original law there, using the same final permutation. Off the changed event the coordinate errors are at most $h$, so the error in each reciprocal distance is at most $2h$ divided by the square of a common lower separation. On the changed event both costs are uniformly bounded for the fixed mixture. Send exchanged volumes and mesh to zero, then mixing weight and finally the initial truncation threshold to zero. This proves the theorem.

## Arbitrary densities and sharp constants

Here no equidecomposition input is needed. In the notation of [D. Ganz, Plane cuts and finite witnesses for the sharp Lieb–Oxford constant](https://hexagonmath.org/pdf/2612.08986v1), let $C_N$ be the supremum of
$$
 \frac{\frac12\iint \rho(x)\rho(y)|x-y|^{-1}\,dx\,dy - V(\pi)}
 {\int\rho^{4/3}},\qquad \rho=N\,d\mu/dx .
$$
Use finite terms. For every fixed $N$ and **any** choice of $F$ of that order one gets exactly $C_N$ from free piecewise orientation-preserving affine actions on finite unions of half-open boxes with positive step densities. Hence the supremum over these models is the universal constant. For $N=1$ the action is trivial.

To prove this, condition first on all particles being in a growing cube. The costs converge by monotone convergence before normalization. Marginal densities converge in $L^1$ and $L^{4/3}$ by domination, and the direct energies converge by domination by a constant times the original integrable kernel with density factors. On a bounded cube take successively finer dyadic grids. Record the ordered tuple weights as above, allowing repeated cells. The new marginal is the cell average of the old one. Its density converges in both norms by density of continuous functions and contractivity. Direct energies converge by interpolation to $L^{6/5}$ and the Hardy–Littlewood–Sobolev inequality.

For precision about the singularity, **first replace** the plan at each grid by an optimal plan for this averaged marginal. Its energy is at most that obtained by independently resampling uniformly in the recorded cells. For a pair originally at distance $d>0$, the resampled mean reciprocal distance tends to $1/d$ and is bounded by $C/d$. For $d$ greater than four cell diameters use the triangle inequality. Otherwise integration of $|z|^{-1}$ over a ball of radius a constant times the mesh bounds the mean by a constant over the mesh. Dominated convergence gives the required upper limit on optimal energy.

For this fixed step marginal the optimal plan is separated by the first argument. Refine the boxes far below that separation and allocate roles as before, cutting each positive-density cell into half-open slabs of exactly the requested probability masses $p/N$. The positive diagonal affine maps between corresponding slabs preserve their normalized uniform laws. They therefore give an invariant action by the same chart construction. Every distance is perturbed by at most twice the refined mesh. Its energy approaches the optimum. So the resulting ratios approach or exceed the starting ratio up to arbitrary error, proving equality of suprema. The equality transfers any fixed-count bound to these orbits without changing particle number. The rigid conclusion for uniform densities alone would not justify a claim about the unrestricted constant.

For a quantitative example, assume Theorem 1.1 of Wentao Li and ChatGPT, *An effective series for the sharp Lieb–Oxford constant* (11 December 2026, revision d2512c481841e8ebe75f406085d3b023eaf06854). Their lower bound $b_n$ is strictly beaten by a law with $N=3\cdot 2^{3n}$ particles, and their universal upper bound is $b_n+12\cdot 2^{-n}$. For **each** group of this order the affine orbit supremum therefore strictly exceeds $b_n$. Some single free action of that group comes within $12\cdot 2^{-n}$ of the universal constant. The strict inequality absorbs the approximation error without enlarging the particle count.
