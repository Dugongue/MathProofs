# Sparse exponential identities are decided deterministically, given the announced Subspace theorem

**Status: informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 13 (EffectiveSubspace) for the theorems, and 1 (ExtendedRiemannHypothesis) in the derandomisation ledger, which shows that the two statements remove disjoint kinds of randomness. The derivations are proved. Theorem 3 is unconditional.

## Question

Is Σ_{i=1}^m c_iΠ_j a_j^{E_ij} = 0, with integers c_i, a_j and exponents E_ij in binary? Equivalently: does a sparse multivariate integer polynomial, given with binary exponents, vanish at a given integer point? The exact value has exponentially many digits. Reducing modulo random primes gives a coRP algorithm. Deterministically, Cucker–Koiran–Smale's gap theorem handles one base (cited by name, not opened). With several multiplicatively independent bases, cancellation among four or more terms is governed by S-unit equations, where no effective bound was known.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **ZT_m ∈ P for every fixed number of terms m**, with the number of bases, the exponents and the coefficients all in the input. Algorithm: join two terms when their ratio has height ≤ 2U_m(1+2n), and test each connected component exactly. Polynomial even for m up to about log log n/log log log n. The same holds over a fixed number field | proved from 13 |
| 2 | **Exponential equations with linear exponents.** Deciding ∃k ∈ ℕ^t (or ℤ^t) with Σ_i c_iΠ_j a_j^{ℓ_ij(k)} = 0 (ℓ_ij affine) is in NP for each fixed m, and in P for fixed (m, s, t) | proved from 13 |
| 3 | (a) Already m = 2 with the single base 2 is NP-hard (unbounded subset sum in the exponent), so Theorem 2 is tight. (b) With m in the input, the zero test is in coRP. (c) m = 2 is in P outright, and m = 3 for a bounded number of bases via Baker–Győry | proved, unconditional |
| 4 | **Ledger.** Statement 13 removes the randomness of sparse-exponential zero tests (Theorem 1, fixed-order Skolem). Statement 1 removes the randomness of Chebotarev prime selection. General identity testing and factoring over F_p are untouched by all 41. The two mechanisms are disjoint: 1 certifies nonvanishing modulo small primes, 13 certifies nonvanishing over ℚ through a size bound | proved (classification) |

## Why the announced statement matters, and what it does not do

In a vanishing sum, split the terms into minimal vanishing blocks. Theorem A (the linear unit theorem from statement 13) makes all ratios inside a block small, of height linear in the input. Terms whose ratios are large cannot cancel, so the sum vanishes iff each "near" cluster vanishes, and each cluster is computed exactly. Before the announcement this was effective only for three terms (Baker), and with a bound exponential in the number of primes involved.

Statement 1 cannot replace this: a nonzero sum such as 2^{lcm(1,…,y)} − 1 is divisible by every odd prime up to y. Prime sampling needs an existence statement for non-dividing primes, and none of the 41 statements gives one for sums of four or more terms.

## Relation to earlier packages

- AnnouncedERHAndTheRandomisedStepsOfRecentPackages, row F(i), called identity-testing randomness untouched by the 41. That holds for general circuits. For sparse exponential sums it is removed by 13.
- FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace is the one-parameter, matrix-power case of the same mechanism.
- LinearHeightUnitEquationsAndTheSubspaceComplexityMap, Thm B (S-unit equations with the primes in the input) is the case of free exponents. Theorem 2 covers exponents tied to shared parameters, which is the form in which Mann data and Presburger arithmetic with powers (the expansion (ℤ, +, 2^ℕ, 3^ℕ, 5^ℕ) treated in earlier packages) meet unit equations.

## Prior art

Cucker, Koiran and Smale (integer roots of sparse univariate polynomials in polynomial time, by a gap theorem) and H. W. Lenstra Jr. (small-degree factors of lacunary polynomials) are the one-variable ancestors; both are cited by name, not opened. Theorem 1 is the multivariate gap principle, made effective by statement 13. We found no earlier deterministic algorithm for m ≥ 4 terms with several independent bases.

## Open questions

1. Is the sign of a sparse exponential sum (PosSLP for this class) decidable in polynomial time at fixed m? Statement 13 gives growth lower bounds, but the precision they demand appears to be exponential.
2. With m in the input: is ZT in P? It is in coRP, and statement 13 gives time polynomial only for m = O(log log n/log log log n).
3. Does any of the 41 statements give a small non-dividing prime for a nonzero sum of four powers?

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (EffectiveSubspace.lean, ExtendedRiemannHypothesis.lean). F. Cucker, P. Koiran, S. Smale. H. W. Lenstra Jr. (lacunary polynomials; integer programming in fixed dimension). E. Bach, J. Driscoll, J. Shallit (factor refinement). C. H. Papadimitriou (small solutions of integer programs). G. S. Lueker (unbounded subset sum). A. Baker, K. Győry. S. Evdokimov.
