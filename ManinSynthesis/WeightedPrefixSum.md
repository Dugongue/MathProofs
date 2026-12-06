# The finite weighted prefix sum in Lean

This identity organizes the geometric weights in the branch-cost calculation. The theorem and a fresh bridge to its frozen statement passed Lean with only propositional extensionality, classical choice and quotient soundness. The entropy bounds and computational classifications have separate written proofs.

~~~lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

theorem weighted_prefix_sum (a : ℝ) (f : ℕ → ℝ) (N : ℕ) :
    (∑ n ∈ Finset.range N, a ^ n * (∑ i ∈ Finset.range n, f i)) * (1 - a) =
      ∑ i ∈ Finset.range N, f i * (a ^ (i + 1) - a ^ N) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, add_mul, ih, Finset.sum_range_succ]
    simp only [Nat.succ_eq_add_one, sub_self, mul_zero, add_zero]
    calc
      (∑ i ∈ Finset.range N, f i * (a ^ (i + 1) - a ^ N)) +
          a ^ N * (∑ i ∈ Finset.range N, f i) * (1 - a) =
          (∑ i ∈ Finset.range N, f i * (a ^ (i + 1) - a ^ N)) +
            (∑ i ∈ Finset.range N, f i * (a ^ N * (1 - a))) := by
        rw [← Finset.sum_mul]
        ring
      _ = _ := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl ?_
        intro i _
        rw [pow_succ a N]
        ring
~~~
