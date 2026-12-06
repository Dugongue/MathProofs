import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace FourthMomentGaussianMixtures

theorem eliminatedFourth {R : Type*} [CommRing R] (p h l d : R)
    (hrel : h ^ 2 = 1 - 4 * p) :
    3 * p * ((1 - 6 * p) * l ^ 4 + 6 * h * l ^ 2 * d + 3 * d ^ 2) =
      p * (h * l ^ 2 + 3 * d) ^ 2 +
      4 * h * l ^ 2 * p * (h * l ^ 2 + 3 * d) - 2 * p * (1 - p) * l ^ 4 := by
  linear_combination (-5 * p * l ^ 4) * hrel

theorem quarticRelation {F : Type*} [Field F] [CharZero F] (p h t : F)
    (hp : p ≠ 0) (ht : t ≠ 0) (hrel : h ^ 2 = 1 - 4 * p) :
    let a := 1 / (3 * p * t ^ 2)
    let b := 4 * h * t / 3
    let c := -(2 / 3) * p * (1 - p) * t ^ 4
    72 * a ^ 2 * c + 9 * a * b ^ 2 + 16 = 0 := by
  dsimp only
  calc
    _ = 16 * (h ^ 2 - 1 + 4 * p) / (3 * p) := by
      field_simp [hp, ht]
      ring
    _ = 0 := by rw [hrel]; ring

theorem centeredFourth {R : Type*} [CommRing R] (a l : R) :
    3 * a ^ 2 + 6 * a * l ^ 2 + l ^ 4 = 3 * (a + l ^ 2) ^ 2 - 2 * l ^ 4 := by
  ring

#print axioms eliminatedFourth
#print axioms quarticRelation
#print axioms centeredFourth

end FourthMomentGaussianMixtures