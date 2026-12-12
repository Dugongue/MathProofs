import Mathproof.H10NumberFields.R4AFinal
import Mathproof.H10NumberFields.R4BFinal
import Mathproof.H10NumberFields.R4CFinal
import Mathproof.H10NumberFields.R4DFinal

/-!
# Hilbert's tenth problem over every number field: round-4 assembly

Newly proved: Dedekind–Kummer splitting, the class-group/CRT step of Lemma 3.10, Lemma 3.6(1),
the logical clauses of Definition 3.11, the analytic Chebotarev step (TauCeti natural density).

Remaining hypotheses (named `def … : Prop`, sources in the defining files):
* Lemma 3.3: `R4C.Gap_EisRankOne` (algebra over ℤ[ζ₃]) and `R4C.Gap_Lemma33_Selmer`
  (§A.1 Selmer count, uses Prop. 3.1 of Alpöge–Bhargava–Ho–Shnidman 2026);
* Lemma 3.6(2): `R4D.Gap_Lemma36_two_Frob` (Frobenius of the reduction lies in ℤ[ζ₃], CM theory);
* Lemma 3.8: `R4D.Gap_Lemma38_ChebClass`, `R4D.Gap_UnitAdjust`, `R4D.Gap_KMM817`;
* Definition 3.11: `R4A.Gap_Def311Dioph` (Weil-restriction coding);
* `R2D.Gap_KMM20` (Kai–Matsuda–Matsumoto et al. 2020, Thm 1.4);
* `R3B.Gap_Prop314Z` (arXiv 2611.16130 v1, Prop 3.14 over ℚ);
* `R4B.Gap_NormPolySplit` (Lemma A.3 set-up, Galois closure plumbing).
-/

namespace H10NumberFields
namespace R4Full

open R3A

theorem undecidable (gE : R4C.Gap_EisRankOne) (gSel : R4C.Gap_Lemma33_Selmer)
    (gF36 : R4D.Gap_Lemma36_two_Frob)
    (gCC : R4D.Gap_Lemma38_ChebClass) (gU : R4D.Gap_UnitAdjust) (g817 : R4D.Gap_KMM817)
    (gDD : R4A.Gap_Def311Dioph) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gNS : R4B.Gap_NormPolySplit)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R3Full.undecidable (R4C.gap_Lemma33_of_subgaps gE gSel) R4D.gap_lemma36_one_proved
    (R4D.gap_lemma36_two_of_frob gF36) R4A.gap_FrobSplit_proved
    (R4D.gap_lemma38Cheb_of gCC (R4D.gap_boxTransfer_of gU g817))
    (R4A.gap_Def311_of_dioph gDD) gK g314 (R4B.gap_NormPolyCore_of_split gNS)
    R4B.gap_Lemma310_CRT_proved hA K

end R4Full
end H10NumberFields

#print axioms H10NumberFields.R4Full.undecidable
