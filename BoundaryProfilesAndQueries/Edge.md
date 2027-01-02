# Bounded rank at one missing edge

NuShen's [Boundary Domains III, §15](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/III/paper.pdf#page=35) uses an omitted orthogonality relation to measure a limiting shortfall. Here the finite-order numerator at one edge records a computation even when its normalized optimum tends to zero at a known rate.

A context is a specified clique whose projections sum to the identity. Consider orthogonal projections at the vertices of a graph with an edge $uv$ deleted, with all remaining edge products zero and every specified context complete. The endpoints belong to different contexts. Write $D$ for dimension and $T=2P_uP_vP_u$.

**Theorem.** From any bit source in [Theorem 1](Clock.md) one can construct such a graph over $\mathbb Q,\mathbb Q(i),\mathbb R,\mathbb C$ with the following properties.

* Feasible positive dimensions are exactly $D=8m$, $m\ge1$.
* In every realization $T=P_u$. The minimum rank of $T$ at $8m$ is precisely $4\delta(m)$, with $\delta$ from Theorem 1. The minimum is unchanged if $P_u$ must be coordinate and $P_v$ rational. Every single-prime denominator restriction on $T$ holds for these minimizers.
* Restoring the edge destroys feasibility in every positive dimension. Minimum rank is between 4 and 188 at each admissible dimension, and normalized trace and normalized rank have infimum zero. Eventual periodicity of the minimum ranks along admissible dimensions is $\Sigma^0_2$-complete in the real or complex model without entry restrictions, with hardness even under the coordinate and rationality restrictions.

## Gathering deficits

Use the graph $H$ before cubic conversion in Theorem 1. Its $q$ cliques form a partition. Require base projections $A_x$ satisfying its edge orthogonalities without requiring its cliques complete. Use slack projections
$$
 L_j=I-\sum_{x\in C_j}A_x,\quad 1\le j\le q .
$$
Take independent products $U_j$ of two signs to move $L_j$ to $K_j=U_j L_j U_j^{-1}$. Require the $K_j$ pairwise orthogonal and set $Z=\sum_j K_j$. In dimension $m$ this gives
$$
 \operatorname{rank} Z=qm-\sum_x\operatorname{rank} A_x\ge\delta(m).
$$

There are rational witnesses with equality and $Z$ coordinate. Indeed the optimal split in §3 of Theorem 1 uses at most one system plus the independent part. Every table and sign clique in the system is full. Losses occur only at the extra singletons whose bad subspaces are coordinate in the permutation witnesses. The independent part loses one block in the single unfilled clique position. With the join realized in coordinate summands every $L_j$ is coordinate even though projections in a full clique need not be. Since $\delta(m)\le m$, independent permutations can move these supports into disjoint coordinate sets. Each factors into two reflections on its cycles.

## Contexts and forbidden pairs

Apply the sign construction of [FR §§3–4](../MeasurementExtremaAndRankProfiles/rank.md) to this base list. Orthogonality means a commuting pair with the joint positive row excluded. Compute clique sums and complements successively by Boolean tables for disjoint unions. The equations moving $L_j$ are word conjugacies imposed by the controlled word test with domain $I$. All base signs, including that of $Z$, are copied eightfold. Three auxiliary pairs $Z_i,X_i$ of anticommuting signs commute with them and different pairs commute. Each sign has a binary context, each table a context of allowed rows, with edges forbidding inconsistent declarations. Require all these contexts complete. Soundness follows since row images are in the declared eigenspaces and span. The three independent sign flips split each realization into eight equivalent base sectors. Conversely the three doublings realize our witnesses over the same field.

Add a fresh binary context with positive outcome $u$, using a commuting meet table to impose
$$
 P_u=Z(I+Z_1)/2 .
$$
Here $Z$ denotes the copied projection. Take $v$ to be the positive outcome in the binary context of $X_1$. No direct edge between these binary contexts occurs in the tables. Declare $uv$ the omitted edge. Since $X_1$ flips the $Z_1$ sectors and commutes with $Z$,
$$
 P_u X_1 P_u=0,\qquad 2P_u P_v P_u=P_u,\qquad
 \operatorname{rank}P_u=4\operatorname{rank}Z_{\rm base}.
$$
For rational witnesses use coordinate $Z_i$ sectors and permutation $X_i$ flips. This proves the exact formula with both entry restrictions. Since the rank is positive, restoration is impossible. The complexity assertions follow from Theorem 1 and fixed-dimensional real closed field decision in the unrestricted real and complex models.
