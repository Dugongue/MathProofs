import Mathproof.H10NumberFields.R8SDGenusPoint
import Mathproof.H10NumberFields.R8DSelmer
import Mathproof.H10NumberFields.R8DSmith

/-!
# final theorems with `Gap_SelmerBound` and `Gap_Smith5a` discharged

* `R8D.gap_SelmerBound_proved : R7D.Gap_SelmerBound` (`R8DSelmer.lean`: Deicyde's `Sel₂` system,
  `prop0`, vendored under `Vendor/Deicyde`, Apache-2.0).
* `R8D.Smith.gap_Smith5a_proved : R7D.Gap_Smith5a` (`R8DSmith.lean`: Smith's row-5(a) identity,
  proved on Deicyde's forest machinery).

`undecidable`: `R7Full.undecidable` with those two inputs removed (9 inputs instead of 11).
`undecidable_genusPt`: `R8SD.undecidable_genusPt` with those two inputs removed (7 instead of 9).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8DFinal

open R3A

/-- `R7Full.undecidable` with `gSm` and `gSB` proved (9 inputs). -/
theorem undecidable (gU : R7C.Gap_A1_SelmerUpper)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gT5 : R7D.Gap_TYZ5a) (gRN : R7D.Gap_RootNumber) (gGZ : R7D.Gap_GZ)
    (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R7Full.undecidable gU gR gGY g7 gT5 R8D.Smith.gap_Smith5a_proved gRN gGZ
    R8D.gap_SelmerBound_proved g311 gWA hA K

/-- `R8SD.undecidable_genusPt` with `gSm` and `gSB` proved (7 inputs). -/
theorem undecidable_genusPt (gU : R7C.Gap_A1_SelmerUpper)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gP : R8SD.Gap_TYZGenusPt5a) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R8SD.undecidable_genusPt gU gR gGY g7 gP R8D.Smith.gap_Smith5a_proved
    R8D.gap_SelmerBound_proved g311 gWA hA K

end R8DFinal
end H10NumberFields

#print axioms H10NumberFields.R8D.gap_SelmerBound_proved
#print axioms H10NumberFields.R8D.Smith.gap_Smith5a_proved
#print axioms H10NumberFields.R8DFinal.undecidable
#print axioms H10NumberFields.R8DFinal.undecidable_genusPt
