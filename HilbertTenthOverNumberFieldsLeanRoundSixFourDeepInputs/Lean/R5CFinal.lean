import Mathproof.H10NumberFields.R4Full
import Mathproof.H10NumberFields.R5CUnitAdjust
import Mathproof.H10NumberFields.R5CClosure

/-!
# assembly

`R4Full.undecidable` with
* `R4D.Gap_UnitAdjust` removed (proved: `R5C.gap_unitAdjust_proved`);
* `R4D.Gap_Lemma38_ChebClass` replaced by the strictly smaller `R5C.Gap_KummerMoves` (in every common Galois closure, some
  `τ ∈ Gal(L/K)` fixing `H·M·H⁺_K` and moving a cube root of `a²σ(a)`), via
  `R5C.gap_Lemma38_ChebClass_of_moves` (common closure proved in `R5C.closure_exists`).
-/

namespace H10NumberFields
namespace R5CFinal

theorem undecidable (gE : R4C.Gap_EisRankOne) (gSel : R4C.Gap_Lemma33_Selmer)
    (gF36 : R4D.Gap_Lemma36_two_Frob) (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817)
    (gDD : R4A.Gap_Def311Dioph) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gNS : R4B.Gap_NormPolySplit)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R4Full.undecidable gE gSel gF36 (R5C.gap_Lemma38_ChebClass_of_moves gKM) R5C.gap_unitAdjust_proved
    g817 gDD gK g314 gNS hA K

end R5CFinal
end H10NumberFields

#print axioms H10NumberFields.R5CFinal.undecidable
