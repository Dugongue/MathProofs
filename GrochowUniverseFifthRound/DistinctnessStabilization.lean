import Mathlib.Algebra.CharP.Defs
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

namespace StabilizedDistinctness

theorem square_zero_coordinates {R : Type*} [CommRing R] (a b z : R)
    (hz : z ^ 2 = 0) : (1 + a * z) * (1 + b * z) = 1 + (a + b) * z := by
  calc
    (1 + a * z) * (1 + b * z) = 1 + (a + b) * z + a * b * z ^ 2 := by ring
    _ = 1 + (a + b) * z := by simp [hz]

theorem factorial_coefficient_zero {R : Type*} [CommRing R] (p j : ℕ)
    [CharP R p] (hp : 0 < p) (h : p ≤ j) : ((j.factorial : ℕ) : R) = 0 := by
  exact (CharP.cast_eq_zero_iff R p _).2 (Nat.dvd_factorial hp h)

theorem incidence_dimension_bound (n m b c : ℕ) (hm : 1 ≤ m) (hc : 1 ≤ c)
    (h : b + c - 1 ≤ n) : n * (m - 1) + (c - 1) + b ≤ n * m := by
  rw [Nat.mul_sub_left_distrib, Nat.mul_one]
  have hn : n ≤ n * m := by
    simpa using Nat.mul_le_mul_left n hm
  omega

#print axioms square_zero_coordinates
#print axioms factorial_coefficient_zero
#print axioms incidence_dimension_bound

end StabilizedDistinctness
