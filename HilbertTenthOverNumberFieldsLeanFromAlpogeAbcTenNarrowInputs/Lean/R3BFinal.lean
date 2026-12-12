import Mathproof.H10NumberFields.R3BPheidas
import Mathproof.H10NumberFields.R3BLemma310
import Mathproof.H10NumberFields.R3BLemmaA3

/-!
# the main theorem with the predicate chain replaced

On top of `R2Final.undecidable`, the three hypotheses of the predicate chain are replaced:
* `L4.Gap_BB26Th_ThmA` (unpublished [BB26-Th, Thm. A]) by `R3B.Gap_Prop314Z`
  (arXiv 2611.16130v1, Proposition 3.14, integer case; published) + Rumely;
* `L4.Gap_LemmaA3_normPolynomial` by `R3B.Gap_NormPolyCore` (the valuation core of Lemma A.3)
  + Rumely;
* `R2D.Gap_Lemma310_proof` by `R3B.Gap_Lemma310_CRT` (class group + CRT half of §A.2).
-/

namespace H10NumberFields
namespace R3BFinal

theorem undecidable (gS : R2D.Gap_Sec3Setup) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4)
    (gD : R2C.Gap_Prop42_Denef) (gF : R2C.Gap_Prop42_FormalGroupCore)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R2Final.undecidable gS gK (R3B.gap_BB26Th_ThmA_of g314 gR)
    (R3B.gap_LemmaA3_normPolynomial_of_core gR gN) (R3B.gap_Lemma310_proof_of_CRT gC)
    gR gSi gD gF hA K

end R3BFinal
end H10NumberFields

#print axioms H10NumberFields.R3BFinal.undecidable
