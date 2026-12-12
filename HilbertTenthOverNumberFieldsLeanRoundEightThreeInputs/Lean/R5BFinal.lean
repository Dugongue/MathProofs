import Mathproof.H10NumberFields.R4Full
import Mathproof.H10NumberFields.R5BDef311Dioph

/-!
# R4Full's theorem with `R4A.Gap_Def311Dioph` removed

`R5B.gap_Def311Dioph_proved : R4A.Gap_Def311Dioph` (R5BDef311Dioph) discharges the Diophantine
clause of Definition 3.11 (Weil restriction of Lemma 3.10 over `M`, the §3.1 point coding).
-/

namespace H10NumberFields
namespace R5BFinal

theorem undecidable (gE : R4C.Gap_EisRankOne) (gSel : R4C.Gap_Lemma33_Selmer)
    (gF36 : R4D.Gap_Lemma36_two_Frob)
    (gCC : R4D.Gap_Lemma38_ChebClass) (gU : R4D.Gap_UnitAdjust) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gNS : R4B.Gap_NormPolySplit)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R4Full.undecidable gE gSel gF36 gCC gU g817 R5B.gap_Def311Dioph_proved gK g314 gNS hA K

end R5BFinal
end H10NumberFields

#print axioms H10NumberFields.R5BFinal.undecidable
