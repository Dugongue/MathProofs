import Mathlib.Algebra.Order.Ring.Nat

namespace WeightedKernelCharts

theorem rowPriority (weight row₁ row₂ col₁ col₂ : ℕ)
    (hrow : row₁ < row₂) (hcol : col₁ < weight) :
    weight * row₁ + col₁ < weight * row₂ + col₂ := by
  calc
    weight * row₁ + col₁ < weight * row₁ + weight :=
      Nat.add_lt_add_left hcol _
    _ = weight * (row₁ + 1) := by rw [Nat.mul_add, Nat.mul_one]
    _ ≤ weight * row₂ := Nat.mul_le_mul_left weight hrow
    _ ≤ weight * row₂ + col₂ := Nat.le_add_right _ _

end WeightedKernelCharts
