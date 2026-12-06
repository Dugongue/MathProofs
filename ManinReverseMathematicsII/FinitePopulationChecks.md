# Finite mass identities in Lean

These three theorems verify the finite arithmetic used in the stationary law constructions. The reverse-mathematical equivalences use the written proofs.

~~~lean
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ManinReverseMathematicsII

theorem tagged_partial_mass (n : ℕ) :
    (∑ i ∈ Finset.range n, (1 / 2 : ℝ) ^ (i + 1)) = 1 - (1 / 2 : ℝ) ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, pow_succ]
    ring

theorem intersection_mass_pos (massA massB massIntersection lowerBound : ℝ)
    (ha : lowerBound ≤ massA) (hb : 1 - lowerBound < massB)
    (hUnion : massA + massB - massIntersection ≤ 1) :
    0 < massIntersection := by
  linarith

theorem positive_finset_member {α : Type*} (s : Finset α) (weights : α → ℝ)
    (h : 0 < ∑ a ∈ s, weights a) : ∃ a ∈ s, 0 < weights a := by
  by_contra hne
  push Not at hne
  exact (not_lt_of_ge (Finset.sum_nonpos hne)) h

end ManinReverseMathematicsII
~~~
