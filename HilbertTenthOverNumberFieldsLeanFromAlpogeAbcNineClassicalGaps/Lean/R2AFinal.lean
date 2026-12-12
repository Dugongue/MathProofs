import Mathproof.H10NumberFields.L1Final
import Mathproof.H10NumberFields.R2AOmegaAut

/-!
# the final theorem with the three §4.1 Gaps discharged

Remaining hypotheses: `Gap_Prop313` (L3) and `L4.Gap_Prop42`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2A

theorem undecidable_of_gaps_R2A (g313 : Gap_Prop313) (g42 : L4.Gap_Prop42)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_of_gaps g313 gap_multipleCoordsDioph_proved gap_heightBasis_proved
    gap_neronTateLower_proved g42 hA K

/-- Proposition 4.1 for the handoff with no Gap hypotheses. -/
theorem prop41_proved {K : Type} [Field K] [NumberField K] (D : Sec3Handoff K) :
    L4.IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0)) :=
  L4.prop41 gap_multipleCoordsDioph_proved gap_heightBasis_proved gap_neronTateLower_proved D

end R2A
end H10NumberFields

#print axioms H10NumberFields.R2A.undecidable_of_gaps_R2A
#print axioms H10NumberFields.R2A.prop41_proved
