import Mathproof.H10NumberFields.R6Full
import Mathproof.H10NumberFields.R7BKMM
import Mathproof.H10NumberFields.R7AKMM817
import Mathproof.H10NumberFields.R7BThm211Main

/-!
# assembly with `R2D.Gap_KMM20` replaced by its [KMMSY] architecture

`R6Full.undecidable` with `gK : R2D.Gap_KMM20` discharged by `R7B.gap_KMM20_of_sources` from
* `R7B.Gap_KMM_Thm211`  — [KMMSY, Thm 2.11 = Cor 8.29] (geometry of numbers);
* `R7B.Gap_KMM_RMST`    — [KMMSY, Thm 5.4] (relative multidimensional Szemerédi);
* `R7B.Gap_KMM_GY`      — [KMMSY, Thm 7.4 = Thm 6.2] (Goldston–Yıldırım type formula);
* `R7B.Gap_KMM_PrimeCount` — [KMMSY, Prop 7.8] (prime elements in boxes);
* `R7B.Gap_KMM_Sec7`    — [KMMSY, §7.2–§7.4] (`GY → PrimeCount → Majorant`).
The §7.5 deduction of Thm 2.8 and the deduction of Thm 1.4 are proved (`R7BKMM`).
-/

namespace H10NumberFields
namespace R7BFinal

/-- Main theorem with `R2D.Gap_KMM20` decomposed into the [KMMSY] architecture. -/
theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (g211 : R7B.Gap_KMM_Thm211) (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY)
    (gPC : R7B.Gap_KMM_PrimeCount) (g7 : R7B.Gap_KMM_Sec7) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6Full.undecidable gSel g817 (R7B.gap_KMM20_of_sources g211 gR gGY gPC g7) g314 hA K

/-- Coarser form: Thm 2.11 and Thm 2.8 of [KMMSY] in place of `R2D.Gap_KMM20`. -/
theorem undecidable_28 (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (g211 : R7B.Gap_KMM_Thm211) (g28 : R7B.Gap_KMM_Thm28) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6Full.undecidable gSel g817 (R7B.gap_KMM20_of g211 g28) g314 hA K

/-- Combined with (`R7A.gap_KMM817_proved`): `R4D.Gap_KMM817` removed as well. -/
theorem undecidable_AB (gSel : R4C.Gap_Lemma33_Selmer)
    (g211 : R7B.Gap_KMM_Thm211) (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY)
    (gPC : R7B.Gap_KMM_PrimeCount) (g7 : R7B.Gap_KMM_Sec7) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6Full.undecidable gSel R7A.gap_KMM817_proved
    (R7B.gap_KMM20_of_sources g211 gR gGY gPC g7) g314 hA K

/-- Round 7 B (continued): Thm 2.11 (`R7B.gap_KMM_Thm211_proved`) and Prop 7.8
(`R7B.gap_KMM_PrimeCount_proved`) proved; remaining [KMMSY] inputs: RMST, GY, §7.2–7.4. -/
theorem undecidable_AB2 (gSel : R4C.Gap_Lemma33_Selmer)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (g314 : R3B.Gap_Prop314Z) (hA : AbcInequalityFields.Statement)
    (K : Type) [Field K] [NumberField K] : ¬ H10Decidable K :=
  undecidable_AB gSel R7B.gap_KMM_Thm211_proved gR gGY R7B.gap_KMM_PrimeCount_proved g7 g314 hA K

/-- Coarse form: only [KMMSY] Thm 2.8 remains of `R2D.Gap_KMM20`. -/
theorem undecidable_28_AB2 (gSel : R4C.Gap_Lemma33_Selmer) (g28 : R7B.Gap_KMM_Thm28)
    (g314 : R3B.Gap_Prop314Z) (hA : AbcInequalityFields.Statement)
    (K : Type) [Field K] [NumberField K] : ¬ H10Decidable K :=
  undecidable_28 gSel R7A.gap_KMM817_proved R7B.gap_KMM_Thm211_proved g28 g314 hA K

end R7BFinal
end H10NumberFields

#print axioms H10NumberFields.R7BFinal.undecidable
#print axioms H10NumberFields.R7BFinal.undecidable_28
#print axioms H10NumberFields.R7BFinal.undecidable_AB
#print axioms H10NumberFields.R7BFinal.undecidable_AB2
#print axioms H10NumberFields.R7BFinal.undecidable_28_AB2
