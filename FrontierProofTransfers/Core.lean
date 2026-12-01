import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace WordReconstruction

theorem geometric_numerator {R : Type*} [CommRing R] (z : R) (m n : ℕ) :
    (1 - z ^ n) * (∑ i ∈ Finset.range m, z ^ i) =
      (1 - z ^ m) * (∑ i ∈ Finset.range n, z ^ i) := by
  have split (a b : ℕ) :
      (∑ i ∈ Finset.range (a + b), z ^ i) =
        (∑ i ∈ Finset.range a, z ^ i) + z ^ a * (∑ i ∈ Finset.range b, z ^ i) := by
    rw [Finset.sum_range_add, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    rw [Nat.add_comm a i, pow_add, mul_comm]
  have hs := (split m n).symm.trans ((congrArg (fun j : ℕ ↦
    ∑ i ∈ Finset.range j, z ^ i) (Nat.add_comm m n)).trans (split n m))
  linear_combination hs

end WordReconstruction
