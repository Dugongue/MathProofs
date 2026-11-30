import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Finset.Card
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.LinearCombination

open scoped BigOperators

namespace CompletionPointCounts

/-- Sum the power-count correction over an arbitrary finite witness set. -/
theorem card_from_power_counts {ι : Type*} (s : Finset ι) (weight : ι → ℚ)
    (powers : Finset ℕ) (coeff : ℕ → ℚ)
    (hvalue : ∀ x ∈ s, ∑ d ∈ powers, coeff d * weight x ^ d = 1) :
    (∑ d ∈ powers, coeff d * ∑ x ∈ s, weight x ^ d) = s.card := by
  classical
  calc
    _ = ∑ d ∈ powers, ∑ x ∈ s, coeff d * weight x ^ d := by
      exact Finset.sum_congr rfl (fun d _ => Finset.mul_sum _ _ _)
    _ = ∑ x ∈ s, ∑ d ∈ powers, coeff d * weight x ^ d := Finset.sum_comm
    _ = ∑ _x ∈ s, (1 : ℚ) := Finset.sum_congr rfl hvalue
    _ = s.card := by simp

/-- A known possible positive fiber size is a root of the product correction. -/
theorem product_correction (sizes : Finset ℚ) (w : ℚ) (hw : w ∈ sizes)
    (hne : w ≠ 0) : 1 - ∏ a ∈ sizes, (1 - w / a) = 1 := by
  have hz : (∏ a ∈ sizes, (1 - w / a)) = 0 := by
    apply Finset.prod_eq_zero hw
    simp [hne]
  rw [hz, sub_zero]

/-- Translate the original arithmetic gates without taking reciprocals of their wires. -/
theorem shifted_gate (K : Type*) [Field K] (x y z t : K) :
    ((x + t) + (y + t) = (z + t) + t ↔ x + y = z) ∧
    (((x + t) * (y + t) + t ^ 2 + t =
      t * (x + t) + t * (y + t) + (z + t)) ↔ x * y = z) := by
  constructor <;> constructor <;> intro h <;> linear_combination h

end CompletionPointCounts
