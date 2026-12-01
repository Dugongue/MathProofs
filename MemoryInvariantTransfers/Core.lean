import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.Linarith

namespace SampledIdentifiability

theorem weighted_gap (p w δ s : ℝ) (hw : 0 ≤ w)
    (h : 1 ≤ |p| + w * δ) (hs : 2 * δ ≤ |s|) :
    (1 / 4 : ℝ) ≤ p ^ 2 + w ^ 2 * s ^ 2 := by
  by_cases hδ : w * δ ≤ 1 / 2
  · have hp : (1 / 2 : ℝ) ≤ |p| := by linarith
    have hp2 := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1 / 2) hp 2
    rw [sq_abs] at hp2
    nlinarith [sq_nonneg (w * s)]
  · have hmul := mul_le_mul_of_nonneg_left hs hw
    have hs1 : (1 : ℝ) ≤ w * |s| := by nlinarith
    have hs2 := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1) hs1 2
    rw [mul_pow, sq_abs] at hs2
    nlinarith [sq_nonneg p]

end SampledIdentifiability
