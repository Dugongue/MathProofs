import Mathproof.H10NumberFields.R4CLemma33

/-!
# the Kummer map of `π = 1 − [ω]` on `E_a : y² = x³ + a²`

arXiv 2612.08971 §A.1, l.1773–1776: "The Kummer map `kum_r : E_r(M)/πE_r(M) → M^×/M^{×3}` is given by
`(x, y) ↦ [y + r]` away from `y = −r`, and sends `(0, r)` to `[2r]`; see [Sch98, Thm. 2.3], applied
to the function `y + r`, whose divisor is `3(0, −r) − 3(0_E)`. The map has its usual extension at
the omitted torsion point and the identity."

Here it is constructed from scratch, over any field `M` of characteristic zero containing `ω`, as
an additive map `E_a(M) → M^×/M^{×3}` killing `πE_a(M)`:
* `kum (x, y) = [y + a]` if `y ≠ −a`, `kum (0, −a) = [4a²] = [2a]⁻¹`, `kum 0 = 1`;
* additivity (`kum_add`): for three collinear points on `y = ℓx + ν`,
  `(y₁ + a)(y₂ + a)(y₃ + a) = (ν + a)³` (Vieta), and `(a + y)(a − y) = −x³`;
* `kum ∘ [ω] = kum`, so `kum ∘ π = 0`.

Only the formula and the vanishing on `πE` are needed downstream (the lower bound
`#E_a(M)/πE_a(M) ≥ 9` from two independent Kummer classes); injectivity of the induced map is not.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7C

open WeierstrassCurve WeierstrassCurve.Affine

section CubeClasses

variable (M : Type) [Field M]

/-- `M^×/M^{×3}`. -/
def CubeCl : Type := Mˣ ⧸ (powMonoidHom 3 : Mˣ →* Mˣ).range

noncomputable instance : CommGroup (CubeCl M) :=
  inferInstanceAs (CommGroup (Mˣ ⧸ (powMonoidHom 3 : Mˣ →* Mˣ).range))

variable {M}

/-- The quotient map `M^× → M^×/M^{×3}`. -/
noncomputable def mkC : Mˣ →* CubeCl M := QuotientGroup.mk' _

theorem mkC_eq_one {u : Mˣ} (h : u ∈ (powMonoidHom 3 : Mˣ →* Mˣ).range) : mkC u = 1 :=
  (QuotientGroup.eq_one_iff u).2 h

/-- The cube class of `z` (`1` at `z = 0`, a junk value). -/
noncomputable def val (z : M) : CubeCl M :=
  open Classical in if h : z = 0 then 1 else mkC (Units.mk0 z h)

theorem val_of_ne {z : M} (h : z ≠ 0) : val z = mkC (Units.mk0 z h) := by
  classical
  simp only [val, h, dite_false]

theorem val_zero : val (0 : M) = 1 := by
  classical
  simp only [val, dite_true]

theorem val_mul {x y : M} (hx : x ≠ 0) (hy : y ≠ 0) : val (x * y) = val x * val y := by
  rw [val_of_ne (mul_ne_zero hx hy), val_of_ne hx, val_of_ne hy, ← map_mul]
  congr 1
  ext; simp

theorem val_cube (z : M) : val (z ^ 3) = 1 := by
  by_cases h : z = 0
  · subst h; rw [show (0 : M) ^ 3 = 0 by ring]; exact val_zero
  · rw [val_of_ne (pow_ne_zero 3 h)]
    exact mkC_eq_one ⟨Units.mk0 z h, by ext; simp⟩

theorem val_one : val (1 : M) = 1 := by simpa using val_cube (1 : M)

