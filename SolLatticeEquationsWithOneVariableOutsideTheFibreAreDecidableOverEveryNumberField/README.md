# Sol-lattice equations with one variable outside the fibre are decidable over every number field

**Status: written proof, not independently audited. PARTIAL: the full Diophantine problem of Sol lattices remains open.**

## Summary

For a number field F, an order or ring of S-integers O ⊂ F and a unit group U ≤ O^× of rank at most one, consider G_U = O ⋊ U. Every Sol lattice ℤ² ⋊_A ℤ (A hyperbolic) is commensurable with such a group. We decide all finite systems of equations with constants over G_U in which at most one variable lies outside the fibre O × {1}. Equivalently, we decide the exponential-module problem ELM(O, U) with a single unit unknown t = ζε^n.

## Main theorem

**Theorem.** ELM₁(O, U) is decidable for every F, every O and every U of rank ≤ 1. Hence the one-free-variable fragment DP₁(G_U) of the Diophantine problem of G_U, and of every Sol lattice, is decidable.

The method has three parts.
- **Global part.** Smith normal form over F[T^{±1}] and resultants reduce solvability away from finitely many primes to "d′(ε^n) divides a fixed R". Baker–Wüstholz lower bounds, together with p-adic (Yu) upper bounds, make this possible only for effectively bounded n, unless it holds identically.
- **Local part.** At the finitely many remaining primes, determinantal divisors are governed by valuations v(k − α) with α = −log γ / log ε (ratios of p-adic logarithms). The local solvable set is then a computable union of residue classes, up to finitely many exceptions.
- **Combination.** The answer is a congruence computation.

## What changed

- Extends SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations (Theorem 1.3 there decided only the fragment with no module unknowns) to arbitrary module unknowns with one unit unknown.
- Atlas row "Sol lattices (ELM)": now decidable on the one-unit-unknown fragment. Open with two or more unit unknowns.

## Open questions

1. ELM with two or more unit unknowns. The divisibility conditions become two-variable exponential-polynomial divisibilities, and the growth argument fails along cancelling directions (the Corvaja–Zannier gcd problem). Lucas-type exponent divisibilities are definable, but no multiplication was found.
2. Unit groups U of rank ≥ 2 with one unknown, where t = ζε₁^{n₁}ε₂^{n₂} already has two exponents.

## Credits

A. Baker and G. Wüstholz; K. Yu; P. Corvaja and U. Zannier; L. Lipshitz. Companion package: SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations. Number-field background: Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971); Koymans–Pagano.
