import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace MomentRounding

variable {I : Type*} [Fintype I]

/-- Squared distance to the nearest two-level spectrum from three moments. -/
theorem rounding_error (x : I → ℝ) (a : ℝ) (hx : ∀ i, 0 ≤ x i) :
    a * (∑ i, (x i - if 2 * x i < a then 0 else a)^2) ≤
      2 * (∑ i, x i ^ 3) - 4 * a * (∑ i, x i ^ 2) + 2 * a^2 * (∑ i, x i) := by
  simp only [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  split
  · next h =>
      nlinarith [mul_nonneg (hx i) (mul_nonneg (sub_nonneg.mpr h.le)
        (show 0 ≤ 2*a - x i by linarith [hx i]))]
  · next h =>
      nlinarith [mul_nonneg (sub_nonneg.mpr (le_of_not_gt h)) (sq_nonneg (x i - a))]

/-- Cubic minorant and majorant for the upper half of the spectrum. -/
theorem threshold_bounds (t : ℝ) (ht : 0 ≤ t) :
    -6*t^3 + 77*t^2 - 196*t ≤ 343 * (if 7 ≤ 2*t then 1 else 0) ∧
    343 * (if 7 ≤ 2*t then 1 else 0) ≤ 2*t^3 - 35*t^2 + 196*t := by
  by_cases h : 7 ≤ 2*t
  · rw [if_pos h]
    constructor
    · nlinarith [mul_nonneg (sq_nonneg (t-7)) (show 0 ≤ 6*t+7 by linarith)]
    · nlinarith [mul_nonneg (sub_nonneg.mpr h) (sq_nonneg (t-7))]
  · rw [if_neg h]
    constructor
    · nlinarith [mul_nonneg ht (mul_nonneg (show 0 ≤ 7-2*t by linarith)
        (show 0 ≤ 28-3*t by linarith))]
    · nlinarith [mul_nonneg ht (sq_nonneg (t-7)), mul_nonneg ht (show 0 ≤ 14-t by linarith)]

/-- Trace 42 and one-sided moment errors recover exactly six large eigenvalues,
independently of the number of small eigenvalues. -/
theorem six_large (x : I → ℝ) (e d : ℝ) (he : 0 ≤ e) (hd : 0 ≤ d)
    (hx : ∀ i, 0 ≤ x i) (h₁ : ∑ i, x i = 42)
    (h₂ : 294 - e ≤ ∑ i, x i ^ 2) (h₃ : ∑ i, x i ^ 3 ≤ 2058 + d)
    (budget : 6*d + 77*e < 343) :
    (Finset.univ.filter (fun i => 7 ≤ 2*x i)).card = 6 := by
  have lo := Finset.sum_le_sum (s := Finset.univ) (fun i _ => (threshold_bounds (x i) (hx i)).1)
  have hi := Finset.sum_le_sum (s := Finset.univ) (fun i _ => (threshold_bounds (x i) (hx i)).2)
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
    ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_one] at lo hi
  apply le_antisymm
  · by_contra! h
    have h' : (7 : ℝ) ≤ ((Finset.univ.filter (fun i => 7 ≤ 2*x i)).card : ℝ) := by
      exact_mod_cast (show 7 ≤ _ from h)
    linarith
  · by_contra! h
    have h' : ((Finset.univ.filter (fun i => 7 ≤ 2*x i)).card : ℝ) < 6 := by exact_mod_cast h
    have h'' : ((Finset.univ.filter (fun i => 7 ≤ 2*x i)).card : ℝ) ≤ 5 := by
      exact_mod_cast (Nat.le_of_lt_succ h)
    linarith

end MomentRounding

#print axioms MomentRounding.rounding_error
#print axioms MomentRounding.threshold_bounds
#print axioms MomentRounding.six_large