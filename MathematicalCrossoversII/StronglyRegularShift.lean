/-!
# The SPN threshold of triangle-free strongly regular graphs

Let G be a connected triangle-free strongly regular graph with n vertices and valency d>0, adjacency A, and least eigenvalue τ<0. Then for ε≥0,

```
J−2A+εI is SPN if and only if ε ≥ d/(−τ)−1.
```

Below the threshold the matrix is exceptional copositive. This includes Petersen at shift 1/2, Clebsch at 2/3, Hoffman–Singleton at 4/3, and Higman–Sims at 7/4. For each of these graphs the threshold is attained by an explicit positive semidefinite part supported on the least adjacency eigenspace.

**Proof.** For every triangle-free graph, the sum of edge products Σ_{ij∈E}x_ix_j on the probability simplex is at most 1/4. To see this, move all the combined mass on any two nonadjacent support vertices to whichever endpoint has greater total neighbor mass. The objective is affine on that move and does not decrease. The support eventually lies in a clique of size at most two. Thus J−2A is copositive. For a d-regular graph the entrywise nonnegative positive semidefinite matrix W=I+A/(−τ) pairs with J−2A+εI to give n(1+ε−d/(−τ)). Both summands in an SPN decomposition must pair nonnegatively with W.

The connected, complete, triangle-free case is a single edge, with threshold zero and the two-sign rank-one decomposition. Otherwise let μ be the number of common neighbors of two nonadjacent vertices. The identity A²=(d−μ)I−μA+μJ gives eigenvalues θ≥0 and τ<0 away from the constant vectors. The smaller eigenvalue is τ, and the orthogonal projector onto its eigenspace is

```
Pτ = [A−θI−((d−θ)/n)J]/(τ−θ).
```

Write a=(d−θ)/n. Since endpoints of any edge have disjoint neighbor sets and both have degree d, we have 2d≤n, hence a≤1/2. Every edge entry of Pτ is the negative constant (1−a)/(τ−θ). Multiply Pτ by the positive scalar that makes that entry −1. Its nonedge entries then equal a/(1−a)≤1. Its diagonal entry is constant, and from APτ=τPτ that scaled diagonal equals d/(−τ). The scaled projector is positive semidefinite, and its entrywise difference from the proposed shifted matrix is nonnegative at and above the threshold.

This calculation uses the classical three-eigenvalue decomposition of strongly regular graphs and the doubly nonnegative separation of the SPN cone. The explicit cycle and strongly regular results follow from different least-eigenspace projectors.

[Strongly regular graph parameters](https://sites.math.rutgers.edu/~cherlin/Paper/census.pdf)
-/
