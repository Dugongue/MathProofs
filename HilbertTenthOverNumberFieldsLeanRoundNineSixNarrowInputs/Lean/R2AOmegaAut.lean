import Mathproof.H10NumberFields.R2AMultipleHeight
import TauCeti.AlgebraicGeometry.EllipticCurve.CanonicalHeight.Basic
import Mathproof.Manin72Full.GlueStollVariableChange

/-!
# the CM automorphism of `E_a` and `Gap_NeronTateLower`

`E_a : y² = x³ + a²` over a number field `M ∋ ω` (`ω² + ω + 1 = 0`) has the automorphism
`[ω] : (x, y) ↦ (ωx, y)`. This file

* realises `[ω]` as the group homomorphism induced by the change of variables `u = ω²`,
  `r = s = t = 0` (Stoll's `Point.mapVariableChange`, Manin72Full/GlueStollVariableChange.lean,
  reused);
* shows `[ω]` preserves the naïve height (`h(ωx) = h(x)`), hence the canonical height of TauCeti
  (`TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean`, reused);
* proves `P + [ω]P + [ω]²P = 0` from the addition formulas (the three points lie on `Y = y`);
* deduces `ĥ(u P₀ + v Q₀) = ĥ(P₀) · N(u + vω)` for `Q₀ = [ω]P₀`, and `ĥ(P₀) > 0` from Northcott
  (`P₀` has infinite order because `n ↦ [n]P₀` is injective);
* hence `gap_neronTateLower_proved : L4.Gap_NeronTateLower` (Silverman AEC VIII.9 with CM).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2A

open WeierstrassCurve WeierstrassCurve.Affine Height

section Omega

variable {M : Type} [Field M] [DecidableEq M]

theorem omega_cube {ω : M} (hω : ω ^ 2 + ω + 1 = 0) : ω ^ 3 = 1 := by
  linear_combination (ω - 1) * hω

theorem omega_six {ω : M} (hω : ω ^ 2 + ω + 1 = 0) : ω ^ 6 = 1 := by
  have h3 := omega_cube hω
  calc ω ^ 6 = (ω ^ 3) ^ 2 := by ring
    _ = 1 := by rw [h3]; ring

/-- The Weierstrass model of `E_a`. -/
abbrev Wa (a : M) : WeierstrassCurve M := ⟨0, 0, 0, 0, a ^ 2⟩

theorem curveE_eq (a : M) : curveE a = (Wa a).toAffine := rfl

@[simp] theorem curveE_a₁ (a : M) : (curveE a).a₁ = 0 := rfl
@[simp] theorem curveE_a₂ (a : M) : (curveE a).a₂ = 0 := rfl
@[simp] theorem curveE_a₃ (a : M) : (curveE a).a₃ = 0 := rfl
@[simp] theorem curveE_a₄ (a : M) : (curveE a).a₄ = 0 := rfl
@[simp] theorem curveE_a₆ (a : M) : (curveE a).a₆ = a ^ 2 := rfl

theorem isElliptic_Wa [CharZero M] {a : M} (ha : a ≠ 0) : (Wa a).IsElliptic := by
  refine ⟨?_⟩
  have hΔ : (Wa a).Δ = -432 * a ^ 4 := by
    simp only [Wa, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
      WeierstrassCurve.b₆, WeierstrassCurve.b₈]
    ring
  rw [hΔ, isUnit_iff_ne_zero]
  exact mul_ne_zero (by norm_num) (pow_ne_zero 4 ha)

/-- `u = ω²` as a unit (inverse `ω`). -/
def omegaUnit {ω : M} (hω : ω ^ 2 + ω + 1 = 0) : Mˣ :=
  ⟨ω ^ 2, ω, by linear_combination (ω - 1) * hω, by linear_combination (ω - 1) * hω⟩

/-- The change of variables `(x, y) ↦ (u²x, u³y) = (ωx, y)` with `u = ω²`. -/
def omegaChange {ω : M} (hω : ω ^ 2 + ω + 1 = 0) : VariableChange M :=
  { u := omegaUnit hω, r := 0, s := 0, t := 0 }

