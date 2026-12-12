import Mathproof.H10NumberFields.R7Full
import Mathproof.H10NumberFields.R8BLift
import Mathproof.H10NumberFields.R8SDGenusPoint

/-!
# main theorem with `R7B.Gap_KMM_RMST` discharged

`R2D.Gap_KMM20` (`ℕ`-dilations) is replaced along the whole chain by `R8SB.Gap_KMM20_OK`
(nonzero totally positive `𝓞_K`-dilations; consumer: `R8SB.gap_Prop313_of_subgaps'_OK`), which is
proved from the majorant input alone (`R8B.gap_KMM20_OK_of_majorant`): the relative
multidimensional Szemerédi theorem is now a theorem (`R8B.relative_szemeredi_shape`, on a finite
ring, from vendored atlas-lean + gdahia code), so `R7B.Gap_KMM_RMST` is gone and
`R7B.Gap_KMM_Sec7` becomes its finite-ring form `R8B.Gap_KMM_Sec7OK`.

The wrappers below are the bodies of `R3AFinal.undecidable`, `R3Full`, `R4Full`, `R5Full`,
`R6Full`, `R7BFinal.undecidable_AB2` and `R7Full.undecidable` with `gK` replaced.
-/

namespace H10NumberFields
namespace R8BFinal

open R3A

theorem undecidable_r3a (g33 : Gap_Lemma33) (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gFr : Gap_FrobSplit) (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311)
    (gK : R8SB.Gap_KMM20_OK) (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : R2D.Gap_Lemma310_proof) (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4)
    (gD : R2C.Gap_Prop42_Denef) (gF : R2C.Gap_Prop42_FormalGroupCore)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_of_gaps
    (R8SB.gap_Prop313_of_subgaps'_OK (R3AFinal.gap_Sec3Setup' g33 g36a g36b gFr gCh gDef)
      (R2D.lemma310_of_BB26 gBB gA3 gp gR) gR gSi gK)
    R2A.gap_multipleCoordsDioph_proved R2A.gap_heightBasis_proved
    R2B.gap_neronTateLower_proved
    (R2C.gap_prop42_of_core gD (R2C.gap_prop42_rumely_of_R2D gR) gF) hA K

theorem undecidable_r3 (g33 : Gap_Lemma33) (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gFr : Gap_FrobSplit) (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311)
    (gK : R8SB.Gap_KMM20_OK)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_r3a g33 g36a g36b gFr gCh gDef gK
    (R3B.gap_BB26Th_ThmA_of g314 R3C.gap_rumely_proved)
    (R3B.gap_LemmaA3_normPolynomial_of_core R3C.gap_rumely_proved gN)
    (R3B.gap_Lemma310_proof_of_CRT gC)
    R3C.gap_rumely_proved R3C.gap_siegel4_proved R3C.gap_prop42_denef_proved
    R3D.gap_prop42_formalGroupCore_proved hA K

theorem undecidable_r4 (gE : R4C.Gap_EisRankOne) (gSel : R4C.Gap_Lemma33_Selmer)
    (gF36 : R4D.Gap_Lemma36_two_Frob)
    (gCC : R4D.Gap_Lemma38_ChebClass) (gU : R4D.Gap_UnitAdjust) (g817 : R4D.Gap_KMM817)
    (gDD : R4A.Gap_Def311Dioph) (gK : R8SB.Gap_KMM20_OK)
    (g314 : R3B.Gap_Prop314Z) (gNS : R4B.Gap_NormPolySplit)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_r3 (R4C.gap_Lemma33_of_subgaps gE gSel) R4D.gap_lemma36_one_proved
    (R4D.gap_lemma36_two_of_frob gF36) R4A.gap_FrobSplit_proved
    (R4D.gap_lemma38Cheb_of gCC (R4D.gap_boxTransfer_of gU g817))
    (R4A.gap_Def311_of_dioph gDD) gK g314 (R4B.gap_NormPolyCore_of_split gNS)
    R4B.gap_Lemma310_CRT_proved hA K

