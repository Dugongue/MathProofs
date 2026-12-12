import Mathproof.H10NumberFields.R2Final
import Mathproof.H10NumberFields.R3DFormalGroup

/-!
# main theorem with `R2C.Gap_Prop42_FormalGroupCore` removed

`R2C.Gap_Prop42_FormalGroupCore` is proved (`R3D.gap_prop42_formalGroupCore_proved`, via the
Manin72Full `ManinKP.Approx` formal-group filtration). `R2D.Gap_KMM20` stays: it is
[KMM+20, Thm. 1.4] (arXiv 2012.15669v2), a relative multidimensional Szemerédi theorem in the
prime elements; the Manin72Full `PrimeAP3NumberField` stack (3-term progressions in all prime
elements, itself conditional on `KaiCor92U2`) does not imply it.
-/

namespace H10NumberFields
namespace R3DFinal

theorem undecidable (gS : R2D.Gap_Sec3Setup) (gK : R2D.Gap_KMM20)
    (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : R2D.Gap_Lemma310_proof) (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4)
    (gD : R2C.Gap_Prop42_Denef)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R2Final.undecidable gS gK gBB gA3 gp gR gSi gD R3D.gap_prop42_formalGroupCore_proved hA K

end R3DFinal
end H10NumberFields

#print axioms H10NumberFields.R3DFinal.undecidable
