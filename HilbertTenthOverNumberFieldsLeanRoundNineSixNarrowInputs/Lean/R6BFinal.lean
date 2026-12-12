import Mathproof.H10NumberFields.R6BEndo
import Mathproof.H10NumberFields.R6CFinal
import Mathproof.H10NumberFields.R6DFinal
import Mathproof.H10NumberFields.R6APointReduction

/-!
# assembly

`R5D.Gap_FrobInEis` is proved (`R6B.gap_FrobInEis_proved`, endomorphism route: the commutant of
`[ω]` in TauCeti's `End(E)` is `ℤ[ω]`), so it disappears from the main theorem. Consequently
round 6 C's weaker sub-gap `R6C.Gap_FrobModN` is proved as well.
-/

namespace H10NumberFields
namespace R6BFinal

/-- C's sub-gap, discharged. -/
theorem gap_FrobModN_proved : R6C.Gap_FrobModN :=
  R6C.gap_frobModN_of_frobInEis R6B.gap_FrobInEis_proved

/-- R6-C's assembly with `Gap_FrobModN` removed (keeps `gKM`). -/
theorem undecidable_C (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6CFinal.undecidable gSel gRed gap_FrobModN_proved gKM g817 gK g314 hA K

/-- **R5Full minus `gFE` and (with R6-D) minus `gKM`.** -/
theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (g817 : R4D.Gap_KMM817) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6DFinal.undecidable gSel gRed R6B.gap_FrobInEis_proved g817 gK g314 hA K

/-- **Round 6 combined (A + B + D)**: only the out-of-scope gaps `gSel`, `g817`, `gK`, `g314`
remain. -/
theorem undecidable_ABD (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable gSel R6A.gap_PointReduction_proved g817 gK g314 hA K

end R6BFinal
end H10NumberFields

#print axioms H10NumberFields.R6BFinal.gap_FrobModN_proved
#print axioms H10NumberFields.R6BFinal.undecidable
#print axioms H10NumberFields.R6BFinal.undecidable_ABD
