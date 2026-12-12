import Mathproof.H10NumberFields.R4Full
import Mathproof.H10NumberFields.R5DTwist

/-!
# `R4Full.undecidable` with `R4D.Gap_Lemma36_two_Frob` removed

`R4D.Gap_Lemma36_two_Frob` (formula (3.4), CM Frobenius of the reduction) is replaced by

* `R5D.Gap_PointReduction`: reduction of points mod a good place is an `[ω]`-equivariant
  homomorphism into `Ẽ(k)` whose kernel lies in `{v(1/x) < 1}` (Silverman AEC VII.2.1);
* `R5D.Gap_FrobInEis`: the `q`-Frobenius of `y² = x³ + a²` over `𝔽_q ∋ ζ₃` is `[π]` for some
  `π ∈ ℤ[ζ₃]` (Deuring / Silverman AEC II.10, III.4.2, V.3.1).

Proved here: finiteness of the residue field, transfer of the non-cube, the `σ`-side as the
reduction at `v ∘ σ`, the cubic twist over `𝔽̄_q` (`μ^q = λ^{(q−1)/3} μ`, cube criterion),
`c = (1 − ζ)(1 − π)`, `d = (1 − ζ²)(1 − ζπ)`, `c + d = 3`, and `c, d ≠ 0`.
-/

namespace H10NumberFields
namespace R5DFinal

open R3A

/-- `R4Full.undecidable` with the finite-field CM statement `Gap_CMFrobFinite` in place of
`Gap_Lemma36_two_Frob`. -/
theorem undecidable_cm (gE : R4C.Gap_EisRankOne) (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gCM : R5D.Gap_CMFrobFinite)
    (gCC : R4D.Gap_Lemma38_ChebClass) (gU : R4D.Gap_UnitAdjust) (g817 : R4D.Gap_KMM817)
    (gDD : R4A.Gap_Def311Dioph) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gNS : R4B.Gap_NormPolySplit)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R4Full.undecidable gE gSel (R5D.gap_lemma36_two_frob_of gRed gCM) gCC gU g817 gDD gK g314 gNS
    hA K

/-- **Main round-5 D theorem**: `Gap_Lemma36_two_Frob` replaced by point reduction and
"Frobenius lies in `ℤ[ζ₃]`". -/
theorem undecidable (gE : R4C.Gap_EisRankOne) (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gFE : R5D.Gap_FrobInEis)
    (gCC : R4D.Gap_Lemma38_ChebClass) (gU : R4D.Gap_UnitAdjust) (g817 : R4D.Gap_KMM817)
    (gDD : R4A.Gap_Def311Dioph) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gNS : R4B.Gap_NormPolySplit)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_cm gE gSel gRed (R5D.gap_CMFrobFinite_of gFE) gCC gU g817 gDD gK g314 gNS hA K

end R5DFinal
end H10NumberFields

#print axioms H10NumberFields.R5DFinal.undecidable_cm
#print axioms H10NumberFields.R5DFinal.undecidable
