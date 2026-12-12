import Mathproof.H10NumberFields.R6Full
import Mathproof.H10NumberFields.R7AKMM817

/-!
# assembly

`R4D.Gap_KMM817` ([KMM+20, Prop 8.17]) is proved in `R7AKMM817` (unit multiplicity, Chebyshev
upper bound from TauCeti's prime ideal theorem, dyadic Abel summation). The main theorem of
`R6Full` loses the hypothesis `g817`.
-/

namespace H10NumberFields
namespace R7AFinal

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (hA : AbcInequalityFields.Statement)
    (K : Type) [Field K] [NumberField K] : ¬ H10Decidable K :=
  R6Full.undecidable gSel R7A.gap_KMM817_proved gK g314 hA K

end R7AFinal
end H10NumberFields

#print axioms H10NumberFields.R7AFinal.undecidable
