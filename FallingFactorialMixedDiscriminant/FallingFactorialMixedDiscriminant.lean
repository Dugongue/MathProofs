import PaperLib.LinearAlgebra.Determinant.TonneBinomial
import PaperLib.Geometry.Convex.MixedVolume.MixedDiscriminant

/-! Mixed discriminants under two independent falling-factorial evaluation maps.
The determinant evaluation and mixed-discriminant covariance are from PaperLib. -/

open scoped BigOperators Matrix

namespace FallingFactorialMixedDiscriminant

variable {n : ℕ}

noncomputable def evaluation (x : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j ↦ (descPochhammer ℝ (j.val + 1)).eval (x i)

def weight (x : Fin n → ℝ) : ℝ :=
  (∏ i, x i) * ∏ i : Fin n, ∏ j ∈ Finset.Ioi i, (x j - x i)

def degenerate (x : Fin n → ℝ) : Prop :=
  (∃ i, x i = 0) ∨ ∃ i j, i < j ∧ x j = x i

theorem weight_eq_zero_iff (x : Fin n → ℝ) : weight x = 0 ↔ degenerate x := by
  simp [weight, degenerate, Finset.prod_eq_zero_iff, sub_eq_zero]

theorem transfer (x y : Fin n → ℝ) (A : Fin n → Matrix (Fin n) (Fin n) ℝ) :
    Matrix.mixedDiscriminant (fun i ↦ evaluation x * A i * (evaluation y)ᵀ) =
      weight x * weight y * Matrix.mixedDiscriminant A := by
  simp only [Matrix.mixedDiscriminant_mul_left_right, Matrix.det_transpose, evaluation,
    Matrix.det_descPochhammer_succ_eval, weight]

theorem annihilates_all_iff (x y : Fin n → ℝ) :
    (∀ A : Fin n → Matrix (Fin n) (Fin n) ℝ,
      Matrix.mixedDiscriminant (fun i ↦ evaluation x * A i * (evaluation y)ᵀ) = 0) ↔
      degenerate x ∨ degenerate y := by
  constructor
  · intro h
    have hz := h (fun _ ↦ 1)
    rw [transfer, Matrix.mixedDiscriminant_one, mul_one, mul_eq_zero] at hz
    exact hz.imp (weight_eq_zero_iff x).mp (weight_eq_zero_iff y).mp
  · intro h A
    rw [transfer]
    rcases h with hx | hy
    · simp [(weight_eq_zero_iff x).mpr hx]
    · simp [(weight_eq_zero_iff y).mpr hy]

end FallingFactorialMixedDiscriminant
