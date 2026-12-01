import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Tactic.Ring

namespace OverallCrossover

theorem additive_frobenius_power {R : Type*} [CommRing R] {p : ℕ}
    [ExpChar R p] (x : R) (a m : ℕ) :
    (1 + x) ^ (p ^ a * m) = (1 + x ^ (p ^ a)) ^ m := by
  rw [pow_mul, add_pow_expChar_pow, one_pow]

theorem subtractive_frobenius_power {R : Type*} [CommRing R] {p : ℕ}
    [ExpChar R p] (x : R) (a m : ℕ) :
    1 - x ^ (p ^ a * m) = (1 - x ^ m) ^ (p ^ a) := by
  rw [sub_pow_expChar_pow, one_pow, ← pow_mul, Nat.mul_comm m]

theorem matrix_factorization_step {R : Type*} [CommRing R]
    (a b g h f : R) (hab : a * b = f) :
    a * b + g * h = f + g * h ∧
      a * (-g) + g * a = 0 ∧
      (-h) * b + b * h = 0 ∧
      (-h) * (-g) + b * a = f + g * h := by
  refine ⟨by rw [hab], by ring, by ring, ?_⟩
  calc
    (-h) * (-g) + b * a = a * b + g * h := by ring
    _ = f + g * h := by rw [hab]

#print axioms additive_frobenius_power
#print axioms subtractive_frobenius_power
#print axioms matrix_factorization_step

end OverallCrossover
