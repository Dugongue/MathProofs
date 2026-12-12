import Mathproof.H10NumberFields.R6Full
import Mathproof.H10NumberFields.R7DProp314

/-!
# the main theorem with `R3B.Gap_Prop314Z` decomposed

`R6Full.undecidable` with `g314` replaced by the literature inputs of arXiv 2611.16130v1
Proposition 3.14 (see `R7DProp314`): Tian–Yuan–Zhang (`Gap_TYZ`), Birch–Stephens root number
(`Gap_RootNumber`), Gross–Zagier (`Gap_GZ`), and the elementary in-paper / textbook steps
`Gap_MordellWeil`, `Gap_Descent`, `Gap_Prop311`, `Gap_WeakApprox`.
-/

namespace H10NumberFields
namespace R7DFinal

open R7D

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20)
    (gT : Gap_TYZ) (gR : Gap_RootNumber) (gGZ : Gap_GZ) (gMW : Gap_MordellWeil)
    (gD : Gap_Descent) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6Full.undecidable gSel g817 gK (gap_Prop314Z_of_subgaps gT gR gGZ gMW gD g311 gWA) hA K

/-- Variant with v1 Theorem 3.7 as printed (analytic rank one) and Kolyvagin's rank-one theorem. -/
theorem undecidable_thm37 (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20)
    (gT : Gap_Thm37) (gKol : KolyvaginRankOne) (gMW : Gap_MordellWeil)
    (gD : Gap_Descent) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R6Full.undecidable gSel g817 gK
    (gap_Prop314Z_of_thm37 gT (gap_GZ_of_kolyvagin gKol) gMW gD g311 gWA) hA K

end R7DFinal
end H10NumberFields

#print axioms H10NumberFields.R7DFinal.undecidable
#print axioms H10NumberFields.R7DFinal.undecidable_thm37
