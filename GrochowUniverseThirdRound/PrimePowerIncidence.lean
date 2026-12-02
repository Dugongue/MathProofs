import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Tactic.Ring

namespace PrimePowerIncidence

variable {R : Type*} [CommRing R] {p : ℕ} [Fact p.Prime] [CharP R p]

theorem active_factor (h z : R) (e : ℕ) :
    (h + z) ^ (p ^ e) = h ^ (p ^ e) + z ^ (p ^ e) :=
  add_pow_char_pow h z p e

theorem inactive_factor (h z : R) (e : ℕ) (hz : z ^ (p ^ e) = 0) :
    (h + z) ^ (p ^ e + 1) = h ^ (p ^ e + 1) + h ^ (p ^ e) * z := by
  rw [pow_succ, active_factor, hz, add_zero, mul_add, ← pow_succ]

theorem exponent_bound (q m v a b : ℕ) (hbudget : v + a < q * m)
    (hbase : q * b ≤ a) : v < q * (m - b) := by
  rw [Nat.mul_sub_left_distrib]
  omega

#print axioms active_factor
#print axioms inactive_factor
#print axioms exponent_bound

end PrimePowerIncidence
