import Mathproof.H10NumberFields.R4Full
import Mathproof.H10NumberFields.R5AEisRankOne
import Mathproof.H10NumberFields.R5ANormPolySplit

/-!
# assembly

`R4Full.undecidable` with `R4C.Gap_EisRankOne` (`R5A.gap_EisRankOne_proved`) and
`R4B.Gap_NormPolySplit` (`R5A.gap_NormPolySplit_proved`) discharged.
-/

namespace H10NumberFields
namespace R5AFinal

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer)
    (gF36 : R4D.Gap_Lemma36_two_Frob)
    (gCC : R4D.Gap_Lemma38_ChebClass) (gU : R4D.Gap_UnitAdjust) (g817 : R4D.Gap_KMM817)
    (gDD : R4A.Gap_Def311Dioph) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R4Full.undecidable R5A.gap_EisRankOne_proved gSel gF36 gCC gU g817 gDD gK g314
    R5A.gap_NormPolySplit_proved hA K

end R5AFinal
end H10NumberFields

#print axioms H10NumberFields.R5AFinal.undecidable
