import Mathlib.Data.Nat.Choose.Sum

open scoped BigOperators

namespace RamanujanGrochowTransfer

theorem binomial_error_sum (m j : Nat) :
    ∑ i ∈ Finset.range (m - j + 1), (j + i).choose j * m.choose (j + i) =
      m.choose j * 2 ^ (m - j) := by
  calc
    _ = ∑ i ∈ Finset.range (m - j + 1), m.choose j * (m - j).choose i := by
      apply Finset.sum_congr rfl
      intro i _
      have h : j ≤ j + i := Nat.le_add_right j i
      calc
        _ = m.choose (j + i) * (j + i).choose j := Nat.mul_comm _ _
        _ = m.choose j * (m - j).choose (j + i - j) := Nat.choose_mul h
        _ = m.choose j * (m - j).choose i := by rw [Nat.add_sub_cancel_left]
    _ = _ := by rw [← Finset.mul_sum, Nat.sum_range_choose]

end RamanujanGrochowTransfer
