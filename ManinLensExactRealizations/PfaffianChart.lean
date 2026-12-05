import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace ManinExterior

/-- One coordinate of the exterior product of two vectors. -/
def wedgeCoord {R : Type*} [CommRing R] (u v : Fin 4 → R) (i j : Fin 4) : R :=
  u i * v j - u j * v i

/-- The six exterior coordinates of two four-vectors satisfy the Pfaffian relation. -/
theorem pfaffian_of_wedge {R : Type*} [CommRing R] (u v : Fin 4 → R) :
    wedgeCoord u v 0 1 * wedgeCoord u v 2 3 -
      wedgeCoord u v 0 2 * wedgeCoord u v 1 3 +
      wedgeCoord u v 0 3 * wedgeCoord u v 1 2 = 0 := by
  unfold wedgeCoord
  ring

/-- A unit chart on the Pfaffian quadric admits explicit exterior-product coordinates. -/
theorem pfaffian_iff_wedge_of_inverse {R : Type*} [CommRing R]
    (a b c d e f r : R) (ha : a * r = 1) :
    a * f - b * e + c * d = 0 ↔
      ∃ u v : Fin 4 → R,
        wedgeCoord u v 0 1 = a ∧ wedgeCoord u v 0 2 = b ∧ wedgeCoord u v 0 3 = c ∧
          wedgeCoord u v 1 2 = d ∧ wedgeCoord u v 1 3 = e ∧ wedgeCoord u v 2 3 = f := by
  constructor
  · intro hp
    refine ⟨![1, 0, -(r * d), -(r * e)], ![0, a, b, c], ?_, ?_, ?_, ?_, ?_, ?_⟩
    · change 1 * a - 0 * 0 = a
      ring
    · change 1 * b - (-(r * d)) * 0 = b
      ring
    · change 1 * c - (-(r * e)) * 0 = c
      ring
    · change 0 * b - (-(r * d)) * a = d
      linear_combination d * ha
    · change 0 * c - (-(r * e)) * a = e
      linear_combination e * ha
    · change (-(r * d)) * c - (-(r * e)) * b = f
      linear_combination -r * hp + f * ha
  · rintro ⟨u, v, h12, h13, h14, h23, h24, h34⟩
    rw [← h12, ← h13, ← h14, ← h23, ← h24, ← h34]
    exact pfaffian_of_wedge u v

end ManinExterior

#print axioms ManinExterior.pfaffian_of_wedge
#print axioms ManinExterior.pfaffian_iff_wedge_of_inverse