theorem omegaChange_smul {ω : M} (hω : ω ^ 2 + ω + 1 = 0) (a : M) :
    omegaChange hω • Wa a = Wa a := by
  have h6 := omega_six hω
  have hinv : (((omegaUnit hω)⁻¹ : Mˣ) : M) = ω := rfl
  ext
  · rw [variableChange_a₁]; simp [omegaChange, hinv]
  · rw [variableChange_a₂]; simp [omegaChange, hinv]
  · rw [variableChange_a₃]; simp [omegaChange, hinv]
  · rw [variableChange_a₄]; simp [omegaChange, hinv]
  · rw [variableChange_a₆]
    simp only [omegaChange, hinv, Wa]
    linear_combination (a ^ 2) * h6

variable [CharZero M]

/-- Nonsingular points of `E_a` are its solutions (`E_a` is elliptic). -/
theorem nonsingular_iff {a : M} (ha : a ≠ 0) (x y : M) :
    (curveE a).Nonsingular x y ↔ y ^ 2 = x ^ 3 + a ^ 2 := by
  haveI := isElliptic_Wa ha
  rw [curveE_eq, ← equation_iff_nonsingular, equation_iff]
  simp

theorem nonsingular_omega {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) {x y : M}
    (h : (curveE a).Nonsingular x y) : (curveE a).Nonsingular (ω * x) y := by
  rw [nonsingular_iff ha] at h ⊢
  have h3 := omega_cube hω
  linear_combination h - x ^ 3 * h3

