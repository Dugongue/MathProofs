# Coarse approximation of finite group orders is polynomial

**Theorem.** There is a deterministic fully polynomial approximation scheme for the order of the unit group of an arbitrary finite associative unital ring given by additive invariant factors and multiplication constants. There is also such a scheme for the standard-rank general-linear counts and determinant-one counts over $\mathbb Z/N$, uniformly in the explicit rank. At every fixed inverse-polynomial relative precision these approximations use ordinary deterministic polynomial time.

Write the semisimple quotient of a finite ring of order $M$ as $\prod_i M_{s_i}(\mathbb F_{q_i})$. Its unit order is
$$
 M\prod_i\prod_{b=1}^{s_i}(1-q_i^{-b}).
$$
The normalization by $M$ includes the nilpotent radical and all matrix block cardinalities. Each field size $q_i$ is at least its residue prime, and the number of factors is at most $\log_2 M$. Trial-divide the additive order up to $P=\lceil8L/\epsilon\rceil$, where $0<\epsilon<1$ and $L=\lceil\log_2(M+1)\rceil$. For each known prime factor, explicitly split its primary summand by the corresponding CRT central idempotent, compute its semisimple profile from the radical of the reduction modulo $p$, and count its units exactly. This is the known-factor part of the [exact finite-ring algorithm](../TransporterCountingFallout/FactoringCounts.md). On the product of the remaining primary factors use its additive order as the estimate. All its residue fields exceed $P$. Dropping their density factors incurs at most
$$
 1-\prod_i\prod_b(1-q_i^{-b})\le
 \sum_i\sum_{b\ge1}q_i^{-b}\le 2L/P
$$
of the remaining density. The resultant multiplicative overestimate is at most $1+\epsilon$. Trial division and the primary computations take time polynomial in the instance size and $1/\epsilon$.

For the cyclic-ring general-linear case the same argument uses normalization $N^{j^2}$ and the standard local order factors starting at $b=1$. For determinant-one counts the corresponding normalization is $N^{j^2-1}$ and the product starts at $b=2$, since the determinant is onto and division removes the $b=1$ factor. In this case trial division through $\lceil\sqrt{8L/\epsilon}\rceil$ suffices, by the squared tail estimate. The rank-zero convention is handled separately. Rational accumulated products can be output exactly as a certified estimate or rounded outward with budgeted precision. These approximation bounds together with the [certified reconstruction theorem](StableReconstruction.md) separate two precision regimes of the same counting problem. The exact arbitrary-ring unit count problem was studied by [Hofmann](https://arxiv.org/abs/2506.00266).
