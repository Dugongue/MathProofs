import Lean.Elab.Tactic.Omega
import Mathlib.Algebra.Order.Ring.Nat

namespace UnusualTransfers

theorem population_bound (groups level population : ℕ)
    (groups_pos : 1 ≤ groups) (level_pos : 1 ≤ level)
    (budget : groups * level ≤ population) :
    groups + level ≤ population + 1 := by
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le groups_pos
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le level_pos
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at budget
  omega

#print axioms population_bound

end UnusualTransfers
