import Mathproof.H10NumberFields.R3Full
import Mathproof.H10NumberFields.R4DLemma36
import Mathproof.H10NumberFields.R4DCheb
import Mathproof.H10NumberFields.R4DBox

/-!
# `R3Full.undecidable` without `Gap_Lemma36_one`, `Gap_Lemma36_two`,
`Gap_Lemma38Cheb`

* `Gap_Lemma36_one`: **proved** (`R4D.gap_lemma36_one_proved`).
* `Gap_Lemma36_two`: reduced to `R4D.Gap_Lemma36_two_Frob` (the CM Frobenius of the reduction and
  formula (3.4)); the formal-group half is proved (`R4D.gap_lemma36_two_of_frob`).
* `Gap_Lemma38Cheb`: reduced to `R4D.Gap_Lemma38_ChebClass` (Galois/Kummer/narrow class field
  placement of the Chebotarev class), `R4D.Gap_UnitAdjust` (totally positive unit adjustment)
  and `R4D.Gap_KMM817` ([KMM+20, Prop 8.17] verbatim); the analytic Chebotarev step is TauCeti's
  natural-density theorem (`R4D.count_lower`) and the counting is proved
  (`R4D.gap_lemma38Cheb_of`, `R4D.gap_boxTransfer_of`).
-/

namespace H10NumberFields
namespace R4DFinal

open R3A

/-- `R3Full.undecidable` with `Gap_Lemma36_one` removed, `Gap_Lemma36_two` replaced by the
Frobenius input and `Gap_Lemma38Cheb` replaced by its Galois half plus the box transfer. -/
theorem undecidable_box (g33 : Gap_Lemma33) (gF36 : R4D.Gap_Lemma36_two_Frob)
    (gFr : Gap_FrobSplit) (gCC : R4D.Gap_Lemma38_ChebClass) (gBT : R4D.Gap_BoxTransfer)
    (gDef : Gap_Def311) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R3Full.undecidable g33 R4D.gap_lemma36_one_proved (R4D.gap_lemma36_two_of_frob gF36) gFr
    (R4D.gap_lemma38Cheb_of gCC gBT) gDef gK g314 gN gC hA K

/-- **Main round-4 D theorem**: the box transfer split further into the unit adjustment and
[KMM+20, Prop 8.17]. -/
theorem undecidable (g33 : Gap_Lemma33) (gF36 : R4D.Gap_Lemma36_two_Frob)
    (gFr : Gap_FrobSplit) (gCC : R4D.Gap_Lemma38_ChebClass) (gU : R4D.Gap_UnitAdjust)
    (g817 : R4D.Gap_KMM817) (gDef : Gap_Def311) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_box g33 gF36 gFr gCC (R4D.gap_boxTransfer_of gU g817) gDef gK g314 gN gC hA K

end R4DFinal
end H10NumberFields

#print axioms H10NumberFields.R4DFinal.undecidable_box
#print axioms H10NumberFields.R4DFinal.undecidable
