import Mathlib.Algebra.CharP.Defs
import Mathlib.Tactic.Ring

namespace CofactorIncidence

variable {R : Type*} [CommRing R] [CharP R 3]

theorem active_factor (h z : R) : (h + z) ^ 3 = h ^ 3 + z ^ 3 := by
  calc
    (h + z) ^ 3 = h ^ 3 + z ^ 3 + 3 * (h ^ 2 * z + h * z ^ 2) := by ring
    _ = h ^ 3 + z ^ 3 := by simp [show (3 : R) = 0 from CharP.cast_eq_zero R 3]

theorem inactive_factor (h z : R) (hz : z ^ 3 = 0) :
    (h + z) ^ 4 = h ^ 4 + h ^ 3 * z := by
  calc
    (h + z) ^ 4 = (h + z) ^ 3 * (h + z) := by ring
    _ = h ^ 3 * (h + z) := by rw [active_factor, hz, add_zero]
    _ = h ^ 4 + h ^ 3 * z := by ring

theorem exponent_bound (m v a b : Nat) (hbudget : v + a < 3 * m)
    (hbase : 3 * b ≤ a) : v < 3 * (m - b) := by
  omega

#print axioms active_factor
#print axioms inactive_factor
#print axioms exponent_bound

end CofactorIncidence
