import Mathproof.H10NumberFields.R7Full
import Mathproof.H10NumberFields.R8CSplit

/-!
# R7Full with `R7C.Gap_A1_SelmerUpper` replaced by the TauCeti split

**Builds only after the one-line import fix in `R4CLemma33`** (line 2:
`import Mathproof.Manin72Full.GlueStollMordellWeil` →
`import TauCeti.AlgebraicGeometry.EllipticCurve.MordellWeil.FinitelyGenerated`; both provide
`WeierstrassCurve.Affine.fg_point_of_numberField` with the same name). Without it,
`Manin72Full.GlueStollBasic` (Stoll port) and TauCeti's Galois-cohomology closure both declare
`MonoidHom.ofMapMulMulEqOne`, `Subgroup.finite_comap_of_injective`, `Units.modPow`, … and Lean
refuses the joint import.

* `gap_A1_SelmerUpper_of_T : R8C.Gap_A1_SelmerT → R7C.Gap_A1_SelmerUpper` (the bridge
  `R8C.card_quot_le_selmer_psiW`; `R8C.piS = R4C.piHom ∘ R2A.sigma`, `R8C.TripleOK/tripleA/ExtraA`
  = the R7C originals, all by `rfl`);
* `undecidable`: R7Full with `gU` replaced by the six split inputs.
-/

namespace H10NumberFields
namespace R8CFinal

/-- **The TauCeti Selmer bound gives `R7C.Gap_A1_SelmerUpper`** (Kummer injection
`E_a(M)/πE_a(M) ↪ Sel_π`). -/
theorem gap_A1_SelmerUpper_of_T (g : R8C.Gap_A1_SelmerT) : R7C.Gap_A1_SelmerUpper := by
  intro K _ _ H _ _ _ _ _
  obtain ⟨D⟩ := g K H
  exact ⟨⟨D.M, D.m, D.basis, D.ω, D.hω, R8C.UpperDataT.σ D, D.hσω, D.r, D.C, D.u₁, D.u₂, D.k,
    D.hr, D.hC, D.hCr, D.hrC, D.hu₁, D.hu₂, D.T, fun π₁ π₂ hok ha =>
      ⟨(D.upper π₁ π₂ hok ha).1,
        (R8C.card_quot_le_selmer_psiW D.hω ha).trans (D.upper π₁ π₂ hok ha).2⟩⟩⟩

theorem undecidable (gB : R8C.Gap_SelBase) (gL : R8C.Gap_LocalCmp) (gG : R8C.Gap_GoodLocal)
    (gRc : R8C.Gap_Recip) (gF : R8C.Gap_ResidueFinal) (gT : R8C.Gap_KerTors)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gT5 : R7D.Gap_TYZ5a) (gSm : R7D.Gap_Smith5a) (gRN : R7D.Gap_RootNumber) (gGZ : R7D.Gap_GZ)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R7Full.undecidable
    (gap_A1_SelmerUpper_of_T (R8C.gap_A1_SelmerT_of_split gB gL gG gRc gF gT))
    gR gGY g7 gT5 gSm gRN gGZ gSB g311 gWA hA K

end R8CFinal
end H10NumberFields

#print axioms H10NumberFields.R8CFinal.gap_A1_SelmerUpper_of_T
#print axioms H10NumberFields.R8CFinal.undecidable
