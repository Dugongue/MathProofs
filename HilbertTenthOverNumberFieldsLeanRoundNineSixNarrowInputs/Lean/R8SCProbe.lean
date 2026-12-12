import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.WeilPairing.Reciprocity
import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.WeilPairing.Orthogonality
import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Selmer.Isogeny.Finite
import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Selmer.Isogeny.Local
import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Unramified
import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.VariableChange
import TauCeti.NumberTheory.ClassFieldTheory.Global.Hilbert.Reciprocity
import TauCeti.NumberTheory.ClassFieldTheory.Local.TameSymbol
import TauCeti.NumberTheory.ClassFieldTheory.Local.CyclicClass
import TauCeti.NumberTheory.ClassFieldTheory.ClassFields.RayClassField
import Mathproof.H10NumberFields.R2AOmegaAut

/-!
# Spike: TauCeti's isogeny-Selmer / duality / reciprocity stack, against our curve

Brainstorm spike (2026-12-11). Checks that
* the TauCeti results that would replace cubic reciprocity and Lemma A.1 self-duality in
  arXiv 2612.08971 §A.1 have standard axioms;
* the automorphism `[ω]` of `E_a : y² = x³ + a²` (our `R2A.omegaChange`) is a TauCeti isogeny, so
  `π = 1 − [ω]` lives in TauCeti's `Hom (Wa a) (Wa a)`;
* `#E₂(K)/φE₁(K) ≤ #Sel_φ` for any isogeny over a number field (TauCeti descent sequence).
Not part of the proof; no existing file is edited.
-/

#print axioms WeierstrassCurve.finsum_toRatAddCircle_localTateWeilPairing_add_sum_infiniteInvMap_eq_zero
#print axioms TauCeti.Isogeny.localTateKerWeilPairing_eq_zero_of_mem_range_kummerMap
#print axioms TauCeti.Isogeny.localTateKerWeilPairing_bijective
#print axioms TauCeti.Isogeny.kummerSelmerMap_injective
#print axioms TauCeti.Isogeny.finite_selmerGroup_place
#print axioms TauCeti.ClassFieldTheory.sumLocalInv_brLocalization_eq_zero
#print axioms TauCeti.ClassFieldTheory.hilbertProductFormula
#print axioms TauCeti.ClassFieldTheory.localSymbol_kummerClass_eq_zero_of_mem_unitFiltration
#print axioms TauCeti.ClassFieldTheory.localSymbol_eq_zero_iff_mem_normGroup
#print axioms TauCeti.ClassFieldTheory.rayClassArtinEquiv
#print axioms WeierstrassCurve.range_kummerMap_le_unramifiedTorsionCohomology
#print axioms TauCeti.Isogeny.variableChangeIsogeny

namespace H10NumberFields.R8SC

open TauCeti TauCeti.Isogeny

/-- `#E₂(K)/φ(E₁(K)) ≤ #Sel_φ(E₁/K)` for an isogeny over a number field, local conditions at all
places. Pure reuse of TauCeti (`kummerSelmerMap_injective`, `finite_selmerGroup_place`). -/
theorem card_quot_le_selmer {K : Type} [Field K] [NumberField K] [DecidableEq K]
    {W₁ W₂ : WeierstrassCurve K} [W₁.IsElliptic] [W₂.IsElliptic]
    (φ : Isogeny W₁.toAffine W₂.toAffine)
    [Algebra.IsSeparable φ.fieldPullback.fieldRange W₁.toAffine.FunctionField]
    (τ : ∀ v : GlobalNumberFields.Place K,
      SeparableClosure K →ₐ[K] SeparableClosure v.Completion) :
    Nat.card (W₂.toAffine.Point ⧸ (Hom.ofIsogeny φ).pointMapHom.range) ≤
      Nat.card (φ.selmerGroup τ) := by
  have := φ.finite_selmerGroup_place τ
  exact Nat.card_le_card_of_injective _ (φ.kummerSelmerMap_injective τ)

variable {M : Type} [Field M] [DecidableEq M]

/-- `[ω] : (x, y) ↦ (ωx, y)` on `E_a`, as a TauCeti isogeny (degree one, a change of variables). -/
noncomputable def rhoT {ω : M} (hω : ω ^ 2 + ω + 1 = 0) (a : M) :
    Isogeny (R2A.Wa a).toAffine (R2A.Wa a).toAffine :=
  variableChangeIsogeny (R2A.omegaChange hω) (R2A.omegaChange_smul hω a)

/-- `π = 1 − [ω]` in TauCeti's endomorphism ring `Hom E_a E_a` (needs `E_a` elliptic). -/
noncomputable def piT [CharZero M] {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    Hom (R2A.Wa a).toAffine (R2A.Wa a).toAffine :=
  haveI := R2A.isElliptic_Wa ha
  Hom.id _ - Hom.ofIsogeny (rhoT hω a)

end H10NumberFields.R8SC
