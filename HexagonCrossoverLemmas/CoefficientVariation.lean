import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

open scoped BigOperators

theorem variation_mul_bound (n : ℕ) (w b : ℕ → ℝ) (W B : ℝ)
    (hw : ∀ k, |w (k + 1)| ≤ W) (hb : ∀ k, |b k| ≤ B) :
    (∑ k ∈ Finset.range n, |w (k + 1) * b (k + 1) - w k * b k|)
      ≤ W * (∑ k ∈ Finset.range n, |b (k + 1) - b k|)
        + B * (∑ k ∈ Finset.range n, |w (k + 1) - w k|) := by
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro k _
  have hsplit :
      w (k + 1) * b (k + 1) - w k * b k =
        w (k + 1) * (b (k + 1) - b k) + (w (k + 1) - w k) * b k := by ring
  rw [hsplit]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul, mul_comm |w (k + 1) - w k| |b k|]
  exact add_le_add (mul_le_mul_of_nonneg_right (hw k) (abs_nonneg _))
    (mul_le_mul_of_nonneg_right (hb k) (abs_nonneg _))
