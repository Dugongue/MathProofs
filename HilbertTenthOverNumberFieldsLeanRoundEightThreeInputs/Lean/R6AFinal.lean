import Mathproof.H10NumberFields.R5Full
import Mathproof.H10NumberFields.R6APointReduction

/-!
# R5Full with `R5D.Gap_PointReduction` removed

`R5D.Gap_PointReduction` is proved in `R6APointReduction.lean` (TauCeti's good-reduction
homomorphism, Silverman AEC VII.2.1). Remaining hypotheses are those of `R5Full.undecidable`
minus `gRed`.
-/

namespace H10NumberFields
namespace R6AFinal

open R3A

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer) (gFE : R5D.Gap_FrobInEis)
    (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R5Full.undecidable gSel R6A.gap_PointReduction_proved gFE gKM g817 gK g314 hA K

end R6AFinal
end H10NumberFields

#print axioms H10NumberFields.R6AFinal.undecidable
