import Mathproof.H10NumberFields.R8AFinal
import Mathproof.H10NumberFields.R8DFinal
import Mathproof.H10NumberFields.R8BMajFinal

/-!
# combined assemblies (A's `g311`, `gWA` with D's `gSm`, `gSB` and B's chain)

Nothing is proved here beyond plugging the discharged inputs into existing assemblies:
`R8A.gap_Prop311_proved`, `R8A.gap_WeakApprox_proved`, `R8D.Smith.gap_Smith5a_proved`,
`R8D.gap_SelmerBound_proved`, into `R8SD.undecidable_genusPt` (5 inputs left) and
`R8BFinal.undecidable_PR` (3 inputs left).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8AFinal

open R3A

/-- `R8SD.undecidable_genusPt` with `gSm gSB g311 gWA` discharged: inputs `gU gR gGY g7 gP`. -/
theorem undecidable_genusPt_AD (gU : R7C.Gap_A1_SelmerUpper)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gP : R8SD.Gap_TYZGenusPt5a)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R8SD.undecidable_genusPt gU gR gGY g7 gP R8D.Smith.gap_Smith5a_proved R8D.gap_SelmerBound_proved
    R8A.gap_Prop311_proved R8A.gap_WeakApprox_proved hA K

/-- `R8BFinal.undecidable_PR` with `gSm gSB g311 gWA` discharged: inputs `gU gPR gP`. -/
theorem undecidable_PR_ABD (gU : R7C.Gap_A1_SelmerUpper) (gPR : R8B.Gap_KMM_MajorantPR)
    (gP : R8SD.Gap_TYZGenusPt5a)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R8BFinal.undecidable_PR gU gPR gP R8D.Smith.gap_Smith5a_proved R8D.gap_SelmerBound_proved
    R8A.gap_Prop311_proved R8A.gap_WeakApprox_proved hA K

end R8AFinal
end H10NumberFields

#print axioms H10NumberFields.R8AFinal.undecidable_genusPt_AD
#print axioms H10NumberFields.R8AFinal.undecidable_PR_ABD
