import Mathproof.H10NumberFields.R5AFinal
import Mathproof.H10NumberFields.R5BFinal
import Mathproof.H10NumberFields.R5CFinal
import Mathproof.H10NumberFields.R5DFinal

/-!
# Hilbert's tenth problem over every number field: round-5 assembly

Newly proved: the ℤ[ζ₃]-module structure of Lemma 3.3, the norm-polynomial set-up of Lemma A.3,
the Diophantine coding of Definition 3.11, the totally positive unit adjustment, the Galois /
narrow-class-field placement in Lemma 3.8 except one Kummer step, and the reduction of
Lemma 3.6(2) to two textbook facts.

Remaining hypotheses (named `def … : Prop`, sources in the defining files):
* `R5D.Gap_PointReduction` (Silverman AEC VII.2.1) and `R5D.Gap_FrobInEis` (Deuring;
  AEC II.10, III.4.2, V.3.1);
* `R5C.Gap_KummerMoves` (arXiv 2612.08971 l.1349–1352; inertia argument);
* `R4C.Gap_Lemma33_Selmer` (§A.1; Prop. 3.1 of Alpöge–Bhargava–Ho–Shnidman 2026);
* `R4D.Gap_KMM817`, `R2D.Gap_KMM20` (Kai–Matsuda–Matsumoto et al., arXiv 2012.15669);
* `R3B.Gap_Prop314Z` (arXiv 2611.16130 v1, Prop 3.14; Tian–Yuan–Zhang, Gross–Zagier).
-/

namespace H10NumberFields
namespace R5Full

open R3A

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gFE : R5D.Gap_FrobInEis)
    (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R4Full.undecidable R5A.gap_EisRankOne_proved gSel
    (R5D.gap_lemma36_two_frob_of gRed (R5D.gap_CMFrobFinite_of gFE))
    (R5C.gap_Lemma38_ChebClass_of_moves gKM) R5C.gap_unitAdjust_proved g817
    R5B.gap_Def311Dioph_proved gK g314 R5A.gap_NormPolySplit_proved hA K

end R5Full
end H10NumberFields

#print axioms H10NumberFields.R5Full.undecidable
