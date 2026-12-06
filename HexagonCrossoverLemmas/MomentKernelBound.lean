import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

theorem permanentRatioKernelLower (x i : ℝ) (hi : 0 ≤ i) (hx : i + 2 < x) :
    2 * (i + 1) / (x * x) ≤ 2 * (i + 1) / ((x + i) * (x - i - 2)) := by
  have hx0 : 0 < x := by linarith
  have h1 : 0 < x + i := by linarith
  have h2 : 0 < x - i - 2 := by linarith
  have hb : (x + i) * (x - i - 2) ≤ x * x := by
    nlinarith [sq_nonneg i]
  rw [div_le_div_iff₀ (mul_pos hx0 hx0) (mul_pos h1 h2)]
  exact mul_le_mul_of_nonneg_left hb (by positivity)