/-- `A u³ = B v³` (all nonzero) gives `[A] = [B]`. -/
theorem val_eq_of_mul_cubes {A B u v : M} (hA : A ≠ 0) (hu : u ≠ 0) (hB : B ≠ 0)
    (h : A * u ^ 3 = B * v ^ 3) : val A = val B := by
  have h0 : A * u ^ 3 ≠ 0 := mul_ne_zero hA (pow_ne_zero 3 hu)
  have hv : v ≠ 0 := by
    intro hv; apply h0; rw [h, hv]; ring
  have e := congrArg val h
  rw [val_mul hA (pow_ne_zero 3 hu), val_mul hB (pow_ne_zero 3 hv), val_cube, val_cube, mul_one,
    mul_one] at e
  exact e

end CubeClasses

section Kummer

variable {M : Type} [Field M] [DecidableEq M] [CharZero M]

/-- The Kummer value of a point with `y`-coordinate `y`: `[y + a]`, and `[4a²] = [2a]⁻¹` at
`y = −a`. -/
noncomputable def kv (a y : M) : CubeCl M :=
  if y + a = 0 then val (4 * a ^ 2) else val (y + a)

/-- The Kummer map on points (multiplicative form). -/
noncomputable def kum (a : M) : (curveE a).Point → CubeCl M
  | .zero => 1
  | .some _ y _ => kv a y

theorem kv_of_ne {a y : M} (h : y + a ≠ 0) : kv a y = val (y + a) := by
  simp [kv, h]

theorem kv_of_eq {a y : M} (h : y + a = 0) : kv a y = val (4 * a ^ 2) := by
  simp [kv, h]

