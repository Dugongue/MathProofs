import Mathproof.H10NumberFields.R2AFinal
import Mathproof.H10NumberFields.R2DProp313

/-!
# final wrapper with `Gap_Prop313` replaced by its sub-gaps

`R2D.undecidable_of_gaps'`: abc (Alpöge) + the sub-gaps of `Gap_Prop313` (R2DProp313) +
`L4.Gap_Prop42` imply `¬ H10Decidable K`. The §4.1 gaps are discharged by R2-A
(`R2A.undecidable_of_gaps_R2A`). The unpublished [BB26-Th, Thm. A] is the hypothesis `gBB`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2D

theorem undecidable_of_gaps' (gS : Gap_Sec3Setup) (gK : Gap_KMM20)
    (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : Gap_Lemma310_proof) (gR : Gap_Rumely) (gSi : Gap_Siegel4) (g42 : L4.Gap_Prop42)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R2A.undecidable_of_gaps_R2A (gap_Prop313_of_sources gS gK gBB gA3 gp gR gSi) g42 hA K

end R2D
end H10NumberFields

#print axioms H10NumberFields.R2D.undecidable_of_gaps'
