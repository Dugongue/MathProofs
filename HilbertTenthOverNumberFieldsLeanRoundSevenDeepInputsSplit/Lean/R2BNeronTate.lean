import Mathproof.H10NumberFields.L4Section4
import Mathproof.Manin72Full.GlueStollVariableChange
import TauCeti.AlgebraicGeometry.EllipticCurve.CanonicalHeight.Basic

/-!
# `Gap_NeronTateLower` proved

`L4.Gap_NeronTateLower` (arXiv 2612.08971 §4.1): for the §3 → §4 handoff, with `Λ = O·P₀`,
`O = ℤ[ω]`, on `E_a : y² = x³ + a²`,
`h(x([c]P₀)) ≥ c₀ N(c) − C₂` for `c ≠ 0`.

Proof (no Gap, no new hypothesis):
* the CM automorphism `φ : (x, y) ↦ (ωx, y)` of `E_a` is the change of variables `u = ω²`,
  `r = s = t = 0`, which fixes `E_a` because `ω⁶ = 1`; it is a group automorphism by the Stoll port
  (`Point.mapVariableChange`, Manin72Full/GlueStollVariableChange);
* `φ` preserves the naive height (`h(ζx) = h(x)` for a root of unity `ζ`), hence the canonical
  height `ĥ = lim h(2ⁿP)/4ⁿ` (TauCeti `Point.canonicalHeight`);
* `φ P₀ = Q₀` (field `hQ₀` of the handoff) and `P₀ + Q₀ = −φ(φ P₀)` (the three points on the line
  `Y = y`), so `ĥ(Q₀) = ĥ(P₀+Q₀) = ĥ(P₀) =: A` and the Néron–Tate pairing gives
  `ĥ(uP₀ + vQ₀) = A (u² − uv + v²) = A N(u + vω)`;
* `A > 0`: `ĥ(P₀) = 0` would make `P₀` torsion (TauCeti, Northcott from Mathlib), contradicting
  `pt_injective`;
* `|ĥ − h_naive| ≤ D` (TauCeti) and `h(x(P)) = h_naive(P)/[M:ℚ]`.

K1 (provability as stated): the handoff fields `hQ₀` (`P₀ = (x, y)`, `Q₀ = (ωx, y)` on `E_a`) and
`pt_injective` are exactly what the proof needs; no structure change was required.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2B

open WeierstrassCurve WeierstrassCurve.Affine

variable {M : Type} [Field M]

/-- The Weierstrass curve `y² = x³ + a²`; `curveE a = (W0 a).toAffine` by definition. -/
def W0 (a : M) : WeierstrassCurve M := ⟨0, 0, 0, 0, a ^ 2⟩

@[simp] theorem W0_a₁ (a : M) : (W0 a).a₁ = 0 := rfl
@[simp] theorem W0_a₂ (a : M) : (W0 a).a₂ = 0 := rfl
@[simp] theorem W0_a₃ (a : M) : (W0 a).a₃ = 0 := rfl
@[simp] theorem W0_a₄ (a : M) : (W0 a).a₄ = 0 := rfl
@[simp] theorem W0_a₆ (a : M) : (W0 a).a₆ = a ^ 2 := rfl

theorem curveE_eq (a : M) : curveE a = (W0 a).toAffine := rfl

theorem isElliptic_W0 [CharZero M] (a : M) (ha : a ≠ 0) : (W0 a).IsElliptic := by
  constructor
  rw [isUnit_iff_ne_zero]
  have : (W0 a).Δ = -432 * a ^ 4 := by
    simp only [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆,
      WeierstrassCurve.b₈, W0_a₁, W0_a₂, W0_a₃, W0_a₄, W0_a₆]
    ring
  rw [this]
  exact mul_ne_zero (by norm_num) (pow_ne_zero _ ha)

section Omega

variable {ω : M}

theorem omega_ne_zero (hω : ω ^ 2 + ω + 1 = 0) : ω ≠ 0 := by
  rintro rfl
  norm_num at hω

