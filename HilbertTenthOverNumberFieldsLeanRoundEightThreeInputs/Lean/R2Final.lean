import Mathproof.H10NumberFields.R2CFinal
import Mathproof.H10NumberFields.R2DFinal
import Mathproof.H10NumberFields.R2BNeronTate

/-!
# Hilbert's tenth problem over every number field: round-2 assembly

Combines the round-2 discharges:
* `Gap_MultipleCoordsDioph`, `Gap_HeightBasis`, `Gap_NeronTateLower`: proved outright.
* `Gap_Prop42`: reduced to Denef (1975), Rumely (1980) and formal-group bounds for `E_a`.
* `Gap_Prop313`: reduced to the §3 setup, Kai–Matsuda–Matsumoto et al. (2020), Lemma 3.10's
  sources (the every-number-field predicate and Lemma A.3), Rumely (1980) and Siegel (1921).

Rumely's input is shared between §3 and §4.
-/

namespace H10NumberFields
namespace R2Final

theorem undecidable (gS : R2D.Gap_Sec3Setup) (gK : R2D.Gap_KMM20)
    (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : R2D.Gap_Lemma310_proof) (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4)
    (gD : R2C.Gap_Prop42_Denef) (gF : R2C.Gap_Prop42_FormalGroupCore)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_of_gaps (R2D.gap_Prop313_of_sources gS gK gBB gA3 gp gR gSi)
    R2A.gap_multipleCoordsDioph_proved R2A.gap_heightBasis_proved
    R2B.gap_neronTateLower_proved
    (R2C.gap_prop42_of_core gD (R2C.gap_prop42_rumely_of_R2D gR) gF) hA K

end R2Final
end H10NumberFields

#print axioms H10NumberFields.R2Final.undecidable
