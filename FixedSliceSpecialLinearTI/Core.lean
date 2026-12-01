import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace FixedSliceSpecialLinear

theorem traceRanksDetermineCounts {ι : Type*} (s : Finset ι) (a b : ι → ℚ)
    (h : 2 * (∑ i ∈ s, a i * b i) = (∑ i ∈ s, a i ^ 2) + (∑ i ∈ s, b i ^ 2)) :
    ∀ i ∈ s, a i = b i := by
  have hexpand : (∑ i ∈ s, (a i - b i) ^ 2) =
      (∑ i ∈ s, a i ^ 2) + (∑ i ∈ s, b i ^ 2) - 2 * (∑ i ∈ s, a i * b i) := by
    calc
      (∑ i ∈ s, (a i - b i) ^ 2) =
          ∑ i ∈ s, (a i ^ 2 + b i ^ 2 - 2 * (a i * b i)) := by
            apply Finset.sum_congr rfl
            intro i _
            ring
      _ = _ := by rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.mul_sum]
  have hzero : (∑ i ∈ s, (a i - b i) ^ 2) = 0 := by rw [hexpand, h, sub_self]
  intro i hi
  have hsquare :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun j _ ↦ sq_nonneg (a j - b j))).mp hzero i hi
  have hproduct : (a i - b i) * (a i - b i) = 0 := by simpa [pow_two] using hsquare
  exact sub_eq_zero.mp ((mul_eq_zero.mp hproduct).elim id id)

theorem consecutivePowersDetectOne {G : Type*} [Monoid G] (z : G) (d : ℕ)
    (h₁ : z ^ d = 1) (h₂ : z ^ (d + 1) = 1) : z = 1 := by
  simpa [pow_succ, h₁] using h₂

end FixedSliceSpecialLinear
