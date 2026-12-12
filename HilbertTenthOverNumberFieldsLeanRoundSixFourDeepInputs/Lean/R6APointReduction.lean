import Mathproof.H10NumberFields.R5DTwist
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.Point.GoodReduction

/-!
# `R5D.Gap_PointReduction` proved

`R5D.Gap_PointReduction` (Silverman AEC VII.2.1 at good reduction) asks, for a valuation
`v : M → ℤᵐ⁰`, a field `k` with `ρ : 𝒪_v →+* k` of kernel `𝔪_v`, and `E_a : y² = x³ + a²` with
`a ∈ 𝒪_v` and `E_{ρ a}` elliptic over `k`, for an additive `r : E_a(M) →+ E_{ρa}(k)` with
`r P = 0 → v(1/x(P)) < 1` and `r ∘ [ω] = [ρω] ∘ r`.

Reused: TauCeti's `WeierstrassCurve.Affine.Point.reductionHom` (good-reduction homomorphism
`W(F) →+ W_k(k)` to the residue field, `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/
GoodReduction.lean`), transported to `k` along the induced residue-field embedding
`ResidueField 𝒪_v →+* k` with R5-D's `embPt` / `castPt`. Proved here:

* the integral model of `curveE a` is `y² = x³ + a²` over `𝒪_v` (`integralModel_curveE`), and it is
  elliptic because its discriminant maps under `ρ` to the discriminant of `E_{ρ a}`
  (`isElliptic_WaR`): good reduction comes from `hE'` alone; `v(a) = v(6) = 1` is not needed;
* coordinates of `r` (`hrs`, `hrb` inside the main proof), from which the kernel condition and
  `[ω]`-equivariance follow by cases on `v(x) ≤ 1`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R6A

open WeierstrassCurve WeierstrassCurve.Affine R3A R2A R5D IsLocalRing
open scoped WithZero

/-- `y² = x³ + a²` over any commutative ring. -/
def WaR {R : Type} [CommRing R] (a : R) : WeierstrassCurve R := ⟨0, 0, 0, 0, a ^ 2⟩

section
variable {M : Type} [Field M] (v : Valuation M ℤᵐ⁰)

theorem algebraMap_vs (x : v.valuationSubring) : algebraMap v.valuationSubring M x = x := rfl

theorem isIntegral_curveE (a : v.valuationSubring) :
    IsIntegral v.valuationSubring (curveE (a : M) : WeierstrassCurve M) :=
  isIntegral_of_exists_lift v.valuationSubring ⟨0, by rw [map_zero]; rfl⟩
    ⟨0, by rw [map_zero]; rfl⟩ ⟨0, by rw [map_zero]; rfl⟩ ⟨0, by rw [map_zero]; rfl⟩
    ⟨a ^ 2, by rw [map_pow]; rfl⟩

/-- The integral model of `curveE a` is `y² = x³ + a²` over the valuation ring. -/
theorem integralModel_curveE (a : v.valuationSubring)
    [IsIntegral v.valuationSubring (curveE (a : M) : WeierstrassCurve M)] :
    integralModel v.valuationSubring (curveE (a : M) : WeierstrassCurve M) = WaR a := by
  have inj : Function.Injective (algebraMap v.valuationSubring M) := Subtype.val_injective
  ext : 1
  · apply inj; rw [integralModel_a₁_eq]; simp [WaR, curveE]
  · apply inj; rw [integralModel_a₂_eq]; simp [WaR, curveE]
  · apply inj; rw [integralModel_a₃_eq]; simp [WaR, curveE]
  · apply inj; rw [integralModel_a₄_eq]; simp [WaR, curveE]
  · apply inj; rw [integralModel_a₆_eq]; simp [WaR, curveE, algebraMap_vs]

