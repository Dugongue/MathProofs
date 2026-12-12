/-
Ported (2026-12-11) from Deicyde/diophantine-z-q, commit
f81ade8be515a0864bab15aacb80ffdbfd923d5d, file ZInQKernel/RouteK/Rank/Image.lean (excerpt:
the kernel of the complete 2-descent map; the `Sel2`/`Loc` parts, which need `Covering.lean`,
and the squarefree representatives are omitted), licensed under the Apache License 2.0
(http://www.apache.org/licenses/LICENSE-2.0). Adapted to Lean/Mathlib v4.36.
-/
import Mathproof.H10NumberFields.R7DZDelta

/-!
# Kernel of the complete 2-descent map over `ℚ`

`delta_eq_one_iff`: for `d : ℕ`, `d ≠ 0`, `δ_d(P) = 1` iff `P ∈ 2 C_d(ℚ)`.
-/

namespace ZInQ.RouteK.Rank

open WeierstrassCurve WeierstrassCurve.Affine ZInQ.Descent

/-- (From `RouteK/Selmer/Covering.lean` of the same commit.) -/
theorem isSquare_mul_sq_iff {K : Type*} [Field K] {u c : K} (hc : c ≠ 0) :
    IsSquare (u * c ^ 2) ↔ IsSquare u := by
  refine ⟨fun h => ?_, fun h => h.mul (IsSquare.sq c)⟩
  have := h.mul (IsSquare.sq c⁻¹)
  rwa [mul_assoc, ← mul_pow, mul_inv_cancel₀ hc, one_pow, mul_one] at this

/-- A squarefree integer that is a square in `ℚ` is `1` (from `Covering.lean`). -/
theorem eq_one_of_squarefree_of_isSquare {z : ℤ} (hz : Squarefree z) (h : IsSquare (z : ℚ)) :
    z = 1 := by
  obtain ⟨r, rfl⟩ := Rat.isSquare_intCast_iff.mp h
  rcases Int.isUnit_iff.mp (hz r dvd_rfl) with rfl | rfl <;> rfl

variable {d : ℕ}

theorem rat_two_ne_zero : (2 : ℚ) ≠ 0 := two_ne_zero

theorem rat_d_ne_zero (hd : d ≠ 0) : (d : ℚ) ≠ 0 := by exact_mod_cast hd

theorem not_isSquare_two_rat : ¬IsSquare (2 : ℚ) := by
  intro h
  have := eq_one_of_squarefree_of_isSquare (z := 2) (Int.prime_two.squarefree) (by exact_mod_cast h)
  exact absurd this (by norm_num)

/-- `δ_d(P) = 1` iff `P ∈ 2 C_d(ℚ)`. -/
theorem delta_eq_one_iff (hd : d ≠ 0) (P : (shortCurve (-(d : ℚ) ^ 2)).toAffine.Point) :
    delta (d : ℚ) P = 1 ↔ ∃ Q, 2 • Q = P := by
  have hd' : (d : ℚ) ≠ 0 := rat_d_ne_zero hd
  have hdpos : (0 : ℚ) < d := by positivity
  constructor
  swap
  · rintro ⟨Q, rfl⟩; exact delta_two_nsmul rat_two_ne_zero hd' Q
  intro h1
  rcases P with _ | ⟨x, y, h⟩
  · exact ⟨0, by simp; rfl⟩
  have hf := congrArg Prod.fst h1
  have hs := congrArg Prod.snd h1
  simp only [delta, Prod.fst_one, Prod.snd_one, kummerAt_some] at hf hs
  have heq : y ^ 2 = x * (x - d) * (x + d) := by
    have := (shortCurve_equation_iff _ x y).mp h.1; rw [this]; ring
  by_cases hx0 : x = 0
  · exfalso
    simp only [hx0, ↓reduceIte] at hf
    rw [show (3 : ℚ) * 0 ^ 2 + -(d : ℚ) ^ 2 = -(d : ℚ) ^ 2 by ring,
      sqc_eq_one_iff (delta_b_ne_zero hd')] at hf
    have := hf.nonneg
    nlinarith
  by_cases hx1 : x = d
  · exfalso
    simp only [hx1, ↓reduceIte] at hs
    rw [show (3 : ℚ) * (d : ℚ) ^ 2 + -(d : ℚ) ^ 2 = 2 * (d : ℚ) ^ 2 by ring,
      sqc_eq_one_iff (by positivity), isSquare_mul_sq_iff hd'] at hs
    exact not_isSquare_two_rat hs
  simp only [hx0, ↓reduceIte, sub_zero] at hf
  simp only [hx1, ↓reduceIte] at hs
  have hxd : x - d ≠ 0 := sub_ne_zero.mpr hx1
  obtain ⟨r₁, hr₁⟩ := (sqc_eq_one_iff hx0).mp hf
  obtain ⟨r₂, hr₂⟩ := (sqc_eq_one_iff hxd).mp hs
  by_cases hx2 : x + d = 0
  · exfalso
    have : x = -d := by linear_combination hx2
    have := (show IsSquare x from ⟨r₁, hr₁⟩).nonneg
    linarith
  have hr0 : r₁ * r₂ ≠ 0 := by
    intro h0
    apply mul_ne_zero hx0 hxd
    linear_combination (x - d) * hr₁ + r₁ * r₁ * hr₂ + (r₁ * r₂) * h0
  exact exists_two_nsmul_eq_of_squares rat_two_ne_zero hd' h (r₃ := y / (r₁ * r₂))
    (by rw [hr₁]; ring) (by rw [hr₂]; ring) (by
      rw [div_pow, eq_div_iff (pow_ne_zero 2 hr0), heq]
      linear_combination (-(x + d) * (x - d)) * hr₁ - ((x + d) * r₁ * r₁) * hr₂)

end ZInQ.RouteK.Rank
