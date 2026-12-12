import Mathproof.H10NumberFields.R8SDGenusPoint
import Mathproof.H10NumberFields.R8ARealize
import Mathproof.H10NumberFields.R8AWeakApprox
import Mathproof.H10NumberFields.R8AGenusPoint

/-!
# the chain with `Gap_Prop311` and `Gap_WeakApprox` discharged

* `R8A.gap_Prop311_proved` (`R8ARealize`): v2 Thm 2.3 / slot-k §2.5, through Deicyde's slots and
  Selmer-system counts (vendored, Apache-2.0) and `R8ABridge`.
* `R8A.gap_WeakApprox_proved` (`R8AWeakApprox`): v1 §3.1 and Prop. 3.14 with explicit `D` and `t`.
* `R8A.gap_TYZGenusPt5a_at_21` (`R8AGenusPoint`): `R8SD.Gap_TYZGenusPt5a` is non-vacuous at `l = 21`.

`undecidable` is `R8SD.undecidable_genusPt` with these two inputs removed: 7 inputs
(gU gR gGY g7 gP gSm gSB) instead of 9. `undecidable_R7` is `R7Full.undecidable` likewise: 9 inputs
instead of 11.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8AFinal

open R3A

/-- `R8SD.undecidable_genusPt` without `g311` and `gWA` (7 inputs). -/
theorem undecidable (gU : R7C.Gap_A1_SelmerUpper)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gP : R8SD.Gap_TYZGenusPt5a) (gSm : R7D.Gap_Smith5a) (gSB : R7D.Gap_SelmerBound)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R8SD.undecidable_genusPt gU gR gGY g7 gP gSm gSB R8A.gap_Prop311_proved
    R8A.gap_WeakApprox_proved hA K

/-- `R7Full.undecidable` without `g311` and `gWA` (9 inputs). -/
theorem undecidable_R7 (gU : R7C.Gap_A1_SelmerUpper)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gT5 : R7D.Gap_TYZ5a) (gSm : R7D.Gap_Smith5a) (gRN : R7D.Gap_RootNumber) (gGZ : R7D.Gap_GZ)
    (gSB : R7D.Gap_SelmerBound)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R7Full.undecidable gU gR gGY g7 gT5 gSm gRN gGZ gSB R8A.gap_Prop311_proved
    R8A.gap_WeakApprox_proved hA K

end R8AFinal
end H10NumberFields

#print axioms H10NumberFields.R8A.gap_Prop311_proved
#print axioms H10NumberFields.R8A.gap_WeakApprox_proved
#print axioms H10NumberFields.R8A.gap_TYZGenusPt5a_at_21
#print axioms H10NumberFields.R8AFinal.undecidable
#print axioms H10NumberFields.R8AFinal.undecidable_R7
