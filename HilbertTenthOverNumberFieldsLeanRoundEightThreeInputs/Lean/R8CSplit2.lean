import Mathproof.H10NumberFields.R8CKerTors
import Mathproof.H10NumberFields.R8CGoodLocal

/-!
# `Gap_A1_SelmerT` from four inputs

`Gap_KerTors` (`R8CKerTors`) and `Gap_GoodLocal` (`R8CGoodLocal`) are proved; what remains of
the §A.1 Selmer bound is `Gap_SelBase`, `Gap_LocalCmp`, `Gap_Recip`, `Gap_ResidueFinal`.
GlueStoll-free: builds against the current closure.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8C

theorem gap_A1_SelmerT_of_split4 (gB : Gap_SelBase) (gL : Gap_LocalCmp) (gR : Gap_Recip)
    (gF : Gap_ResidueFinal) : Gap_A1_SelmerT :=
  gap_A1_SelmerT_of_split gB gL gap_GoodLocal_proved gR gF gap_KerTors_proved

end R8C
end H10NumberFields

#print axioms H10NumberFields.R8C.gap_A1_SelmerT_of_split4
