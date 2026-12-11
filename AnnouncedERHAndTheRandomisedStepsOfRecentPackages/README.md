# The announced ERH and the randomised or GRH-conditional steps of the tensor, wall and Erdős–Straus packages

**Status: informal, not independently audited.**

**Label.** Given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Only statement 1 (`ExtendedRiemannHypothesis.lean`) is used: RH for every Dedekind zeta function. Statements 2 and 3 are never needed. The derivations are proved.

## Question

The GRH ledger of this repository (GRHDependencyTableForArithmeticDecisionResults and its companions) was written before the tensor-isomorphism, concurrence-wall and Hexagon-crossover packages of the following days. Those packages contain one result stated "under GRH", several "in AM under GRH" remarks, one external input assuming GRH, and many randomised steps. Which of them does the announced ERH discharge? Which become deterministic, and to what time bound? Which are untouched, and why?

## Results

| # | Statement | Status |
|---|---|---|
| A | **Global special-linear tensor isomorphism over number fields** (Result 3 of GlobalSpecialLinearTensorIsomorphismByReductionModPrimes). The GRH input there is RH for ζ_L, L = K(ζ_n, x^{1/n}). This is a Kummer field, generally non-abelian over ℚ, so the Lean-verified Dirichlet GRH does not suffice and statement 1 does. Given statement 1, Result 3 holds. Moreover its **place selection becomes deterministic**: enumerate every degree-1 prime of K of norm ≤ X with X = poly(input, promise), finding the primes by exhaustive root search modulo p ≤ X. The reduction is then randomised only inside the finite-field hypothesis (H_fin). If (H_fin) is deterministic, so is the whole reduction | proved, given 1 |
| A′ | Explicit window. If c ≠ 1, at least a fraction 1/(2nφ(n)) of the good degree-1 primes of norm ≤ X detect c, once √X/log X ≥ C·n²·(log d_L + n²[K:ℚ]·log X + #Bad) for an absolute constant C. Here log d_L ≤ poly(n, [K:ℚ], log d_K, H_g) | proved, given 1 (Lagarias–Odlyzko, cited) |
| B | **Kummer representatives / power nonresidues** (caveat in ShrinkingTheSpecialLinearTensorIsomorphismQuestion). For prime fields F_p this is deterministic polynomial time already from the Lean-verified Dirichlet GRH (Bach's bound 2 log² p for the least r-th power nonresidue). For F_{p^k} it is deterministic polynomial time given statement 1 (Buchmann–Shoup; needs finite-order Hecke GRH, which statement 1 gives) | proved, given 1 (cited theorems) |
| C | **The concurrence wall over algebraically closed fields of characteristic 0** (FieldClassificationOfTheConcurrenceWallAtThree, row "ℂ, ℚ̄, …"). The problem is in AM ⊆ Π₂^p given statement 1. It is not coNP-hard unless PH collapses to its second level. In characteristic p > 0, nothing changes: Koiran's prime-counting argument is a characteristic-0 argument | proved, given 1 (via HilbertNullstellensatzInAMUnderAnnouncedERH) |
| D | **Erdős–Straus witness moduli** (the external input hexagon:2612.00878 used in ErdosStrausWitnessModuliThinBasesAndPowerfulPartManinCrossover). Its hypothesis is GRH for Dirichlet L-functions, which is already Lean-verified. Statement 1 adds nothing. The input remains an unaudited preprint | proved (classification) |
| E | **Polynomial factoring and root finding over F_q** (Wedderburn decompositions, Jennrich eigenvalues, transporter search in the tensor packages). Under the Lean-verified Dirichlet GRH these become deterministic quasi-polynomial, (n^{log n} log q)^{O(1)} (Evdokimov, after reduction to the prime field). Statement 1 does not improve this to polynomial time: no known GRH-type argument factors polynomials over F_p deterministically in polynomial time | proved (classification) |
| F | **Untouched randomness.** (i) EqSLP / identity-testing randomness (SkolemProblemAtEveryFixedOrderInCoRP, Schwartz–Zippel steps); (ii) random group elements in Las Vegas canonical forms (Qiao–Sun based packages); (iii) random field elements for generic-position arguments over large fields. None of these concerns the distribution of primes or residues, so no Riemann hypothesis bears on them | proved (classification: the randomness is not number-theoretic) |
| G | **Ledger rule.** A randomised step is derandomised by statement 1 iff it samples primes, prime ideals or residues to hit a Chebotarev set of positive density in a field of polynomially bounded log-discriminant. It then becomes deterministic with polynomially many trials. Steps that sample polynomials or group elements are not affected | proved (rule, with A, B as instances) |

## What is new

Results A and A′ are new: the dependence of Result 3 on a non-abelian Kummer field (so on ERH, not on the Lean-verified Dirichlet GRH), and its deterministic place selection. The rest updates the ledger to packages written after it. It sharpens GlobalSpecialLinearTensorIsomorphismByReductionModPrimes (randomised place sampling under unspecified GRH, now deterministic under the announced ERH alone) and FieldClassificationOfTheConcurrenceWallAtThree ("in AM under GRH", now resting on statement 1 alone).

## Open questions

- Is the characteristic-p Nullstellensatz problem HN_p in AM under any Riemann hypothesis?
- Is (H_fin), the finite-field special-linear reduction, derandomisable? It is the only remaining randomness in Result A.
- Deterministic polynomial-time factoring over F_p: no announced statement reaches it.

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (`ExtendedRiemannHypothesis.lean`). L. Alpöge et al., Lean proof of RH and GRH for Dirichlet L-functions, November 2026 (Lean-verified, as recorded in the repository's GRH ledger). J. C. Lagarias and A. M. Odlyzko (effective Chebotarev under GRH for ζ_L), E. Bach (explicit least nonresidue bounds), J. Buchmann and V. Shoup (nonresidues in F_{p^k}), S. Evdokimov (quasi-polynomial factoring under GRH), P. Koiran (HN ∈ AM under GRH), Y. Qiao and X. Sun (canonical forms), T. Murakami (hexagon:2612.00878). All cited by name, not opened in this run. W. Grunwald and S. Wang (Grunwald–Wang theorem).

Proofs: [Proof.md](Proof.md).
