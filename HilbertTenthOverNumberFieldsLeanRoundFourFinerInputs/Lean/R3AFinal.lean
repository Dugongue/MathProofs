import Mathproof.H10NumberFields.R2Final
import Mathproof.H10NumberFields.R3ACoding

/-!
# main theorem with `R2D.Gap_Sec3Setup` replaced by its sub-gaps

`R2D.Gap_Sec3Setup` is replaced by the K1-corrected `R3A.Gap_Sec3Setup'` (bounded contacts in
`C_lower`, `R3AShape`), which is reduced in `R3ASec3Split` to

* `Gap_Lemma33` (Lemma 3.3, §A.1, [ABHS26, Prop. 3.1]),
* `Gap_Lemma36_one`, `Gap_Lemma36_two` (Lemma 3.6, formal groups / Frobenius),
* `Gap_FrobSplit` (Dedekind–Kummer + Galois),
* `Gap_Lemma38Cheb` (Chebotarev half of Lemma 3.8, [KMM+20, Prop. 8.17]),
* `Gap_Def311` (Definition 3.11 bookkeeping, given Lemma 3.10, Lemma 3.6, `Gap_FrobSplit`).

`Gap_Sec31Coding` is proved (`R3ACoding`), and the Rumely/Siegel part of Definition 3.11 is
proved (`R3AShape.strongAdm_dioph`). All other hypotheses are those of `R2Final.undecidable`.
-/

namespace H10NumberFields
namespace R3AFinal

open R3A

/-- `Gap_Sec3Setup'` from the six remaining sub-gaps. -/
theorem gap_Sec3Setup' (g33 : Gap_Lemma33) (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gFr : Gap_FrobSplit) (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311) : Gap_Sec3Setup' :=
  gap_Sec3Setup'_of_subgaps g33 gap_sec31Coding_proved g36a g36b gFr gCh gDef

theorem undecidable (g33 : Gap_Lemma33) (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gFr : Gap_FrobSplit) (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311)
    (gK : R2D.Gap_KMM20) (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : R2D.Gap_Lemma310_proof) (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4)
    (gD : R2C.Gap_Prop42_Denef) (gF : R2C.Gap_Prop42_FormalGroupCore)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_of_gaps
    (gap_Prop313_of_sources' (gap_Sec3Setup' g33 g36a g36b gFr gCh gDef) gK gBB gA3 gp gR gSi)
    R2A.gap_multipleCoordsDioph_proved R2A.gap_heightBasis_proved
    R2B.gap_neronTateLower_proved
    (R2C.gap_prop42_of_core gD (R2C.gap_prop42_rumely_of_R2D gR) gF) hA K

end R3AFinal
end H10NumberFields

#print axioms H10NumberFields.R3AFinal.gap_Sec3Setup'
#print axioms H10NumberFields.R3AFinal.undecidable
