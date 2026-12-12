import Mathproof.H10NumberFields.R5Full
import Mathproof.H10NumberFields.R6CFrobModN

/-!
# R5Full with `R5D.Gap_FrobInEis` weakened

`R5D.Gap_FrobInEis` (Frobenius is `[π]` on `E(L)` for every extension `L`) is replaced by the
strictly weaker `R6C.Gap_FrobModN` (Frobenius is some `[π_n]` on each torsion level `E(L)[n]`
over algebraically closed `L`); `gap_frobModN_of_frobInEis` shows the old hypothesis still plugs
in. `undecidable_cyclic` takes instead the Frobenius-free `R6C.Gap_EisTorsionCyclic`.
-/

namespace H10NumberFields
namespace R6CFinal

open R3A

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gFM : R6C.Gap_FrobModN)
    (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R4Full.undecidable R5A.gap_EisRankOne_proved gSel
    (R6C.gap_lemma36_two_frob_of_modN gRed gFM)
    (R5C.gap_Lemma38_ChebClass_of_moves gKM) R5C.gap_unitAdjust_proved g817
    R5B.gap_Def311Dioph_proved gK g314 R5A.gap_NormPolySplit_proved hA K

theorem undecidable_cyclic (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gC : R6C.Gap_EisTorsionCyclic)
    (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable gSel gRed (R6C.gap_frobModN_of_cyclic gC) gKM g817 gK g314 hA K

/-- The round-5 theorem is recovered. -/
theorem undecidable_of_frobInEis (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gFE : R5D.Gap_FrobInEis)
    (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable gSel gRed (R6C.gap_frobModN_of_frobInEis gFE) gKM g817 gK g314 hA K

end R6CFinal
end H10NumberFields

#print axioms H10NumberFields.R6CFinal.undecidable
#print axioms H10NumberFields.R6CFinal.undecidable_cyclic
#print axioms H10NumberFields.R6CFinal.undecidable_of_frobInEis
