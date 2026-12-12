import Mathproof.H10NumberFields.R6Full
import Mathproof.H10NumberFields.R7CLower

/-!
# main theorem with `R4C.Gap_Lemma33_Selmer` replaced by the Selmer upper bound

`R4C.Gap_Lemma33_Selmer = R7C.gap_Lemma33_Selmer_of_upper gU`, where of the proof of Lemma 3.3
(arXiv 2612.08971 §A.1) the following are now **proved**:
* the prime-triple theorem [ABHS26, Prop. 3.1] in the form used (`R7C.prime_triple`, from the
  unconditional Manin72Full circle method / Kai Cor. 9.2);
* the Kummer map of `π = 1 − [ω]` on `y² = x³ + a²` (`R7C.kumHom`, additive, kills `πE`);
* the explicit point `Q`, the independence of the Kummer classes `(1,1,1)`, `(1,0,2)` and the lower
  bound `#E_a(M)/πE_a(M) ≥ 9` (`R7C.card_ge_nine`), with finiteness from Mordell–Weil.

What is left is `R7C.Gap_A1_SelmerUpper`: the Selmer upper bound `dim Sel_π(E_a/M) ≤ 2` for the
final twists (Lemmas A.1, A.2, the ray-class Selmer reduction) and the valuation conditions at `w`.
-/

namespace H10NumberFields
namespace R7CFinal

theorem undecidable (gU : R7C.Gap_A1_SelmerUpper) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6Full.undecidable (R7C.gap_Lemma33_Selmer_of_upper gU) g817 gK g314 hA K

/-- The same, from the intermediate gap `Gap_A1_Descent` (descent with the exact count `= 9`). -/
theorem undecidable_descent (gD : R7C.Gap_A1_Descent) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6Full.undecidable (R7C.gap_Lemma33_Selmer_of_descent gD) g817 gK g314 hA K

end R7CFinal
end H10NumberFields

#print axioms H10NumberFields.R7CFinal.undecidable
#print axioms H10NumberFields.R7CFinal.undecidable_descent
