import Mathproof.H10NumberFields.R3Full
import Mathproof.H10NumberFields.R4CLemma33

/-!
# R3Full's theorem with `Gap_Lemma33` replaced by its two sub-gaps

`R3A.Gap_Lemma33` = `R4C.gap_Lemma33_of_subgaps gE gS`, where
* `R4C.Gap_EisRankOne` — the `ℤ[ζ₃]`-module algebra of arXiv 2612.08971 l.1823–1827;
* `R4C.Gap_Lemma33_Selmer` — §A.1: `dim_{F₃} E_a(M)/πE_a(M) = 2` with the valuation conditions.
The torsion count `#E_a[π](M) = 3`, Mordell–Weil and the `Λ = e·E(M)` bookkeeping are proved.
-/

namespace H10NumberFields
namespace R4CFinal

open R3A

theorem undecidable (gE : R4C.Gap_EisRankOne) (gS : R4C.Gap_Lemma33_Selmer)
    (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gFr : Gap_FrobSplit) (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311)
    (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R3Full.undecidable (R4C.gap_Lemma33_of_subgaps gE gS) g36a g36b gFr gCh gDef gK g314 gN gC
    hA K

end R4CFinal
end H10NumberFields

#print axioms H10NumberFields.R4CFinal.undecidable
