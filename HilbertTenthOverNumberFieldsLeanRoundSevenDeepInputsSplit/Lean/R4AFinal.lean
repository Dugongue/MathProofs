import Mathproof.H10NumberFields.R3Full
import Mathproof.H10NumberFields.R4ADef311

/-!
# R3Full's theorem with `Gap_FrobSplit` and `Gap_Def311` removed

* `Gap_FrobSplit` is proved outright (`R4A.gap_FrobSplit_proved`, `R4AFrobSplit`).
* `Gap_Def311` is reduced to its Diophantine clause `R4A.Gap_Def311Dioph`
  (`R4A.gap_Def311_of_dioph`, `R4ADef311`); all logical clauses of Def. 3.11 / Prop. 3.13 are proved.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4AFinal

open R3A

theorem undecidable (g33 : Gap_Lemma33) (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gCh : Gap_Lemma38Cheb) (gDD : R4A.Gap_Def311Dioph)
    (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R3Full.undecidable g33 g36a g36b R4A.gap_FrobSplit_proved gCh (R4A.gap_Def311_of_dioph gDD)
    gK g314 gN gC hA K

/-- Non-vacuity of `Def311.Cc`: it fails at the marks (`R(θ) = 0`), so the Diophantine clause
`Gap_Def311Dioph` is about a genuinely restrictive relation. -/
theorem not_Cc_of_mem {K : Type} [Field K] [NumberField K] (D : RankOneData K)
    (Sc : Finset (IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers D.M)))
    (Mk : Marks K) (f : Polynomial (NumberField.RingOfIntegers K)) (n₁ n₂ : ℤ × ℤ) {T : K}
    (hT : T ∈ Mk.Θ) : ¬ R4A.Def311.Cc D Sc Mk f n₁ n₂ T := by
  rintro ⟨_, _, _, _, _, hR, _⟩
  exact hR (Finset.prod_eq_zero hT (sub_self T))

end R4AFinal
end H10NumberFields

#print axioms H10NumberFields.R4AFinal.undecidable
#print axioms H10NumberFields.R4AFinal.not_Cc_of_mem