theorem x_eq_zero_of {a x y : M} (h : y ^ 2 = x ^ 3 + a ^ 2) (hy : y + a = 0) : x = 0 := by
  have : x ^ 3 = 0 := by
    have hy' : y = -a := by linear_combination hy
    rw [hy'] at h; linear_combination -h
  exact pow_eq_zero_iff (by norm_num) |>.1 this

/-- The chord/tangent facts in coordinates: `y₂` lies on the line through `(x₁, y₁)` of slope `ℓ`,
and `B = 0` (the symmetric-function identity behind Vieta). -/
theorem slope_facts {a x₁ y₁ x₂ y₂ : M} (h₁ : y₁ ^ 2 = x₁ ^ 3 + a ^ 2) (h₂ : y₂ ^ 2 = x₂ ^ 3 + a ^ 2)
    (hxy : ¬(x₁ = x₂ ∧ y₁ = (curveE a).negY x₂ y₂)) :
    y₂ = (curveE a).slope x₁ x₂ y₁ y₂ * (x₂ - x₁) + y₁ ∧
      x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 - (curveE a).slope x₁ x₂ y₁ y₂ ^ 2 * (x₁ + x₂) -
        2 * (curveE a).slope x₁ x₂ y₁ y₂ * (y₁ - (curveE a).slope x₁ x₂ y₁ y₂ * x₁) = 0 := by
  have hneg : (curveE a).negY x₂ y₂ = -y₂ := by simp [negY]
  by_cases hx : x₁ = x₂
  · subst hx
    have hy : y₁ ≠ (curveE a).negY x₁ y₂ := fun h => hxy ⟨rfl, h⟩
    rw [hneg] at hy
    have hyy : y₁ = y₂ := by
      have : (y₁ - y₂) * (y₁ + y₂) = 0 := by linear_combination h₁ - h₂
      rcases mul_eq_zero.1 this with h | h
      · exact sub_eq_zero.1 h
      · exact absurd (by linear_combination h) hy
    subst hyy
    have hy0 : y₁ ≠ 0 := by
      intro h0; apply hy; rw [h0]; ring
    have hsl : (curveE a).slope x₁ x₁ y₁ y₁ = 3 * x₁ ^ 2 / (2 * y₁) := by
      rw [slope_of_Y_ne rfl (by rw [hneg]; exact hy)]
      simp only [negY, R2A.curveE_a₁, R2A.curveE_a₂, R2A.curveE_a₃, R2A.curveE_a₄]
      congr 1 <;> ring
    rw [hsl]
    refine ⟨by ring, ?_⟩
    field_simp
    ring
  · rw [slope_of_X_ne hx]
    have hx' : x₁ - x₂ ≠ 0 := sub_ne_zero.2 hx
    set ℓ := (y₁ - y₂) / (x₁ - x₂) with hℓdef
    have hℓ : ℓ * (x₁ - x₂) = y₁ - y₂ := by rw [hℓdef]; field_simp
    refine ⟨by linear_combination hℓ, ?_⟩
    have hmul : (x₁ - x₂) * (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 - ℓ ^ 2 * (x₁ + x₂) - 2 * ℓ * (y₁ - ℓ * x₁))
        = 0 := by
      linear_combination (-1 : M) * h₁ + h₂ + (ℓ * (x₁ - x₂) - y₁ - y₂) * hℓ
    exact (mul_eq_zero.1 hmul).resolve_left hx'

/-- **The Kummer line identity** (core of additivity), in coordinates. -/
theorem kv_add {a x₁ y₁ x₂ y₂ x₃ y₃ ℓ : M} (ha : a ≠ 0) (h₁ : y₁ ^ 2 = x₁ ^ 3 + a ^ 2)
    (h₂ : y₂ ^ 2 = x₂ ^ 3 + a ^ 2) (h₃ : y₃ ^ 2 = x₃ ^ 3 + a ^ 2)
    (hxy : ¬(x₁ = x₂ ∧ y₁ = -y₂))
    (hy₂ : y₂ = ℓ * (x₂ - x₁) + y₁)
    (hB : x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2 - ℓ ^ 2 * (x₁ + x₂) - 2 * ℓ * (y₁ - ℓ * x₁) = 0)
    (hx₃ : x₃ = ℓ ^ 2 - x₁ - x₂) (hy₃ : y₃ = -(ℓ * (x₃ - x₁) + y₁)) :
    kv a y₁ * kv a y₂ = kv a y₃ := by
  have h2 : (2 : M) ≠ 0 := two_ne_zero
  have h4a : (4 : M) * a ^ 2 ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero 2 ha)
  have h2a : (2 : M) * a ≠ 0 := mul_ne_zero h2 ha
  -- the two line identities (with `+a` and `-a`)
  have hI : (y₁ + a) * (y₂ + a) * (a - y₃) = (y₁ - ℓ * x₁ + a) ^ 3 := by
    rw [hy₃, hx₃]
    linear_combination (y₁ + a) * (ℓ * (ℓ ^ 2 - x₁ - x₂ - x₁) + y₁ + a) * hy₂ -
      (ℓ ^ 3 * x₁ + ℓ ^ 2 * (y₁ - ℓ * x₁ + a)) * hB - ℓ ^ 3 * h₁
  have hI' : (y₁ - a) * (y₂ - a) * (-a - y₃) = (y₁ - ℓ * x₁ - a) ^ 3 := by
    rw [hy₃, hx₃]
    linear_combination (y₁ - a) * (ℓ * (ℓ ^ 2 - x₁ - x₂ - x₁) + y₁ - a) * hy₂ -
      (ℓ ^ 3 * x₁ + ℓ ^ 2 * (y₁ - ℓ * x₁ - a)) * hB - ℓ ^ 3 * h₁
  by_cases e1 : y₁ + a = 0 <;> by_cases e2 : y₂ + a = 0 <;> by_cases e3 : y₃ + a = 0
  · -- impossible: `P = T'` and `P + Q = T'`
    exfalso
    have hx1 := x_eq_zero_of h₁ e1
    have hx3 := x_eq_zero_of h₃ e3
    apply ha
    have : (2 : M) * a = 0 := by
      rw [hx1, hx3] at hy₃; linear_combination e3 + e1 - hy₃
    exact (mul_eq_zero.1 this).resolve_left h2
  · -- `P = Q = T'`, `P + Q = T`
    have hx1 := x_eq_zero_of h₁ e1
    have hx2 := x_eq_zero_of h₂ e2
    have hℓ : ℓ = 0 := by
      rw [hx1, hx2] at hB
      have : ℓ * (2 * a) = 0 := by linear_combination hB + 2 * ℓ * e1
      exact (mul_eq_zero.1 this).resolve_right h2a
    rw [kv_of_eq e1, kv_of_eq e2, kv_of_ne e3, ← val_mul h4a h4a]
    have hy3 : y₃ + a = 2 * a := by
      rw [hy₃, hℓ]; linear_combination -e1
    rw [hy3]
    exact val_eq_of_mul_cubes (mul_ne_zero h4a h4a) one_ne_zero h2a (v := 2 * a) (by ring)
  · -- impossible
    exfalso
    have hx1 := x_eq_zero_of h₁ e1
    have hx3 := x_eq_zero_of h₃ e3
    apply ha
    have : (2 : M) * a = 0 := by
      rw [hx1, hx3] at hy₃; linear_combination e3 + e1 - hy₃
    exact (mul_eq_zero.1 this).resolve_left h2
  · -- `P = T'`
    have hx1 := x_eq_zero_of h₁ e1
    have hx2 : x₂ ≠ 0 := by
      intro hx2
      apply hxy
      refine ⟨by rw [hx1, hx2], ?_⟩
      have : (y₂ - a) * (y₂ + a) = 0 := by rw [hx2] at h₂; linear_combination h₂
      have hy2 : y₂ = a := sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right e2)
      linear_combination e1 + hy2
    have key : (y₂ - a) * (y₃ + a) = -4 * a ^ 2 := by
      have : (2 * a) * ((y₂ - a) * (y₃ + a)) = (2 * a) * (-4 * a ^ 2) := by
        rw [hx1] at hI'
        have hy1 : y₁ = -a := by linear_combination e1
        rw [hy1] at hI'
        linear_combination hI'
      exact mul_left_cancel₀ h2a this
    rw [kv_of_eq e1, kv_of_ne e2, kv_of_ne e3, ← val_mul h4a e2]
    exact val_eq_of_mul_cubes (mul_ne_zero h4a e2) (neg_ne_zero.2 one_ne_zero) e3 (v := x₂)
      (by linear_combination (y₃ + a) * h₂ - (y₂ + a) * key)
  · -- impossible: `Q = T'`, `P + Q = T'`
    exfalso
    have hx2 := x_eq_zero_of h₂ e2
    have hx3 := x_eq_zero_of h₃ e3
    apply ha
    have hν : y₁ - ℓ * x₁ = -a := by rw [hx2] at hy₂; linear_combination -hy₂ + e2
    have : (2 : M) * a = 0 := by
      rw [hx3] at hy₃; linear_combination e3 - hy₃ + hν
    exact (mul_eq_zero.1 this).resolve_left h2
  · -- `Q = T'`
    have hx2 := x_eq_zero_of h₂ e2
    have hν : y₁ - ℓ * x₁ = -a := by rw [hx2] at hy₂; linear_combination -hy₂ + e2
    have hx1 : x₁ ≠ 0 := by
      intro hx1
      apply hxy
      refine ⟨by rw [hx1, hx2], ?_⟩
      have : (y₁ - a) * (y₁ + a) = 0 := by rw [hx1] at h₁; linear_combination h₁
      have hy1 : y₁ = a := sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right e1)
      linear_combination hy1 + e2
    have key : (y₁ - a) * (y₃ + a) = -4 * a ^ 2 := by
      have : (2 * a) * ((y₁ - a) * (y₃ + a)) = (2 * a) * (-4 * a ^ 2) := by
        have hy2 : y₂ = -a := by linear_combination e2
        rw [hy2, hν] at hI'
        linear_combination hI'
      exact mul_left_cancel₀ h2a this
    rw [kv_of_ne e1, kv_of_eq e2, kv_of_ne e3, ← val_mul e1 h4a]
    exact val_eq_of_mul_cubes (mul_ne_zero e1 h4a) (neg_ne_zero.2 one_ne_zero) e3 (v := x₁)
      (by linear_combination (y₃ + a) * h₁ - (y₁ + a) * key)
  · -- `P + Q = T'`
    rw [kv_of_ne e1, kv_of_ne e2, kv_of_eq e3, ← val_mul e1 e2]
    have hy3 : y₃ = -a := by linear_combination e3
    rw [hy3] at hI
    exact val_eq_of_mul_cubes (mul_ne_zero e1 e2) h2a h4a
      (v := y₁ - ℓ * x₁ + a) (by linear_combination (4 * a ^ 2) * hI)
  · -- generic
    rw [kv_of_ne e1, kv_of_ne e2, kv_of_ne e3, ← val_mul e1 e2]
    by_cases hx3 : x₃ = 0
    · have hy3 : y₃ = a := by
        have : (y₃ - a) * (y₃ + a) = 0 := by rw [hx3] at h₃; linear_combination h₃
        exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right e3)
      have hν3 : (y₁ - ℓ * x₁ + a) ^ 3 = 0 := by rw [← hI, hy3]; ring
      have hν : y₁ - ℓ * x₁ + a = 0 := pow_eq_zero_iff (by norm_num) |>.1 hν3
      have hsq : ℓ ^ 2 = x₁ + x₂ := by rw [hx3] at hx₃; linear_combination -hx₃
      have hx12 : x₁ * x₂ = 2 * ℓ * a := by
        linear_combination -hB - (x₁ + x₂) * hsq - 2 * ℓ * hν
      have hℓ0 : ℓ ≠ 0 := by
        intro hℓ0; apply e1; linear_combination hν + x₁ * hℓ0
      rw [hy3, show a + a = 2 * a by ring]
      exact val_eq_of_mul_cubes (mul_ne_zero e1 e2) one_ne_zero h2a (v := ℓ)
        (by linear_combination (y₁ + a) * hy₂ + ℓ ^ 2 * hx12 + (ℓ * x₂ + y₁ + a) * hν)
    · exact val_eq_of_mul_cubes (mul_ne_zero e1 e2) (neg_ne_zero.2 hx3) e3
        (v := y₁ - ℓ * x₁ + a) (by linear_combination (a + y₃) * hI + (y₁ + a) * (y₂ + a) * h₃)

