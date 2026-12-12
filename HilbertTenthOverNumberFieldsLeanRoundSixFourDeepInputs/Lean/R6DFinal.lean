import Mathproof.H10NumberFields.R5Full
import Mathproof.H10NumberFields.R6DKummer

/-!
# assembly

`R5Full.undecidable` with `R5C.Gap_KummerMoves` removed (proved: `R6D.gap_KummerMoves_proved`,
inertia argument at `w | p`, arXiv 2612.08971 l.1349–1352).
-/

namespace H10NumberFields
namespace R6DFinal

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gFE : R5D.Gap_FrobInEis)
    (g817 : R4D.Gap_KMM817) (gK : R2D.Gap_KMM20) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R5Full.undecidable gSel gRed gFE R6D.gap_KummerMoves_proved g817 gK g314 hA K

end R6DFinal
end H10NumberFields

#print axioms H10NumberFields.R6DFinal.undecidable
