import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace CompleteTensor

theorem recentered_entry {K : Type*} [Field K] (h : (2 : K) ≠ 0)
    (s x y : K) :
    s - x - y = -((2 * x - s) + (2 * y - s)) / 2 := by
  field_simp
  ring

theorem characteristic_two_bias {K : Type*} [Field K] (r b : K) :
    r ^ 3 + (r * b) * (1 - r ^ 2) + (1 - r) * b =
      r ^ 3 + (1 - r ^ 3) * b := by
  ring

theorem even_matching_count_step (n m : ℕ) (hm : m % 2 = 1) :
    ((2 * n + 1) * m) % 2 = 1 := by
  rw [Nat.mul_mod, hm]
  omega

#print axioms recentered_entry
#print axioms characteristic_two_bias
#print axioms even_matching_count_step

end CompleteTensor
