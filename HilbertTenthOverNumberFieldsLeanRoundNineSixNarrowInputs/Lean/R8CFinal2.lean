import Mathproof.H10NumberFields.R8CFinal
import Mathproof.H10NumberFields.R8CSplit2

/-!
# R7Full with `gU` replaced by four R8C inputs

**Builds only after the one-line import fix in `R4CLemma33`** (see `R8CFinal.lean`
R8-C): it imports `R8CFinal`, which imports R7Full together with TauCeti's Galois cohomology.

Of the six split inputs of `R8CFinal.undecidable`, `Gap_KerTors` and `Gap_GoodLocal` are now
proved (`R8CKerTors`, `R8CGoodLocal`).
-/

namespace H10NumberFields
namespace R8CFinal2

theorem undecidable (gB : R8C.Gap_SelBase) (gL : R8C.Gap_LocalCmp) (gRc : R8C.Gap_Recip)
    (gF : R8C.Gap_ResidueFinal)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gT5 : R7D.Gap_TYZ5a) (gSm : R7D.Gap_Smith5a) (gRN : R7D.Gap_RootNumber) (gGZ : R7D.Gap_GZ)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R7Full.undecidable
    (R8CFinal.gap_A1_SelmerUpper_of_T (R8C.gap_A1_SelmerT_of_split4 gB gL gRc gF))
    gR gGY g7 gT5 gSm gRN gGZ gSB g311 gWA hA K

end R8CFinal2
end H10NumberFields

#print axioms H10NumberFields.R8CFinal2.undecidable