theorem eq_of_nonsing {a x y : M} (ha : a ≠ 0) (h : (curveE a).Nonsingular x y) :
    y ^ 2 = x ^ 3 + a ^ 2 := (R2A.nonsingular_iff ha x y).1 h

/-- **Additivity of the Kummer map.** -/
theorem kum_add {a : M} (ha : a ≠ 0) (P Q : (curveE a).Point) :
    kum a (P + Q) = kum a P * kum a Q := by
  have h4a : (4 : M) * a ^ 2 ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero 2 ha)
  have h2a : (2 : M) * a ≠ 0 := mul_ne_zero two_ne_zero ha
  cases P with
  | zero => show kum a (0 + Q) = 1 * kum a Q; rw [zero_add]; exact (one_mul (kum a Q)).symm
  | some x₁ y₁ hP =>
    cases Q with
    | zero =>
      show kum a (.some x₁ y₁ hP + 0) = kum a (.some x₁ y₁ hP) * 1
      rw [add_zero]; exact (mul_one (kum a (.some x₁ y₁ hP))).symm
    | some x₂ y₂ hQ =>
      have h₁ := eq_of_nonsing ha hP
      have h₂ := eq_of_nonsing ha hQ
      have hneg : (curveE a).negY x₂ y₂ = -y₂ := by simp [negY]
      by_cases hxy : x₁ = x₂ ∧ y₁ = (curveE a).negY x₂ y₂
      · rw [Point.add_of_Y_eq hxy.1 hxy.2]
        show (1 : CubeCl M) = kv a y₁ * kv a y₂
        obtain ⟨hx, hy⟩ := hxy
        rw [hneg] at hy
        subst hx
        by_cases e1 : y₁ + a = 0
        · have e2 : y₂ + a ≠ 0 := by
            intro e2; apply h2a; linear_combination e1 + e2 - hy
          have hy2 : y₂ + a = 2 * a := by linear_combination -e1 + hy
          rw [kv_of_eq e1, kv_of_ne e2, hy2, ← val_mul h4a h2a, ← val_one]
          exact val_eq_of_mul_cubes one_ne_zero h2a (mul_ne_zero h4a h2a) (v := 1) (by ring)
        · by_cases e2 : y₂ + a = 0
          · have hy1 : y₁ + a = 2 * a := by linear_combination -e2 + hy
            rw [kv_of_ne e1, kv_of_eq e2, hy1, ← val_mul h2a h4a, ← val_one]
            exact val_eq_of_mul_cubes one_ne_zero h2a (mul_ne_zero h2a h4a) (v := 1) (by ring)
          · have hx0 : x₁ ≠ 0 := by
              intro hx0
              have : (y₁ - a) * (y₁ + a) = 0 := by rw [hx0] at h₁; linear_combination h₁
              have hy1 : y₁ = a := sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right e1)
              apply e2; linear_combination hy - hy1
            rw [kv_of_ne e1, kv_of_ne e2, ← val_mul e1 e2, ← val_one]
            exact val_eq_of_mul_cubes one_ne_zero (neg_ne_zero.2 hx0) (mul_ne_zero e1 e2)
              (v := 1) (by linear_combination h₁ - (y₁ + a) * hy)
      · rw [Point.add_some hxy]
        obtain ⟨hy₂, hB⟩ := slope_facts h₁ h₂ hxy
        have h₃ := eq_of_nonsing ha (nonsingular_add hP hQ hxy)
        show kv a _ = kv a y₁ * kv a y₂
        symm
        refine kv_add ha h₁ h₂ h₃ (by rwa [hneg] at hxy) hy₂ hB ?_ ?_
        · simp only [addX, R2A.curveE_a₁, R2A.curveE_a₂]; ring
        · simp only [addY, negY, negAddY, addX, R2A.curveE_a₁, R2A.curveE_a₂, R2A.curveE_a₃]; ring