theorem omega_cube (hω : ω ^ 2 + ω + 1 = 0) : ω ^ 3 = 1 := by
  linear_combination (ω - 1) * hω

theorem omega_ne_one [CharZero M] (hω : ω ^ 2 + ω + 1 = 0) : ω ≠ 1 := by
  rintro rfl
  norm_num at hω

end Omega

/-! ## Heights are invariant under multiplication by a cube root of unity -/

theorem logHeight₁_mul_of_cube_eq_one [Height.AdmissibleAbsValues M] {ζ : M} (hζ : ζ ^ 3 = 1)
    (x : M) : Height.logHeight₁ (ζ * x) = Height.logHeight₁ x := by
  have hζ0 : ζ ≠ 0 := by
    rintro rfl
    norm_num at hζ
  have h0 : Height.logHeight₁ ζ = 0 := by
    have := Height.logHeight₁_pow ζ 3
    rw [hζ, Height.logHeight₁_one] at this
    push_cast at this
    linarith
  have h0' : Height.logHeight₁ ζ⁻¹ = 0 := by rw [Height.logHeight₁_inv, h0]
  apply le_antisymm
  · linarith [Height.logHeight₁_mul_le ζ x]
  · have h1 := Height.logHeight₁_mul_le ζ⁻¹ (ζ * x)
    rw [← mul_assoc, inv_mul_cancel₀ hζ0, one_mul] at h1
    linarith

/-! ## The CM automorphism `(x, y) ↦ (ωx, y)` -/

section CM

variable [DecidableEq M]

/-- The change of variables `u = ω²`, `r = s = t = 0`: `(x, y) ↦ (ω⁴x, ω⁶y) = (ωx, y)`. -/
noncomputable def cmChange (ω : M) (hω : ω ^ 2 + ω + 1 = 0) : VariableChange M :=
  { u := Units.mk0 (ω ^ 2) (pow_ne_zero 2 (omega_ne_zero hω)), r := 0, s := 0, t := 0 }

theorem cmChange_smul (a ω : M) (hω : ω ^ 2 + ω + 1 = 0) : cmChange ω hω • W0 a = W0 a := by
  have h3 := omega_cube hω
  have hω0 := omega_ne_zero hω
  have hinv : (((cmChange ω hω).u⁻¹ : Mˣ) : M) = ω := by
    rw [Units.val_inv_eq_inv_val]
    simp only [cmChange, Units.val_mk0]
    apply inv_eq_of_mul_eq_one_right
    linear_combination h3
  ext
  · rw [variableChange_a₁, hinv]; simp [cmChange]
  · rw [variableChange_a₂, hinv]; simp [cmChange]
  · rw [variableChange_a₃, hinv]; simp [cmChange]
  · rw [variableChange_a₄, hinv]; simp [cmChange]
  · rw [variableChange_a₆, hinv]
    simp only [cmChange, W0_a₁, W0_a₂, W0_a₃, W0_a₄, W0_a₆]
    linear_combination a ^ 2 * (ω ^ 3 + 1) * h3

theorem ns_omega [CharZero M] {a ω : M} (ha : a ≠ 0) (hω : ω ^ 2 + ω + 1 = 0) {x y : M}
    (h : (W0 a).toAffine.Nonsingular x y) : (W0 a).toAffine.Nonsingular (ω * x) y := by
  haveI := isElliptic_W0 a ha
  have e := (equation_iff_nonsingular (W := (W0 a))).mpr h
  apply (equation_iff_nonsingular (W := (W0 a))).mp
  rw [equation_iff] at e ⊢
  simp only [W0_a₁, W0_a₂, W0_a₃, W0_a₄, W0_a₆] at e ⊢
  linear_combination e - x ^ 3 * (ω - 1) * hω

