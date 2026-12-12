import Mathproof.H10NumberFields.R8AFinal2

/-!
# Hilbert's tenth problem over every number field: round-8 assembly

From Alpöge's announced abc statement plus three named inputs:
* `R7C.Gap_A1_SelmerUpper`: #E_a(M)/πE_a(M) ≤ 9 (arXiv 2612.08971 §A.1, Lemmas A.1–A.2);
* `R8B.Gap_KMM_MajorantPR`: the Kai–Matsuda–Matsumoto et al. majorant satisfies the linear forms
  condition on 𝓞_K/N (arXiv 2012.15669 Thm 6.2 through the Green–Tao §9 / Conlon–Fox–Zhao §9
  finite-ring transfer);
* `R8SD.Gap_TYZGenusPt5a`: T_5a(l) = 1 gives a point of infinite order on y² = x³ − l²x
  (Tian–Yuan–Zhang, Asian J. Math. 2017, Thm 3.5(2)).

Gross–Zagier, Birch–Stephens, Smith's identity, the v1 Selmer bound, Prop 3.11, weak
approximation and relative multidimensional Szemerédi are no longer hypotheses.
-/

namespace H10NumberFields
namespace R8Full

theorem undecidable (gU : R7C.Gap_A1_SelmerUpper) (gPR : R8B.Gap_KMM_MajorantPR)
    (gP : R8SD.Gap_TYZGenusPt5a)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R8AFinal.undecidable_PR_ABD gU gPR gP hA K

end R8Full
end H10NumberFields

#print axioms H10NumberFields.R8Full.undecidable
