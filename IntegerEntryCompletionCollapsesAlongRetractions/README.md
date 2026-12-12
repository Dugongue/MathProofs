# Integer-entry completion collapses along ring retractions

Status: informal, not independently audited. Every statement below is PROVED in `Proof.md` (elementary), except where a cell is marked OPEN or a citation is marked as such.

## Summary

Low-rank completion problems with **integer** entries (COMPL_r(R), TCOMPL_2(R)), and more generally every problem "does a finite system of polynomial equations with integer coefficients have a solution in R", are invariant under ring retractions: if A ⊆ R is a subring and there is a ring homomorphism R → A restricting to the identity on A, the problem over R is the same problem over A. This trivial observation settles several cells that earlier packages of this repository listed as open or as undecidable, and it refutes one stated conjecture.

- **Rank-2 completion over F_q[t] and over ℤ[t] is decidable** (listed as open in RankTwoCompletionAndTheUnitsOfTheRing and in SharpThresholdLawIndex). Over F_q[t] *every* rank is decidable.
- **The unit law (Conjecture 7 of RankTwoCompletionAndTheUnitsOfTheRing) is false as stated.** For the ring of S-integers O_S = F_q[t, 1/t] of the global field F_q(t), S = {0, ∞}, the unit group F_q^× × t^ℤ is infinite and SL_2(O_S) is a lattice in a product of two rank-one groups, yet rank-2 (indeed every-rank) completion over O_S is decidable.
- **Two cells of the phase tables need correcting.** "F_q[t], rank 3: undecidable (Shitov + Koymans–Pagano)" (RankTwoCompletionAndTheUnitsOfTheRing) and "F_q[t]: universal at rank ≥ 3" (SharpThresholdLawIndex) are false for integer entries: COMPL_r(F_q[t]) is decidable for every r. Corollary 4 of TensorRankTwoCompletionIsUndecidable ("TCOMPL_2 undecidable over every infinite finitely generated integral domain") is false for F_q[t] with its own convention that POLY(R) has integer coefficients. The cited Koymans–Pagano consequence concerns Hilbert's tenth problem with coefficients from the ring.
- **With ring entries the picture changes.** If the entries may be taken from ℤ[t] ⊂ F_q[t], rank-3 completion over F_q[t] is undecidable (Pheidas, Videla), and fixed-pattern universality holds with markings that are not linear.
- **Linear markings are periodic in positive characteristic.** For a fixed object over a ring of characteristic p, any answer set with markings entering linearly is periodic modulo p in each parameter, so it is decidable. Fixed-object universality in the sense of FixedObjectUniversalityForDecisionProblems is impossible there; universality needs nonlinear markings such as t^n.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Retraction principle: Φ(R) ⟺ Φ(A) for every positive-existential sentence Φ with integer coefficients, whenever A is a retract of R | PROVED |
| 2 | COMPL_r(R) ≡ COMPL_r(A), TCOMPL_2(R) ≡ TCOMPL_2(A), POLY(R) ≡ POLY(A) (identity reductions) | PROVED |
| 3 | For k[t_1, …, t_m], k[t^{±1}], k[[t]], the group ring k[G] (any group G), and every ring of S-integers of a global function field with constant field F_q and a degree-one place outside S: every integer-entry completion problem equals the same problem over the coefficient field. Over a finite coefficient field it is decidable for every rank | PROVED |
| 4 | For ℤ[t_1, …, t_m], ℤ[t^{±1}] and ℤ[G]: integer-entry completion equals completion over ℤ. Rank 1 decidable, rank 2 decidable (via RankTwoIntegerMatrixCompletionIsDecidable), rank ≥ 3 undecidable with one fixed pattern (FixedObjectUniversalityForDecisionProblems, Thm 4.3) | PROVED |
| 5 | Counterexample to the unit law: O_S = F_q[t, 1/t] | PROVED |
| 6 | With entries in ℤ[t]: COMPL_3(F_q[t]; t) is undecidable for every q, via a direct many-one reduction from POLY(F_q[t]; t) | PROVED modulo Pheidas (q odd) and Videla (q even), cited by name |
| 7 | Periodicity: in characteristic p, every linearly marked answer set is invariant under (e, n) ↦ (e + p, n) and (e, n + p) | PROVED |
| 8 | COMPL_2(F_q[t]; t) (entries in ℤ[t]) | OPEN |

## Corrected phase table (rank-r completion, integer entries)

| ring | units | r = 1 | r = 2 | r ≥ 3 |
|---|---|---|---|---|
| ℤ, ℤ[t], ℤ[t^{±1}] | ±1, ±t^ℤ | decidable | decidable | undecidable, one fixed pattern universal |
| F_q[t], F_q[t^{±1}] | finite, infinite | decidable | decidable | **decidable** |
| ℚ[t], ℚ[t^{±1}] | ℚ^×, ℚ^× t^ℤ | decidable | undecidable, fixed pattern (= ℚ) | undecidable |
| ℂ[t] | ℂ^× | decidable | decidable (= ℂ) | decidable (= ℂ) |

The ℚ[t] row uses RankTwoRationalMatrixCompletionIsUndecidable (GenericGadgets addendum) and Bhargava–Burungale (arXiv 2611.16130).

## What the unit law should say

Restricted to rings of S-integers of **number fields**, Conjecture 7 is untouched by this observation: such a ring has no retraction onto a proper subring. Every ring map from O_S into a domain of characteristic 0 is injective, because each nonzero prime of O_S contains a rational prime, and an injective retraction is the identity. Over function fields the meaningful version allows entries in the ring (Result 8). The ℤ[1/p] and real quadratic cells remain OPEN.

## Prior art

The retraction principle is folklore. The classical statements of Hilbert's tenth problem for polynomial rings (Denef: R[t] for every domain R; Pheidas: F_q[t], q odd; Videla: q even) always allow the parameter t in the coefficients, which is exactly why they say nothing about the integer-coefficient problem. We found no source that applies the observation to matrix or tensor completion. The point of this package is that three statements in earlier packages of this repository overlooked it.

## Open questions

1. Rank-2 completion over F_q[t] with entries in ℤ[t] (Result 8). The unit group is finite and SL_2(F_q[t]) is an amalgam with locally finite vertex groups (Nagao).
2. Rank-2 completion over ℂ[t] with entries in ℤ[t]: is it ≡ H10(ℂ(t))-type problems, or decidable?
3. For a global function field with no degree-one place outside S, is integer-coefficient POLY(O_S) decidable?

## Credits

J. Denef; T. Pheidas; C. Videla; H. Nagao; Y. Shitov (arXiv 1611.01559); P. Koymans and C. Pagano (arXiv 2412.01768); M. Bhargava and A. Burungale (arXiv 2611.16130); G. Margulis.
