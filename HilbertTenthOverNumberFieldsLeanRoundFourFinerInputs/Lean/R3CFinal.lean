import Mathproof.H10NumberFields.R2Final
import Mathproof.H10NumberFields.R3CSiegel
import Mathproof.H10NumberFields.R3CRumely
import Mathproof.H10NumberFields.R3CDenef

/-!
# assembly with Rumely, Siegel and Denef discharged

`R2Final.undecidable` with the three gaps of assignment C removed:
* `R2D.Gap_Siegel4`     — `R3C.gap_siegel4_proved` (Manin72Full `siegelFourSquares_proved`);
* `R2D.Gap_Rumely`      — `R3C.gap_rumely_proved` (quaternion/Pfister criterion, PaperLib
  Hasse–Minkowski + TauCeti local squares, CRT);
* `R2C.Gap_Prop42_Denef` — `R3C.gap_prop42_denef_proved` (Denef–Lipshitz for `ℤ[ζ₃]`, copied from
  PaperLib, transported into the index calculus).
-/

namespace H10NumberFields
namespace R3CFinal

theorem undecidable (gS : R2D.Gap_Sec3Setup) (gK : R2D.Gap_KMM20)
    (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : R2D.Gap_Lemma310_proof) (gF : R2C.Gap_Prop42_FormalGroupCore)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R2Final.undecidable gS gK gBB gA3 gp R3C.gap_rumely_proved R3C.gap_siegel4_proved
    R3C.gap_prop42_denef_proved gF hA K

end R3CFinal
end H10NumberFields

#print axioms H10NumberFields.R3CFinal.undecidable
