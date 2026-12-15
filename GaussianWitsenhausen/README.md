# Policies and bounds for a single Gaussian source

**Research manuscripts · 15 December 2026.** With independent standard normals $U,V$, let $X=\sigma U$. The first controller moves the state to $F=f(X)$, the second subtracts $g(F+V)$, and the objective is
$$
 J=k\mathbb E(F-X)^2+\mathbb E(F-g(F+V))^2 .
$$
Here $k$ is the actual coefficient of effort. The conventional benchmark uses $\sigma=5$ and $k=0.2^2=1/25$.

## Uniqueness and selection

[Boundary stability](WGaussianBoundary.md) gives a quantitative certificate at the exact transition between linear and nonlinear optimality. There an excess cost of $e$ bounds both action errors by a constant times $\sqrt{e(1+|\log e|)}$. A uniform quadratic growth estimate fails. On the nonlinear side the entire optimal set approaches the affine branch faster than any power of distance to the transition.

[Restrictions on ties](WGaussianTies.md) shows that distinct optimal encoders can coincide only at locally finitely many inputs in canonical versions. Their state laws are linearly independent in every finite collection. For hypothetical ties approaching the boundary the normalized differences lose all their energy on every fixed compact input interval. At the benchmark the two best affine policies have different local stability properties.

These conclusions restrict the possible form of a tie. They do not establish unconditional uniqueness at a fixed strictly nonlinear point or supply a uniform stopping rule for distance to one selected optimal pair there. The question refers to the single Gaussian law throughout. A result about Gaussian mixtures would not suffice.

## Formula question

[Elementary expressions](WElementary.md) gives a proposed exclusion theorem across the full nonlinear region for **both** controllers. Its definition allows finite towers of algebraic functions, logarithms and exponentials over complex constants, including unrestricted trigonometric functions on analytic branches. The proof treats even local agreement on sets of positive measure. The positive linear side uses [Lu and Li, version 2](https://arxiv.org/abs/2610.25853v2). The paper does not exclude every special function or give a general symbolic expression for the minimum cost.

## Benchmark interval

[The four-point calculation](WLower.md) gives a computer-assisted lower bound. [The explicit controller](WBenchmark.md) is the earlier upper certificate included here for replay. Together they give

$$
 \mathbf{0.15618 < J_* < 0.166922310114}.
$$

The two endpoints do not match. The upper endpoint is less than 1.069 times the lower endpoint. [Residue convergence](WResidue.md) answers the convergence question in [Mergen's lower-bound preprint](https://www.gokhanmergen.com/agentic-information-theory/papers/witsenhausen-certified-lower-bound.pdf), with a uniform quadratic estimate and a sharpness result when an optimal encoder jumps.

[Verification](WChecks.md) explains the Universal Engine comparison and the use of higher precision. These are research arguments for independent review. The tests cover particular calculations and identities. They do not constitute formal verification of the proofs.