theorem undecidable_r5 (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gFE : R5D.Gap_FrobInEis)
    (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817) (gK : R8SB.Gap_KMM20_OK)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_r4 R5A.gap_EisRankOne_proved gSel
    (R5D.gap_lemma36_two_frob_of gRed (R5D.gap_CMFrobFinite_of gFE))
    (R5C.gap_Lemma38_ChebClass_of_moves gKM) R5C.gap_unitAdjust_proved g817
    R5B.gap_Def311Dioph_proved gK g314 R5A.gap_NormPolySplit_proved hA K

/-- `R6Full.undecidable` with `R7A.gap_KMM817_proved` and the `𝓞_K`-dilation input. -/
theorem undecidable_r6 (gSel : R4C.Gap_Lemma33_Selmer) (gK : R8SB.Gap_KMM20_OK)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_r5 gSel R6A.gap_PointReduction_proved R6B.gap_FrobInEis_proved
    R6D.gap_KummerMoves_proved R7A.gap_KMM817_proved gK g314 hA K

/-- `R7BFinal.undecidable_AB2` with `Gap_KMM_RMST` discharged: the [KMMSY] inputs are GY (Thm 7.4)
and the finite-ring majorant glue (§7.2–7.4). -/
theorem undecidable_B (gSel : R4C.Gap_Lemma33_Selmer)
    (gGY : R7B.Gap_KMM_GY) (g7 : R8B.Gap_KMM_Sec7OK)
    (g314 : R3B.Gap_Prop314Z) (hA : AbcInequalityFields.Statement)
    (K : Type) [Field K] [NumberField K] : ¬ H10Decidable K :=
  undecidable_r6 gSel (R8B.gap_KMM20_OK_of_sources gGY g7) g314 hA K

/-- **Round-8 main theorem**: `R7Full.undecidable` with `R7B.Gap_KMM_RMST` removed and
`R7B.Gap_KMM_Sec7` replaced by its finite-ring form `R8B.Gap_KMM_Sec7OK` (10 inputs). -/
theorem undecidable (gU : R7C.Gap_A1_SelmerUpper)
    (gGY : R7B.Gap_KMM_GY) (g7 : R8B.Gap_KMM_Sec7OK)
    (gT5 : R7D.Gap_TYZ5a) (gSm : R7D.Gap_Smith5a) (gRN : R7D.Gap_RootNumber) (gGZ : R7D.Gap_GZ)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_B
    (R7C.gap_Lemma33_Selmer_of_descent (R7C.gap_A1_Descent_of_upper gU)) gGY g7
    (R7D.gap_Prop314Z_of_selmer (R7D.gap_TYZ_of_5a gT5 gSm) gRN gGZ gSB g311 gWA) hA K

/-- On top of `R8SD.undecidable_genusPt` (round-8 plan step 1): 8 inputs. -/
theorem undecidable_genusPt (gU : R7C.Gap_A1_SelmerUpper)
    (gGY : R7B.Gap_KMM_GY) (g7 : R8B.Gap_KMM_Sec7OK)
    (gP : R8SD.Gap_TYZGenusPt5a) (gSm : R7D.Gap_Smith5a)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_B
    (R7C.gap_Lemma33_Selmer_of_descent (R7C.gap_A1_Descent_of_upper gU)) gGY g7
    (R8SD.gap_Prop314Z_of_genusPt gP gSm gSB g311 gWA) hA K

/-- Coarse form: only the majorant input of the [KMMSY] cluster. -/
theorem undecidable_majorant (gU : R7C.Gap_A1_SelmerUpper) (gM : R8B.Gap_KMM_MajorantOK)
    (gP : R8SD.Gap_TYZGenusPt5a) (gSm : R7D.Gap_Smith5a)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_r6 (R7C.gap_Lemma33_Selmer_of_descent (R7C.gap_A1_Descent_of_upper gU))
    (R8B.gap_KMM20_OK_of_majorant gM) (R8SD.gap_Prop314Z_of_genusPt gP gSm gSB g311 gWA) hA K

end R8BFinal
end H10NumberFields

#print axioms H10NumberFields.R8BFinal.undecidable
#print axioms H10NumberFields.R8BFinal.undecidable_genusPt
#print axioms H10NumberFields.R8BFinal.undecidable_majorant