/-- The CM automorphism `φ` of `E_a`. -/
noncomputable def cmAut [CharZero M] (a ω : M) (ha : a ≠ 0) (hω : ω ^ 2 + ω + 1 = 0) :
    (W0 a).toAffine.Point →+ (W0 a).toAffine.Point :=
  haveI := isElliptic_W0 a ha
  (Point.mapVariableChange (W0 a) (cmChange ω hω)).comp
    (Point.equivOfEq (cmChange_smul a ω hω).symm).toAddMonoidHom

theorem some_congr {W : WeierstrassCurve.Affine M} {x₁ x₂ y₁ y₂ : M} (hx : x₁ = x₂)
    (hy : y₁ = y₂) {h₁ : W.Nonsingular x₁ y₁} {h₂ : W.Nonsingular x₂ y₂} :
    (Point.some x₁ y₁ h₁ : W.Point) = Point.some x₂ y₂ h₂ := by
  subst hx hy; rfl

theorem cmAut_some [CharZero M] {a ω : M} (ha : a ≠ 0) (hω : ω ^ 2 + ω + 1 = 0) {x y : M}
    (h : (W0 a).toAffine.Nonsingular x y) (h' : (W0 a).toAffine.Nonsingular (ω * x) y) :
    cmAut a ω ha hω (.some x y h) = .some (ω * x) y h' := by
  have h3 := omega_cube hω
  haveI := isElliptic_W0 a ha
  simp only [cmAut, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom, Point.equivOfEq_some]
  have hm : ∀ P, Point.mapVariableChange (W0 a) (cmChange ω hω) P =
      Point.mapVariableChangeFun (W0 a) (cmChange ω hω) P := fun _ => rfl
  rw [hm]
  rw [Point.mapVariableChangeFun_some]
  apply some_congr
  · simp only [cmChange, Units.val_mk0]
    linear_combination (ω * x) * h3
  · simp only [cmChange, Units.val_mk0]
    linear_combination y * (ω ^ 3 + 1) * h3

theorem naiveHeight_cmAut [NumberField M] {a ω : M} (ha : a ≠ 0) (hω : ω ^ 2 + ω + 1 = 0)
    (R : (W0 a).toAffine.Point) : (cmAut a ω ha hω R).naiveHeight = R.naiveHeight := by
  rcases R with _ | ⟨x, y, h⟩
  · show (cmAut a ω ha hω 0).naiveHeight = (0 : (W0 a).toAffine.Point).naiveHeight
    rw [map_zero]
  · rw [cmAut_some ha hω h (ns_omega ha hω h), Point.naiveHeight_eq_logHeight₁,
      Point.naiveHeight_eq_logHeight₁, Point.xRep_some, Point.xRep_some]
    simp only [Matrix.cons_val_zero]
    exact logHeight₁_mul_of_cube_eq_one (omega_cube hω) x

theorem canonicalHeight_cmAut [NumberField M] {a ω : M} (ha : a ≠ 0) (hω : ω ^ 2 + ω + 1 = 0)
    (R : (W0 a).toAffine.Point) :
    (cmAut a ω ha hω R).canonicalHeight = R.canonicalHeight := by
  unfold Point.canonicalHeight
  congr 1
  funext n
  rw [← map_nsmul, naiveHeight_cmAut]

/-- `P + φ P = −φ(φ P)` for `P = (x, y)`, `x ≠ 0`: the three points on the line `Y = y`. -/
theorem add_cm [CharZero M] {a ω x y : M} (hω : ω ^ 2 + ω + 1 = 0) (hx : x ≠ 0)
    (h : (W0 a).toAffine.Nonsingular x y) (h' : (W0 a).toAffine.Nonsingular (ω * x) y)
    (h'' : (W0 a).toAffine.Nonsingular (ω * (ω * x)) y) :
    (Point.some x y h + Point.some (ω * x) y h' : (W0 a).toAffine.Point) =
      -Point.some (ω * (ω * x)) y h'' := by
  have hne : x ≠ ω * x := by
    intro e
    have h1 : (ω - 1) * x = 0 := by linear_combination -e
    rcases mul_eq_zero.mp h1 with h1 | h1
    · exact omega_ne_one hω (by linear_combination h1)
    · exact hx h1
  have hxy : ¬(x = ω * x ∧ y = (W0 a).toAffine.negY (ω * x) y) := fun hh => hne hh.1
  rw [Point.add_some hxy, Point.neg_some]
  have hsl : (W0 a).toAffine.slope x (ω * x) y y = 0 := by
    rw [slope_of_X_ne hne, sub_self, zero_div]
  apply some_congr
  · rw [hsl]
    simp only [Affine.addX, W0_a₁, W0_a₂]
    linear_combination (-x) * hω
  · rw [hsl]
    simp only [Affine.addY, Affine.negY, Affine.negAddY, Affine.addX, W0_a₁, W0_a₂, W0_a₃]
    ring

end CM

/-! ## The lower bound -/

theorem h_xCoord [NumberField M] {a : M} (P : (W0 a).toAffine.Point) :
    h (L4.xCoord P) = P.naiveHeight / Module.finrank ℚ M := by
  rcases P with _ | ⟨x, y, hxy⟩
  · show Height.logHeight₁ (0 : M) / _ = (0 : (W0 a).toAffine.Point).naiveHeight / _
    rw [Height.logHeight₁_zero, Point.naiveHeight_zero]
  · show Height.logHeight₁ x / _ = _
    rw [Point.naiveHeight_eq_logHeight₁, Point.xRep_some]
    simp only [Matrix.cons_val_zero]

/-- **Néron–Tate lower bound on `Λ = O·P₀`** for `E_a : y² = x³ + a²` with `Q₀ = [ω]P₀`. -/
theorem neronTate_lower [NumberField M] [DecidableEq M] (a : M) (ha : a ≠ 0) (ω : M)
    (hω : ω ^ 2 + ω + 1 = 0) (P₀ Q₀ : (W0 a).toAffine.Point)
    (hQ₀ : ∃ (x y : M) (h : (W0 a).toAffine.Nonsingular x y)
      (h' : (W0 a).toAffine.Nonsingular (ω * x) y), P₀ = .some x y h ∧ Q₀ = .some (ω * x) y h')
    (hinj : Function.Injective (eisPoint P₀ Q₀)) :
    ∃ c₀ : ℝ, 0 < c₀ ∧ ∃ C₂ : ℝ, ∀ c : ℤ × ℤ, c ≠ 0 →
      c₀ * (eisNorm c : ℝ) - C₂ ≤ h (L4.xCoord (eisPoint P₀ Q₀ c)) := by
  haveI := isElliptic_W0 a ha
  obtain ⟨x, y, hP, hQ, rfl, rfl⟩ := hQ₀
  set P₀ : (W0 a).toAffine.Point := .some x y hP with hP₀
  set Q₀ : (W0 a).toAffine.Point := .some (ω * x) y hQ with hQ₀
  set φ := cmAut a ω ha hω with hφ
  have hφP : φ P₀ = Q₀ := cmAut_some ha hω hP hQ
  have hQQ := ns_omega ha hω hQ
  have hφQ : φ Q₀ = .some (ω * (ω * x)) y hQQ := cmAut_some ha hω hQ hQQ
  -- `x ≠ 0`, otherwise `P₀ = Q₀`
  have hx0 : x ≠ 0 := by
    intro hx
    have hPQ : P₀ = Q₀ := some_congr (by rw [hx, mul_zero]) rfl
    have := hinj (a₁ := (1, 0)) (a₂ := (0, 1)) (by simp only [eisPoint, hPQ]; abel)
    simp at this
  have hsum : P₀ + Q₀ = -φ (φ P₀) := by
    rw [hφP, hφQ]; exact add_cm hω hx0 hP hQ hQQ
  set A := P₀.canonicalHeight with hA
  have hAQ : Q₀.canonicalHeight = A := by rw [← hφP, canonicalHeight_cmAut]
  have hAPQ : (P₀ + Q₀).canonicalHeight = A := by
    rw [hsum, Point.canonicalHeight_neg, canonicalHeight_cmAut, canonicalHeight_cmAut]
  -- `A > 0`
  have hApos : 0 < A := by
    rcases (Point.canonicalHeight_nonneg P₀).lt_or_eq with h | h
    · exact h
    · exfalso
      have hfin := Point.isOfFinAddOrder_of_canonicalHeight_eq_zero h.symm
      obtain ⟨n, hn, hn0⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp hfin
      have hz : ((n : ℤ)) • P₀ = 0 := by rw [natCast_zsmul]; exact hn0
      have := hinj (a₁ := ((n : ℤ), 0)) (a₂ := (0, 0)) (by
        show ((n : ℤ) • P₀ + (0 : ℤ) • Q₀ : (W0 a).toAffine.Point) = (0 : ℤ) • P₀ + (0 : ℤ) • Q₀
        rw [hz]; simp)
      simp only [Prod.mk.injEq, Nat.cast_eq_zero, and_true] at this
      omega
  -- the pairing
  set B := neronTatePairing (W0 a).toAffine with hB
  have hBPP : B P₀ P₀ = A := neronTatePairing_self P₀
  have hBQQ : B Q₀ Q₀ = A := (neronTatePairing_self Q₀).trans hAQ
  have hBPQ : B P₀ Q₀ = -A / 2 := by
    rw [hB, neronTatePairing_apply, hAPQ, hAQ]; ring
  have hBQP : B Q₀ P₀ = -A / 2 := by
    rw [hB, neronTatePairing_comm]; exact hBPQ
  have key : ∀ c : ℤ × ℤ, ((c.1 • P₀ + c.2 • Q₀ : (W0 a).toAffine.Point)).canonicalHeight =
      A * (eisNorm c : ℝ) := by
    intro c
    rw [← neronTatePairing_self, ← hB]
    simp only [map_add, map_zsmul, LinearMap.add_apply, LinearMap.smul_apply,
      zsmul_eq_mul, hBPP, hBQQ, hBPQ, hBQP, eisNorm]
    push_cast
    ring
  obtain ⟨Dc, hDc⟩ := Point.abs_canonicalHeight_sub_naiveHeight_le (W := (W0 a).toAffine)
  have hd : (0 : ℝ) < Module.finrank ℚ M := by exact_mod_cast Module.finrank_pos
  refine ⟨A / Module.finrank ℚ M, div_pos hApos hd, Dc / Module.finrank ℚ M, fun c _ => ?_⟩
  have e : h (L4.xCoord (eisPoint P₀ Q₀ c)) =
      ((c.1 • P₀ + c.2 • Q₀ : (W0 a).toAffine.Point)).naiveHeight / Module.finrank ℚ M :=
    h_xCoord (c.1 • P₀ + c.2 • Q₀)
  rw [e]
  have h1 := (abs_le.mp (hDc (c.1 • P₀ + c.2 • Q₀))).2
  rw [key] at h1
  rw [show A / (Module.finrank ℚ M : ℝ) * (eisNorm c : ℝ) - Dc / Module.finrank ℚ M =
    (A * (eisNorm c : ℝ) - Dc) / Module.finrank ℚ M by ring]
  exact (div_le_div_iff_of_pos_right hd).mpr (by linarith)

/-- **`Gap_NeronTateLower` is a theorem** (no hypotheses). -/
theorem gap_neronTateLower_proved : L4.Gap_NeronTateLower := by
  intro K _ _ D
  exact neronTate_lower D.a D.ha D.ω D.hω D.P₀ D.Q₀ D.hQ₀ D.pt_injective

end R2B
end H10NumberFields

#print axioms H10NumberFields.R2B.gap_neronTateLower_proved
