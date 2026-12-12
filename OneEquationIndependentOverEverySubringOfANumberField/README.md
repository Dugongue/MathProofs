# One equation independent of a given theory over every subring of a number field at once

**Status: written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md).

## Summary

ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale, arXiv 2612.08971), and one integer polynomial per field defines ℤ in every subring of that field (repository package HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField). We combine this with Davis's diagonal argument.

For every number field F and every consistent theory T with c.e. axioms interpreting Robinson's Q (PA, ZF, ZFC, NF, EFA, …) there is one integer polynomial P_T, computable from T, that

- has no zero in F, and so none in any subring of F;
- is not provably zero-free in T over **any** c.e. subring of F: not over O_F, not over F, not over any O_{F,S} with S c.e.;
- is not provably solvable in T over any of them either, if T is Σ⁰₁-sound.

T does not have to prove anything about number fields: only the truth of the subring-uniform definition is used. If T proves it (for example ZFC), a second polynomial Q_T is T-provably equivalent to ¬Con(T) over every subring of F at once.

## Main results

| # | Statement |
|---|---|
| Thm 1 | One polynomial P_T in N_F unknowns: zero-free in F, and T proves its unsolvability over no c.e. subring of F. |
| Thm 2 | For T proving (★) and the uniform definition: T ⊢ ∀R ⊆ F (Q_T solvable in R ↔ ¬Con(T)). |
| Lemma 2.1 | ν(R) ≤ n whenever HTP_n(R) is Σ⁰₁-hard by a computable reduction (R c.e.). |
| Cor 2.2 | Unknown counts for independence: ℤ 5 (ℕ: 4), ℚ 22, ℚ(i) 54, real / imaginary quadratic fields 101 / 114, all subrings of a quadratic field at once 102 / 115, all subrings of any F at once N_F. |
| Prop 2.3 | One unknown never suffices over O_F or F (EFA decides). |
| Prop 2.4 | Degree ≤ 2 never suffices over F for T ⊇ ZF (Hasse–Minkowski). |

## What changed versus earlier packages

- **ExplicitFourUnknownEquationsIndependentOfPAZFAndNF** treated ℤ, ℕ and ℚ (27 eventually explicit, 87 explicit). The ℚ count drops to 22 now that abc over ℚ is a theorem, and the statement extends to every number field and every subring.
- **IndependenceForRingSolvabilityDoneCorrectly** (Theorem 2.1: over ℤ independence occurs only for unsolvability) holds verbatim over every c.e. subring of a number field, since solvability is Σ⁰₁ there by Theorem 1 of DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing.

## Open questions

1. Is ν(F) ≤ 3 for some number field F? Is ν(ℚ) < 22?
2. One equation independent over all number fields at once. A single definition of ℤ along a large tower is impossible (Bhargava–Burungale, Remark 4.4).
3. Does PA prove (★) for some F ≠ ℚ? Theorem 2 needs it, Theorem 1 does not.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman. M. Davis (the diagonal argument, 1973); K. Gödel; Y. Matiyasevich, J. Robinson, H. Putnam; H. Gaifman and C. Dimitracopoulos (MRDP in IΔ₀ + exp). Z.-W. Sun and J. Xie (arXiv 2612.00568, named input for the ℤ row); J. Brox and the ℤℚ Diophantine Project (field counts). H. Hasse and H. Minkowski.
