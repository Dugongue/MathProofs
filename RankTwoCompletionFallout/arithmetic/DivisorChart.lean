import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

theorem rankTwoDivisorChart {R : Type*} [CommRing R] (A b d x y : R) :
    (A * x + b) * (A * y + d) = A * (x * (d + A * y) + b * y) + b * d := by
  ring

theorem rankTwoDivisorChartIff (A b d h x y : ℤ) (hA : A ≠ 0) :
    x * (d + A * y) + b * y = h ↔ (A * x + b) * (A * y + d) = A * h + b * d := by
  rw [rankTwoDivisorChart]
  constructor
  · intro h₁
    rw [h₁]
  · intro h₂
    have h₃ : A * (x * (d + A * y) + b * y - h) = 0 := by
      linear_combination h₂
    exact sub_eq_zero.mp ((mul_eq_zero.mp h₃).resolve_left hA)
