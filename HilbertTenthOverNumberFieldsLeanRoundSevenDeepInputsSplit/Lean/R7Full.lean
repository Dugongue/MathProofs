import Mathproof.H10NumberFields.R7AFinal
import Mathproof.H10NumberFields.R7BFinal
import Mathproof.H10NumberFields.R7CFinal
import Mathproof.H10NumberFields.R7DFinal2

/-!
# Hilbert's tenth problem over every number field: round-7 assembly

Newly proved: Prop 8.17, Theorem 2.11 and Proposition 7.8 of Kai–Matsuda–Matsumoto et al.;
the prime-triple input of Lemma 3.3 (unconditionally, via the number-field circle method of the
Manin72Full tree); the Kummer map and the lower bound #E_a(M)/πE_a(M) ≥ 9; Mordell–Weil and the
2-descent count for the congruent-number twists (ported from Deicyde/diophantine-z-q, Apache-2.0);
the elementary glue of Prop 3.14 of arXiv 2611.16130 v1.

Remaining hypotheses (named `def … : Prop`, sources in the defining files):
* `R7C.Gap_A1_SelmerUpper` (arXiv 2612.08971 §A.1, Lemmas A.1–A.2: #E_a/πE_a ≤ 9);
* `R7B.Gap_KMM_RMST`, `R7B.Gap_KMM_GY`, `R7B.Gap_KMM_Sec7` (arXiv 2012.15669 Thm 5.4, Thm 6.2/7.4,
  §7.2–7.4);
* `R7D.Gap_TYZ5a` (Tian–Yuan–Zhang 2017, Thm 1.4 first sum), `R7D.Gap_Smith5a` (Smith's
  determinant identity), `R7D.Gap_RootNumber` (Birch–Stephens), `R7D.Gap_GZ` (Gross–Zagier),
  `R7D.Gap_SelmerBound`, `R7D.Gap_Prop311`, `R7D.Gap_WeakApprox` (arXiv 2611.16130 v1).
-/

namespace H10NumberFields
namespace R7Full

open R3A

theorem undecidable (gU : R7C.Gap_A1_SelmerUpper)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gT5 : R7D.Gap_TYZ5a) (gSm : R7D.Gap_Smith5a) (gRN : R7D.Gap_RootNumber) (gGZ : R7D.Gap_GZ)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R7BFinal.undecidable_AB2
    (R7C.gap_Lemma33_Selmer_of_descent (R7C.gap_A1_Descent_of_upper gU)) gR gGY g7
    (R7D.gap_Prop314Z_of_selmer (R7D.gap_TYZ_of_5a gT5 gSm) gRN gGZ gSB g311 gWA) hA K

end R7Full
end H10NumberFields

#print axioms H10NumberFields.R7Full.undecidable
