import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Data.Rat.Lemmas

open scoped BigOperators

namespace DenseSignedTensor

theorem zeroFiberMomentBound {ι : Type*} (s : Finset ι) (w : ι → ℚ) (μ : ℚ) :
    ((s.filter fun i ↦ w i = 0).card : ℚ) * μ ^ 2 ≤ ∑ i ∈ s, (w i - μ) ^ 2 := by
  have hzero :
      (∑ i ∈ s.filter (fun j ↦ w j = 0), (w i - μ) ^ 2) =
        ((s.filter fun i ↦ w i = 0).card : ℚ) * μ ^ 2 := by
    calc
      (∑ i ∈ s.filter (fun j ↦ w j = 0), (w i - μ) ^ 2) =
          ∑ _i ∈ s.filter (fun j ↦ w j = 0), μ ^ 2 := by
            apply Finset.sum_congr rfl
            intro i h
            rw [(Finset.mem_filter.mp h).2, zero_sub, neg_sq]
      _ = _ := by simp [nsmul_eq_mul]
  rw [← hzero]
  exact Finset.sum_le_sum_of_subset_of_nonneg
    (Finset.filter_subset _ _) (fun i _ _ ↦ sq_nonneg (w i - μ))

end DenseSignedTensor
