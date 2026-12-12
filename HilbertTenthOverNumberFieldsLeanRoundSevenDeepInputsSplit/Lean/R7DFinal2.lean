import Mathproof.H10NumberFields.R6Full
import Mathproof.H10NumberFields.R7DDescent
import Mathproof.H10NumberFields.R7DTYZ

/-!
# the main theorem with Mordell–Weil proved

`R7DFinal.undecidable` with `Gap_MordellWeil` discharged (`R7D.gap_MordellWeil_proved`, Deicyde
port), `Gap_Descent` replaced by the strictly smaller `Gap_SelmerBound` (`R7DDescent`), and `Gap_TYZ`
split into the peer-reviewed TYZ statement for the first genus sum (`Gap_TYZ5a`) and Smith's
unrefereed determinant identity, row 5(a) (`Gap_Smith5a`) (`R7DTYZ`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7DFinal2

open R7D

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20)
    (gT : Gap_TYZ) (gR : Gap_RootNumber) (gGZ : Gap_GZ)
    (gS : Gap_SelmerBound) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6Full.undecidable gSel g817 gK (gap_Prop314Z_of_selmer gT gR gGZ gS g311 gWA) hA K

/-- The same with `Gap_TYZ` split into TYZ (first genus sum, refereed) and Smith row 5(a). -/
theorem undecidable_5a (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20)
    (gT5 : Gap_TYZ5a) (gSm : Gap_Smith5a) (gR : Gap_RootNumber) (gGZ : Gap_GZ)
    (gS : Gap_SelmerBound) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable gSel g817 gK (gap_TYZ_of_5a gT5 gSm) gR gGZ gS g311 gWA hA K

end R7DFinal2
end H10NumberFields

#print axioms H10NumberFields.R7DFinal2.undecidable
#print axioms H10NumberFields.R7DFinal2.undecidable_5a
