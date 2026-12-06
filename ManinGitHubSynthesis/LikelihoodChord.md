# A finite likelihood-ratio inequality in Lean

The finite chord inequality and a fresh bridge to its exact statement passed Lean with the standard axioms. The continuous, clipping, and minimax theorems have separate written proofs.

~~~lean
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators

theorem likelihood_chord {I : Type*} [Fintype I] (p q : I → ℝ) (lo hi : ℝ)
    (hlo : lo ≤ 1) (hhi : 1 ≤ hi) (hp : ∑ i, p i = 1) (hq : ∑ i, q i = 1)
    (hmin : ∀ i, lo * q i ≤ p i) (hmax : ∀ i, p i ≤ hi * q i) :
    (hi - lo) * (∑ i, |p i - q i|) ≤ 2 * (hi - 1) * (1 - lo) := by
  classical
  have hchord (i : I) :
      (hi - lo) * |p i - q i| ≤
        (hi * q i - p i) * (1 - lo) + (p i - lo * q i) * (hi - 1) := by
    by_cases h : q i ≤ p i
    · rw [abs_of_nonneg (sub_nonneg.mpr h)]
      have ht := mul_nonneg (sub_nonneg.mpr (hmax i)) (sub_nonneg.mpr hlo)
      apply sub_nonneg.mp
      rw [show
        (hi * q i - p i) * (1 - lo) + (p i - lo * q i) * (hi - 1) -
          (hi - lo) * (p i - q i) = 2 * ((hi * q i - p i) * (1 - lo)) by ring]
      exact mul_nonneg (by norm_num) ht
    · rw [abs_of_neg (sub_neg.mpr (lt_of_not_ge h))]
      have ht := mul_nonneg (sub_nonneg.mpr (hmin i)) (sub_nonneg.mpr hhi)
      apply sub_nonneg.mp
      rw [show
        (hi * q i - p i) * (1 - lo) + (p i - lo * q i) * (hi - 1) -
          (hi - lo) * (-(p i - q i)) = 2 * ((p i - lo * q i) * (hi - 1)) by ring]
      exact mul_nonneg (by norm_num) ht
  calc
    (hi - lo) * (∑ i, |p i - q i|) = ∑ i, (hi - lo) * |p i - q i| :=
      Finset.mul_sum _ _ _
    _ ≤ ∑ i, ((hi * q i - p i) * (1 - lo) + (p i - lo * q i) * (hi - 1)) :=
      Finset.sum_le_sum fun i _ => hchord i
    _ = 2 * (hi - 1) * (1 - lo) := by
      rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul,
        Finset.sum_sub_distrib, Finset.sum_sub_distrib,
        ← Finset.mul_sum, ← Finset.mul_sum, hp, hq]
      ring
~~~