/-- The automorphism `[ω]` of `E_a`, as an additive endomorphism of the point group. -/
noncomputable def sigma {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    (curveE a).Point →+ (curveE a).Point :=
  haveI := isElliptic_Wa ha
  (Point.mapVariableChange (Wa a) (omegaChange hω)).comp
    (Point.equivOfEq (omegaChange_smul hω a).symm).toAddMonoidHom

theorem sigma_some {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) {x y : M}
    (h : (curveE a).Nonsingular x y) :
    sigma hω ha (.some x y h) = .some (ω * x) y (nonsingular_omega hω ha h) := by
  have h3 := omega_cube hω
  have h6 := omega_six hω
  haveI := isElliptic_Wa ha
  show Point.mapVariableChangeFun (Wa a) (omegaChange hω)
    (Point.equivOfEq (omegaChange_smul hω a).symm (.some x y h)) = _
  have e := Point.equivOfEq_some (omegaChange_smul hω a).symm (x := x) (y := y) h
  rw [e]
  erw [Point.mapVariableChangeFun_some]
  apply Point.some_eq_some
  · simp only [omegaChange, omegaUnit, add_zero]
    linear_combination (ω * x) * h3
  · simp only [omegaChange, omegaUnit, mul_zero, zero_mul, add_zero]
    linear_combination y * h6

/-- `P + [ω]P = -[ω]²P`: the points `(x, y), (ωx, y), (ω²x, y)` lie on the line `Y = y`. -/
theorem add_sigma {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0)
    (P : (curveE a).Point) :
    P + sigma hω ha P = -sigma hω ha (sigma hω ha P) := by
  cases P with
  | zero =>
    show (0 : (curveE a).Point) + sigma hω ha 0 = -sigma hω ha (sigma hω ha 0)
    simp only [map_zero, add_zero, neg_zero]
  | some x y h =>
    rw [sigma_some, sigma_some, Point.neg_some]
    have hE := (nonsingular_iff ha x y).1 h
    have hy0 : x = 0 → y ≠ 0 := by
      rintro rfl rfl
      apply ha
      have : a ^ 2 = 0 := by linear_combination -hE
      exact pow_eq_zero_iff (two_ne_zero) |>.1 this
    have hω1 : ω ≠ 1 := by
      rintro rfl
      have : (3 : M) = 0 := by linear_combination hω
      exact three_ne_zero this
    rcases eq_or_ne x 0 with hx | hx
    · subst hx
      have hy := hy0 rfl
      have hxy : ¬((0 : M) = ω * 0 ∧ y = (curveE a).negY (ω * 0) y) := by
        rintro ⟨-, h2⟩
        apply hy
        simp only [negY, curveE_a₁, curveE_a₃, mul_zero, sub_zero] at h2
        have : (2 : M) * y = 0 := by linear_combination h2
        exact (mul_eq_zero.1 this).resolve_left two_ne_zero
      rw [Point.add_some hxy]
      have hsl : (curveE a).slope 0 (ω * 0) y y = 0 := by
        rw [slope_of_Y_ne (by ring) (fun h2 => hxy ⟨by ring, h2⟩)]
        simp
      have hsl' : (curveE a).slope 0 0 y y = 0 := by simpa using hsl
      apply Point.some_eq_some
      · simp [hsl']
      · simp only [addY, negAddY, addX, negY, hsl, curveE_a₁, curveE_a₂, curveE_a₃]
        ring
    · have hxx : x ≠ ω * x := by
        intro h2
        apply hω1
        have : (ω - 1) * x = 0 := by linear_combination -h2
        exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right hx)
      have hxy : ¬(x = ω * x ∧ y = (curveE a).negY (ω * x) y) := fun h2 => hxx h2.1
      rw [Point.add_some hxy]
      have hsl : (curveE a).slope x (ω * x) y y = 0 := by
        rw [slope_of_X_ne hxx]; simp
      apply Point.some_eq_some
      · simp only [addX, hsl, curveE_a₁, curveE_a₂]
        linear_combination (-x) * hω
      · simp only [addY, negAddY, addX, negY, hsl, curveE_a₁, curveE_a₂, curveE_a₃]
        ring

end Omega

/-! ## Heights are `[ω]`-invariant -/

section Heights

variable {M : Type} [Field M] [NumberField M] [DecidableEq M]

theorem logHeight₁_omega {ω : M} (hω : ω ^ 2 + ω + 1 = 0) : logHeight₁ ω = 0 := by
  have h := logHeight₁_pow ω 3
  rw [omega_cube hω, logHeight₁_one] at h
  push_cast at h
  linarith

theorem logHeight₁_omega_mul {ω : M} (hω : ω ^ 2 + ω + 1 = 0) (x : M) :
    logHeight₁ (ω * x) = logHeight₁ x := by
  have h0 := logHeight₁_omega hω
  apply le_antisymm
  · linarith [logHeight₁_mul_le ω x]
  · have hx : x = ω ^ 2 * (ω * x) := by
      have := omega_cube hω
      linear_combination (-x) * this
    have h2 : logHeight₁ (ω ^ 2) = 0 := by rw [logHeight₁_pow, h0]; ring
    calc logHeight₁ x = logHeight₁ (ω ^ 2 * (ω * x)) := by rw [← hx]
      _ ≤ logHeight₁ (ω ^ 2) + logHeight₁ (ω * x) := logHeight₁_mul_le _ _
      _ = logHeight₁ (ω * x) := by rw [h2, zero_add]

/-- The naïve height is `logHeight₁` of the `x`-coordinate (`0` at `0_E`). -/
theorem naiveHeight_eq_xCoord {a : M} (P : (curveE a).Point) :
    P.naiveHeight = logHeight₁ (L4.xCoord P) := by
  cases P with
  | zero =>
    show (0 : (curveE a).Point).naiveHeight = _
    rw [Point.naiveHeight_zero]
    simp [L4.xCoord]
  | some x y h =>
    rw [Point.naiveHeight_eq_logHeight₁]
    simp [L4.xCoord, Point.xRep]

variable {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0)
include hω ha

theorem naiveHeight_sigma (P : (curveE a).Point) :
    (sigma hω ha P).naiveHeight = P.naiveHeight := by
  cases P with
  | zero =>
    show (sigma hω ha 0).naiveHeight = (0 : (curveE a).Point).naiveHeight
    rw [map_zero]
  | some x y h =>
    rw [sigma_some, naiveHeight_eq_xCoord, naiveHeight_eq_xCoord]
    simp only [L4.xCoord]
    exact logHeight₁_omega_mul hω x

theorem canonicalHeight_sigma (P : (curveE a).Point) :
    (sigma hω ha P).canonicalHeight = P.canonicalHeight := by
  have e : (fun n : ℕ ↦ ((2 ^ n) • (sigma hω ha P)).naiveHeight / 4 ^ n)
      = fun n : ℕ ↦ ((2 ^ n) • P).naiveHeight / 4 ^ n := by
    funext n
    rw [← map_nsmul, naiveHeight_sigma]
  rw [Point.canonicalHeight, Point.canonicalHeight, e]

/-- **CM quadraticity**: `ĥ(u P + v [ω]P) = N(u + vω) ĥ(P)`. -/
theorem canonicalHeight_eis (P : (curveE a).Point) (c : ℤ × ℤ) :
    (c.1 • P + c.2 • sigma hω ha P).canonicalHeight =
      (eisNorm c : ℝ) * P.canonicalHeight := by
  haveI : (curveE a).IsElliptic := isElliptic_Wa ha
  set Q := sigma hω ha P with hQ
  have hQQ : Q.canonicalHeight = P.canonicalHeight := canonicalHeight_sigma hω ha P
  have hPQ : (P + Q).canonicalHeight = P.canonicalHeight := by
    rw [hQ, add_sigma hω ha P, Point.canonicalHeight_neg, canonicalHeight_sigma,
      canonicalHeight_sigma]
  have hB : neronTatePairing (curveE a) P Q = -P.canonicalHeight / 2 := by
    rw [neronTatePairing_apply, hPQ, hQQ]; ring
  have hB' : neronTatePairing (curveE a) Q P = -P.canonicalHeight / 2 := by
    rw [neronTatePairing_comm, hB]
  rw [← neronTatePairing_self]
  simp only [map_add, map_zsmul, LinearMap.add_apply, LinearMap.smul_apply, zsmul_eq_mul,
    neronTatePairing_self, hB, hB', hQQ]
  unfold eisNorm
  push_cast
  ring

end Heights

/-! ## `Gap_NeronTateLower` -/

/-- **`Gap_NeronTateLower` proved** (arXiv 2612.08971 §4.1, "h(x(P)) = 2ĥ(P) + O(1),
ĥ([c]P) = |c|²ĥ(P)"; Silverman AEC VIII.9 with CM by `ℤ[ζ₃]`; Northcott for `ĥ(P₀) > 0`). -/
theorem gap_neronTateLower_proved : L4.Gap_NeronTateLower := by
  intro K _ _ D
  obtain ⟨x₀, y₀, h₀, h₀', hP, hQ⟩ := D.hQ₀
  have hω := D.hω
  have ha := D.ha
  haveI : (curveE D.a).IsElliptic := isElliptic_Wa ha
  have hQσ : D.Q₀ = sigma hω ha D.P₀ := by
    rw [hQ, hP, sigma_some]
  set H₀ := D.P₀.canonicalHeight with hH₀
  have hpt : ∀ c : ℤ × ℤ, (eisPoint D.P₀ D.Q₀ c).canonicalHeight = (eisNorm c : ℝ) * H₀ := by
    intro c
    unfold eisPoint
    rw [hQσ]
    exact canonicalHeight_eis hω ha D.P₀ c
  -- `ĥ(P₀) > 0`
  have hpos : 0 < H₀ := by
    rcases (Point.canonicalHeight_nonneg D.P₀).lt_or_eq with h | h
    · exact h
    · exfalso
      have htor : IsOfFinAddOrder D.P₀ :=
        (Point.canonicalHeight_eq_zero_iff_isOfFinAddOrder D.P₀).1 h.symm
      obtain ⟨n, hn, hnP⟩ := (isOfFinAddOrder_iff_nsmul_eq_zero).1 htor
      have h1 : eisPoint D.P₀ D.Q₀ ((n : ℤ), 0) = eisPoint D.P₀ D.Q₀ 0 := by
        simp [eisPoint, natCast_zsmul, hnP]
      have h2 := congrArg Prod.fst (D.pt_injective h1)
      simp at h2
      omega
  obtain ⟨Dc, hDc⟩ := Point.abs_canonicalHeight_sub_naiveHeight_le (W := curveE D.a)
  have hd : (0 : ℝ) < Module.finrank ℚ D.M := finrank_pos'
  refine ⟨H₀ / Module.finrank ℚ D.M, div_pos hpos hd, Dc / Module.finrank ℚ D.M,
    fun c _ => ?_⟩
  have hb := hDc (eisPoint D.P₀ D.Q₀ c)
  rw [hpt c, naiveHeight_eq_xCoord] at hb
  rw [h_def]
  have hle : (eisNorm c : ℝ) * H₀ - Dc ≤ logHeight₁ (L4.xCoord (eisPoint D.P₀ D.Q₀ c)) := by
    linarith [(abs_le.1 hb).2]
  calc H₀ / Module.finrank ℚ D.M * (eisNorm c : ℝ) - Dc / Module.finrank ℚ D.M
      = ((eisNorm c : ℝ) * H₀ - Dc) / Module.finrank ℚ D.M := by ring
    _ ≤ logHeight₁ (L4.xCoord (eisPoint D.P₀ D.Q₀ c)) / Module.finrank ℚ D.M :=
        div_le_div_of_nonneg_right hle hd.le

end R2A
end H10NumberFields

#print axioms H10NumberFields.R2A.gap_neronTateLower_proved