/-- Good reduction: the integral model is elliptic as soon as its reduction is. -/
theorem isElliptic_WaR {k : Type} [Field k] (ρ : v.valuationSubring →+* k)
    (hker : ∀ x : v.valuationSubring, ρ x = 0 ↔ v (x : M) < 1) (a : v.valuationSubring)
    (hE' : (Wa (ρ a)).IsElliptic) : (WaR a).IsElliptic := by
  refine ⟨?_⟩
  rw [← IsLocalRing.notMem_maximalIdeal, Valuation.mem_maximalIdeal_iff, ← hker]
  have h : (WaR a).map ρ = Wa (ρ a) := by ext <;> simp [WaR, Wa]
  rw [← WeierstrassCurve.map_Δ, h]
  exact hE'.isUnit.ne_zero

theorem small_y {a x y : M} (ha : v a ≤ 1) (h : y ^ 2 = x ^ 3 + a ^ 2) (hx : v x ≤ 1) :
    v y ≤ 1 := by
  have h2 : v (y ^ 2) ≤ 1 := by
    rw [h]
    exact v.map_add_le (by rw [map_pow]; exact pow_le_one₀ zero_le' hx)
      (by rw [map_pow]; exact pow_le_one₀ zero_le' ha)
  rw [map_pow] at h2
  by_contra h'
  push_neg at h'
  exact absurd h2 (not_le.2 (lt_of_lt_of_le h' (le_self_pow₀ h'.le two_ne_zero)))

end

/-- **`R5D.Gap_PointReduction` holds.** -/
theorem gap_PointReduction_proved : R5D.Gap_PointReduction := by
  intro M _ _ v k _ _ ρ hker a hE hE' _hva _hv6
  letI : DecidableEq (ResidueField v.valuationSubring) := Classical.decEq _
  haveI hI : IsIntegral v.valuationSubring (curveE (a : M) : WeierstrassCurve M) :=
    isIntegral_curveE v a
  have hint := integralModel_curveE v a
  haveI hEI : (integralModel v.valuationSubring
      (curveE (a : M) : WeierstrassCurve M)).IsElliptic := by
    rw [hint]; exact isElliptic_WaR v ρ hker a hE'
  have ha : v (a : M) ≤ 1 := a.2
  -- the residue field embeds into `k`
  let ρbar : ResidueField v.valuationSubring →+* k :=
    Ideal.Quotient.lift (maximalIdeal v.valuationSubring) ρ
      (fun x hx => (hker x).2 ((Valuation.mem_maximalIdeal_iff M v).1 hx))
  letI : Algebra (ResidueField v.valuationSubring) k := ρbar.toAlgebra
  have hρbar : ∀ x, algebraMap (ResidueField v.valuationSubring) k
      (residue v.valuationSubring x) = ρ x := fun x => rfl
  have hκE : (Wa (residue v.valuationSubring a)).IsElliptic := by
    have e : Wa (residue v.valuationSubring a) = (integralModel v.valuationSubring
        (curveE (a : M) : WeierstrassCurve M)).map (residue v.valuationSubring) := by
      rw [hint]; ext <;> simp [WaR, Wa]
    rw [e]; infer_instance
  have hred : ((integralModel v.valuationSubring (curveE (a : M) : WeierstrassCurve M)).map
      (residue v.valuationSubring)).toAffine = curveE (residue v.valuationSubring a) := by
    rw [hint]; ext <;> simp [WaR, curveE]
  have hEk : (Wa (algebraMap (ResidueField v.valuationSubring) k
      (residue v.valuationSubring a))).IsElliptic := by rw [hρbar]; exact hE'
  have hcurve : curveE (algebraMap (ResidueField v.valuationSubring) k
      (residue v.valuationSubring a)) = curveE (ρ a) := by rw [hρbar]
  obtain ⟨r, hr⟩ : ∃ r : (curveE (a : M)).Point →+ (curveE (ρ a)).Point,
      r = (castPt hcurve).toAddMonoidHom.comp ((embPt k (residue v.valuationSubring a)).comp
        ((castPt hred).toAddMonoidHom.comp (Point.reductionHom v (W := curveE (a : M))))) :=
    ⟨_, rfl⟩
  -- coordinates of `r`
  have hrs : ∀ (x y : M) (h : (curveE (a : M)).Nonsingular x y) (hx : v x ≤ 1) (hy : v y ≤ 1),
      r (.some x y h) = .some (ρ ⟨x, hx⟩) (ρ ⟨y, hy⟩) ((nonsingular_iff' hE' _ _).2 (by
        have e := (nonsingular_iff' hE _ _).1 h
        have e' : (⟨y, hy⟩ : v.valuationSubring) ^ 2 = ⟨x, hx⟩ ^ 3 + a ^ 2 :=
          Subtype.ext (by simpa using e)
        simpa using congrArg ρ e')) := by
    intro x y h hx hy
    have e := (nonsingular_iff' hE _ _).1 h
    have e' : (⟨y, hy⟩ : v.valuationSubring) ^ 2 = ⟨x, hx⟩ ^ 3 + a ^ 2 :=
      Subtype.ext (by simpa using e)
    have h' : ((integralModel v.valuationSubring (curveE (a : M) : WeierstrassCurve M)).map
        (residue v.valuationSubring)).toAffine.Nonsingular
          (residue v.valuationSubring ⟨x, hx⟩) (residue v.valuationSubring ⟨y, hy⟩) := by
      rw [hred, nonsingular_iff' hκE]
      simpa using congrArg (residue v.valuationSubring) e'
    rw [hr]
    simp only [AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
    rw [Point.reductionHom_some_of_valuation_le_one v h hx h', castPt_some,
      embPt_some hκE hEk, castPt_some]
    simp only [Point.some.injEq]
    exact ⟨rfl, rfl⟩
  have hrb : ∀ (x y : M) (h : (curveE (a : M)).Nonsingular x y), 1 < v x →
      r (.some x y h) = 0 := by
    intro x y h hx
    rw [hr]
    simp only [AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
    rw [Point.reductionHom_some_of_one_lt v h hx]
    simp only [map_zero]
  refine ⟨r, ?_, ?_⟩
  · -- kernel
    intro P hP
    cases P with
    | zero => show v (0 : M) < 1; simp
    | some x y h =>
      by_cases hx : v x ≤ 1
      · exfalso
        have hy : v y ≤ 1 := small_y v ha ((nonsingular_iff' hE _ _).1 h) hx
        rw [hrs x y h hx hy] at hP
        exact Point.some_ne_zero _ hP
      · have hx' : 1 < v x := not_le.1 hx
        have hx0 : x ≠ 0 := by rintro rfl; simp at hx'
        show v x⁻¹ < 1
        exact (Valuation.one_lt_val_iff v hx0).1 hx'
  · -- `[ω]`-equivariance
    intro ω hω hωv ω' hω' hρω P
    have hvω : v ω = 1 := R4D.val_omega v hω
    cases P with
    | zero =>
      show r (sigmaG hω hE 0) = sigmaG hω' hE' (r 0)
      simp only [map_zero]
    | some x y h =>
      rw [sigmaG_some hω hE h]
      by_cases hx : v x ≤ 1
      · have hy : v y ≤ 1 := small_y v ha ((nonsingular_iff' hE _ _).1 h) hx
        have hωx : v (ω * x) ≤ 1 := by rw [map_mul, hvω, one_mul]; exact hx
        rw [hrs _ _ _ hωx hy, hrs x y h hx hy, sigmaG_some]
        simp only [Point.some.injEq, and_true]
        exact (congrArg ρ (Subtype.ext (by simp) :
          (⟨ω * x, hωx⟩ : v.valuationSubring) = ⟨ω, hωv⟩ * ⟨x, hx⟩)).trans
          (by rw [map_mul, hρω])
      · have hx' : 1 < v x := not_le.1 hx
        have hωx : 1 < v (ω * x) := by rw [map_mul, hvω, one_mul]; exact hx'
        rw [hrb _ _ _ hωx, hrb x y h hx', map_zero]

end R6A
end H10NumberFields

#print axioms H10NumberFields.R6A.gap_PointReduction_proved
