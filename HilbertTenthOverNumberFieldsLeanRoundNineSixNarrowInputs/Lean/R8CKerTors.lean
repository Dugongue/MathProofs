import Mathproof.H10NumberFields.R8CSplit

/-!
# `Gap_KerTors` proved

`E_a[π]` is killed by `3`: in the endomorphism ring (a domain, TauCeti `Hom.Ring`) `ρ = [ω]`
has `ρ³ = 1`, `ρ ≠ 1`, so `1 + ρ + ρ² = 0` and `(1 − ρ²)(1 − ρ) = 3`. The same holds after any
base change (`Hom.mapRingHom` is an injective ring map), so the local coefficients are
`3`-torsion too; `H¹` inherits this (`TauCeti.ContCohomology.nsmul_H1_eq_zero`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8C

open TauCeti TauCeti.Isogeny TauCeti.ContCohomology NumberField IsDedekindDomain WeierstrassCurve
open scoped Classical

noncomputable section

/-- **`(1 − ρ)`-torsion is `3`-torsion when `ρ³ = 1`, `ρ ≠ 1`.** -/
theorem nsmul_three_kerCoeff {K : Type*} [Field K] {W : WeierstrassCurve K} [W.IsElliptic]
    (ρ f : Hom W.toAffine W.toAffine) (h3 : ρ ^ 3 = 1) (h1 : ρ ≠ 1) (hf : f = 1 - ρ)
    (P : f.KerCoeff) : 3 • P = 0 := by
  have hs : 1 + ρ + ρ ^ 2 = 0 := by
    have e : (ρ - 1) * (1 + ρ + ρ ^ 2) = ρ ^ 3 - 1 := by noncomm_ring
    rw [h3, sub_self] at e
    rcases mul_eq_zero.mp e with h | h
    · exact absurd (sub_eq_zero.mp h) h1
    · exact h
  have hid : (1 - ρ ^ 2) * f = (3 : ℕ) • (1 : Hom W.toAffine W.toAffine) := by
    have e : (1 - ρ ^ 2) * (1 - ρ) = (3 : ℕ) • (1 : Hom W.toAffine W.toAffine) +
        (ρ ^ 3 - 1) - (1 + ρ + ρ ^ 2) := by noncomm_ring
    rw [hf, e, h3, hs, sub_self, add_zero, sub_zero]
  have hP : f.pointCoeffMap (P : W.PointCoeff) = 0 := P.2
  have key : (3 : ℕ) • (P : W.PointCoeff) = 0 := by
    have e1 : ((3 : ℕ) • (1 : Hom W.toAffine W.toAffine)).pointCoeffMap (P : W.PointCoeff) =
        (3 : ℕ) • (P : W.PointCoeff) := by
      rw [Hom.pointCoeffMap_nsmul, Hom.one_def, Hom.pointCoeffMap_id]; rfl
    rw [← e1, ← hid, Hom.mul_def, Hom.pointCoeffMap_comp, DistribMulActionHom.comp_apply, hP,
      map_zero]
  exact Subtype.ext key

section Curve

variable {M : Type} [Field M] [NumberField M] [DecidableEq M] {ω : M} {a : M}

/-- `[ω]` as an element of the endomorphism ring. -/
abbrev rhoH (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) :
    Hom (R2A.Wa a).toAffine (R2A.Wa a).toAffine :=
  haveI := R2A.isElliptic_Wa ha
  Hom.ofIsogeny (rhoW hω a)

theorem omegaChange_cube (hω : ω ^ 2 + ω + 1 = 0) :
    R2A.omegaChange (omega_sq_root hω) * R2A.omegaChange (omega_sq_root hω) *
      R2A.omegaChange (omega_sq_root hω) = 1 := by
  have h3 := R2A.omega_cube hω
  rw [VariableChange.mul_def, VariableChange.mul_def, VariableChange.one_def]
  simp only [R2A.omegaChange, mul_zero, zero_mul, add_zero]
  congr 1
  apply Units.ext
  simp only [Units.val_mul, Units.val_one]
  show (ω ^ 2) ^ 2 * (ω ^ 2) ^ 2 * (ω ^ 2) ^ 2 = 1
  linear_combination (ω ^ 9 + ω ^ 6 + ω ^ 3 + 1) * h3

theorem rhoH_cube (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) : rhoH hω ha ^ 3 = 1 := by
  haveI := R2A.isElliptic_Wa ha
  rw [pow_three, Hom.mul_def, Hom.mul_def, rhoH, Hom.ofIsogeny_comp_ofIsogeny,
    Hom.ofIsogeny_comp_ofIsogeny, rhoW, variableChangeIsogeny_comp, variableChangeIsogeny_comp,
    Hom.one_def, Hom.id_def]
  congr 1
  rw [← variableChangeIsogeny_one (W₁ := (R2A.Wa a).toAffine) (one_smul _ _),
    variableChangeIsogeny_inj, ← mul_assoc]
  exact omegaChange_cube hω

variable [CharZero M]

theorem rhoH_ne_one (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) : rhoH hω ha ≠ 1 := by
  haveI := R2A.isElliptic_Wa ha
  intro h
  apply piW_ne_zero hω ha
  rw [piW, ← Hom.one_def]
  exact sub_eq_zero.mpr h.symm

theorem piW_eq (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) :
    haveI := R2A.isElliptic_Wa ha; piW hω ha = 1 - rhoH hω ha :=
  rfl

/-- **Global coefficients are `3`-torsion.** -/
theorem nsmul_three_GH (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) (c : GH hω ha) : 3 • c = 0 := by
  haveI := R2A.isElliptic_Wa ha
  refine nsmul_H1_eq_zero (fun P => ?_) c
  exact nsmul_three_kerCoeff (rhoH hω ha) _ (rhoH_cube hω ha) (rhoH_ne_one hω ha)
    (by rw [ofIsogeny_psiW, piW_eq]) P

/-- **Local coefficients are `3`-torsion**, at any extension `L/M`. -/
theorem nsmul_three_local (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) (L : Type) [Field L]
    [Algebra M L] [((R2A.Wa a)⁄L).IsElliptic]
    (P : (haveI := R2A.isElliptic_Wa ha;
      Hom.ofIsogeny ((psiW hω ha).baseChange L)).KerCoeff) : 3 • P = 0 := by
  haveI := R2A.isElliptic_Wa ha
  refine nsmul_three_kerCoeff ((rhoH hω ha).map (algebraMap M L)) _ ?_ ?_ ?_ P
  · rw [← Hom.map_pow, rhoH_cube, Hom.map_one]
  · intro h
    apply rhoH_ne_one hω ha
    rw [← Hom.map_one (W₁ := (R2A.Wa a).toAffine) (algebraMap M L)] at h
    exact (Hom.map_inj _).mp h
  · have e : (Hom.ofIsogeny (psiW hω ha)).map (algebraMap M L) =
        1 - (rhoH hω ha).map (algebraMap M L) := by
      rw [ofIsogeny_psiW, piW_eq, Hom.map_sub, Hom.map_one]
    rw [Hom.ofIsogeny_map] at e
    exact e

/-- **`Gap_KerTors` proved.** -/
theorem gap_KerTors_proved : Gap_KerTors := by
  intro D π₁ π₂ h ha
  haveI := R2A.isElliptic_Wa ha
  refine ⟨nsmul_three_GH D.hω ha, fun i c => ?_⟩
  exact nsmul_H1_eq_zero (fun P => nsmul_three_local D.hω ha _ P) c

end Curve

end

end R8C
end H10NumberFields

#print axioms H10NumberFields.R8C.nsmul_three_kerCoeff
#print axioms H10NumberFields.R8C.gap_KerTors_proved
