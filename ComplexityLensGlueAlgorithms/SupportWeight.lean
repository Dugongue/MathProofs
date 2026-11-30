import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card

namespace ComplexityLensGlueAlgorithms

/-! A nonzero class in each four-coordinate block costs at least two. -/

theorem supportWeightLowerBound
    {I : Type*} [DecidableEq I] (a b : Finset I) (w : I → ℕ)
    (h : ∀ i ∈ a ∪ b, 2 ≤ w i) :
    2 * max a.card b.card ≤ (a ∪ b).sum w := by
  have ha : a.card ≤ (a ∪ b).card :=
    Finset.card_le_card (by
      intro i hi
      exact Finset.mem_union.mpr (Or.inl hi))
  have hb : b.card ≤ (a ∪ b).card :=
    Finset.card_le_card (by
      intro i hi
      exact Finset.mem_union.mpr (Or.inr hi))
  calc
    2 * max a.card b.card ≤ 2 * (a ∪ b).card :=
      Nat.mul_le_mul_left 2 (max_le ha hb)
    _ = (a ∪ b).sum (fun _ => (2 : ℕ)) := by
      simp [Nat.mul_comm]
    _ ≤ (a ∪ b).sum w := Finset.sum_le_sum h

end ComplexityLensGlueAlgorithms
