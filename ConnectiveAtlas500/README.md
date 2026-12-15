# Spherical curvature, limit shapes and algebraic witnesses

These notes cover ranks 129 through 500 of [ProofAtlas, edition 36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Each rank appears once in the four tables below. Most entries identify a partial argument or a remaining obstacle.

## Prescribed curvature on the sphere, rank 241

Which smooth functions $K$ occur as the Gaussian curvature of a smooth metric conformal to the unit round sphere? There are two countable criteria here, each depending only on moments of the given function. Neither gives a finite decision rule. The proofs do not establish priority or settle whether these criteria provide the geometric classification sought in the literature.

Start with [the bounded or linear alternative](Gap.md). A polynomial $w$ defines curvature $H=w^2+w\Delta w-|\nabla w|^2$. The restriction $w=1/m+q^2$ makes positivity automatic. At harmonic cutoff $N$, approximate the target moments within $1/N$ using $\deg q\le mN$. For every sufficiently large fixed $m$, the least possible curvature norm in $L^2$, understood as an infimum, stays bounded for realizable targets and grows linearly for all others. This yields an exact criterion using common real zeros of finite systems of quadrics at unbounded cutoffs.

* [Polynomial completion](Completion.md) proves that even impossible targets admit exact finite harmonic matches of degree $O(N)$ with curvature of size $O(N)$.
* [The Sobolev threshold](Threshold.md) proves the lower bound and identifies the sharp closure threshold at $H^{-1}$ under a pointwise density cap. It also explains what can fail without the cap.
* [Concentration](Jackson.md) gives a supremum norm lower bound under a weaker integral hypothesis and explicit inequalities for nonpositive targets.
* [Uniform limits](Relaxation.md) identifies exactly which positive smooth functions can be limits of the factors matching successively more moments.
* [Finite measurements](Probes.md) covers simultaneous smooth moments and Taylor jets, including adaptive tests.
* [A criterion without auxiliary variables](Curvature.md) uses one invariant polynomial sign per pair of indices and recovers a least density ratio. Its weak equation also supplies background for the threshold proof.

## Other detailed arguments

* [First-passage limit shapes, rank 306](Shapes.md) characterizes the range by convergence of finite comparisons with rational polygons at a fixed admissibility bound. It provides no convergence rate or finite recognition rule.
* [Kazhdan–Lusztig coefficients, rank 399](Hecke.md) gives a nonrecursive counting variant with global linear-dependence tests. The proof credits Shunia's related preprint. No new resolution of the combinatorial interpretation problem is claimed.

## All 372 ranks

Each table advances by four. The observations at ranks 222 and 412 depend on formulation choices and leave the customary questions open.

| First rank | Last rank | Entries |
| --- | --- | --- |
| [129](AtlasA2.md) | 497 | 93 |
| [130](AtlasB2.md) | 498 | 93 |
| [131](AtlasC2.md) | 499 | 93 |
| [132](AtlasD2.md) | 500 | 93 |
