import Mathproof.H10NumberFields.Main
import Mathproof.H10NumberFields.L2Lemma51
import Mathproof.H10NumberFields.L4Section4
import Mathproof.H10NumberFields.L4DPRMTransfer

/-!
# Final assembly: H10 is undecidable over every number field, from Alpöge's abc

`undecidable_of_gaps`: Alpöge's `AbcInequalityFields.Statement` plus the five remaining Gap
hypotheses of Theorem B imply `¬ H10Decidable K` for every number field `K`.

Route (arXiv 2612.08971, proof of Corollary 1.4, l.1678):
* (1.1) with `κ = 1/(4[K:ℚ])` for `Θ = {0,…,5}`, `H = K`, no poles:
  `H10NumberFields.L2.heightHypothesis_of_abc`.
* `|Θ| = 6` is even and `κ ≤ 1/(4d)`, so Lemma 3.2 (translates) is not needed:
  `H10NumberFields.prop31_small_kappa`.
* Prop. 4.1, 4.2 and "Proof of Theorem B": `L4.prop41`, `Gap_Prop42`,
  `L4.integersDiophantine_of_prop42`.
* DPRM transfer: `H10NumberFields.L4.dprmTransfer`.

When the five Gaps are proved, `undecidable_of_gaps` specializes to the target
`theorem undecidable (hA : AbcInequalityFields.Statement) (K) : ¬ H10Decidable K`.
-/

set_option autoImplicit false

namespace H10NumberFields

open Module

/-- Theorem B restricted to even `|Θ|` and `κ ≤ 1/(4d)`: no Lemma 3.2 needed. -/
theorem theoremB_small_kappa (g313 : Gap_Prop313)
    (gM : L4.Gap_MultipleCoordsDioph) (gB : L4.Gap_HeightBasis) (gN : L4.Gap_NeronTateLower)
    (g42 : L4.Gap_Prop42)
    (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H] (M : Marks K) (B : PoleBounds K M)
    (hev : Even M.Θ.card) (C κ : ℝ) (hC : 0 < C) (hκ0 : 0 < κ)
    (hκ : κ ≤ 1 / (4 * finrank ℚ K)) (hH : HeightHypothesis H M B C κ) :
    IntegersDiophantine K := by
  obtain ⟨D⟩ := prop31_small_kappa g313 H M B hev C κ hC hκ0 hκ hH
  obtain ⟨I, hI, hI₁, hI₂⟩ := g42 K D (L4.prop41 gM gB gN D)
  exact L4.integersDiophantine_of_prop42 D I hI hI₁ hI₂

/-- **abc over number fields ⇒ H10 undecidable over every number field**, modulo the five
remaining Theorem B Gaps (Gap_Lemma32 is not used). -/
theorem undecidable_of_gaps (g313 : Gap_Prop313)
    (gM : L4.Gap_MultipleCoordsDioph) (gB : L4.Gap_HeightBasis) (gN : L4.Gap_NeronTateLower)
    (g42 : L4.Gap_Prop42)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K := by
  apply L4.dprmTransfer K
  obtain ⟨C, hC, hH⟩ :=
    L2.heightHypothesis_of_abc hA K (marks06 K) (marks06_contains K) K (noPoles K _)
  have hd : (0 : ℝ) < (finrank ℚ K : ℝ) := by exact_mod_cast Module.finrank_pos
  exact theoremB_small_kappa g313 gM gB gN g42 K K (marks06 K) (noPoles K _)
    (by rw [marks06_card]; decide) C _ hC (div_pos one_pos (by linarith)) le_rfl hH

/-- Full Theorem B as the only remaining input. -/
theorem undecidable_of_theoremB (hB : TheoremB)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_of_interfaces' hB L2.lemma51Belyi L4.dprmTransfer hA K

end H10NumberFields

#print axioms H10NumberFields.theoremB_small_kappa
#print axioms H10NumberFields.undecidable_of_gaps
#print axioms H10NumberFields.undecidable_of_theoremB