/-- The Kummer map as an additive homomorphism `E_a(M) → M^×/M^{×3}` (written additively). -/
noncomputable def kumHom {a : M} (ha : a ≠ 0) : (curveE a).Point →+ Additive (CubeCl M) where
  toFun P := Additive.ofMul (kum a P)
  map_zero' := rfl
  map_add' P Q := by rw [kum_add ha]; rfl

theorem kum_sigma {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) (P : (curveE a).Point) :
    kum a (R2A.sigma hω ha P) = kum a P := by
  cases P with
  | zero => show kum a (R2A.sigma hω ha 0) = kum a 0; rw [map_zero]
  | some x y h => rw [R2A.sigma_some]; rfl

/-- **`kum` kills `πE_a(M)`**: `π = 1 − [ω]` and `kum ∘ [ω] = kum`. -/
theorem kumHom_pi {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) (P : (curveE a).Point) :
    kumHom ha (R4C.piHom (R2A.sigma hω ha) P) = 0 := by
  simp only [R4C.piHom, AddMonoidHom.sub_apply, AddMonoidHom.id_apply, map_sub]
  show Additive.ofMul (kum a P) - Additive.ofMul (kum a (R2A.sigma hω ha P)) = 0
  rw [kum_sigma]; exact sub_self _

theorem kumHom_some {a : M} (ha : a ≠ 0) {x y : M} (h : (curveE a).Nonsingular x y)
    (hy : y + a ≠ 0) : kumHom ha (.some x y h) = Additive.ofMul (val (y + a)) := by
  show Additive.ofMul (kv a y) = _
  rw [kv_of_ne hy]

end Kummer

end R7C
end H10NumberFields

#print axioms H10NumberFields.R7C.kv_add
#print axioms H10NumberFields.R7C.kum_add
#print axioms H10NumberFields.R7C.kumHom_pi
