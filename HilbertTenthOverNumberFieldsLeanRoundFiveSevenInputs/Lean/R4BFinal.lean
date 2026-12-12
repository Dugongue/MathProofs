import Mathproof.H10NumberFields.R3Full
import Mathproof.H10NumberFields.R4BLemma310CRT
import Mathproof.H10NumberFields.R4BNormPoly

/-!
# `R3Full.undecidable` with `Gap_Lemma310_CRT` removed and `Gap_NormPolyCore`
replaced by the strictly smaller `R4B.Gap_NormPolySplit`

* `R3B.Gap_Lemma310_CRT` is proved (`R4B.gap_Lemma310_CRT_proved`).
* `R3B.Gap_NormPolyCore` follows from `R4B.Gap_NormPolySplit` (`R4B.gap_NormPolyCore_of_split`);
  the local valuation argument is proved (`R4B.np2_core`).
-/

namespace H10NumberFields
namespace R4BFinal

open R3A

theorem undecidable (g33 : Gap_Lemma33) (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gFr : Gap_FrobSplit) (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311)
    (gK : R2D.Gap_KMM20) (g314 : R3B.Gap_Prop314Z) (gS : R4B.Gap_NormPolySplit)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R3Full.undecidable g33 g36a g36b gFr gCh gDef gK g314 (R4B.gap_NormPolyCore_of_split gS)
    R4B.gap_Lemma310_CRT_proved hA K

end R4BFinal
end H10NumberFields

#print axioms H10NumberFields.R4BFinal.undecidable
