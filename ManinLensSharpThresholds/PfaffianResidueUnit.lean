import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace ManinLocalization

/-- One coordinate of the exterior product of two four-vectors. -/
def wedgeCoord {R : Type*} [CommRing R] (u v : Fin 4 → R) (i j : Fin 4) : R :=
  u i * v j - u j * v i

/-- The exterior coordinates of two four-vectors satisfy the Pfaffian relation. -/
theorem pfaffian_of_wedge {R : Type*} [CommRing R] (u v : Fin 4 → R) :
    wedgeCoord u v 0 1 * wedgeCoord u v 2 3 -
      wedgeCoord u v 0 2 * wedgeCoord u v 1 3 +
      wedgeCoord u v 0 3 * wedgeCoord u v 1 2 = 0 := by
  unfold wedgeCoord
  ring

/-- The four specified exterior coordinates realize an affine progression of units. -/
theorem exterior_target_iff_affine_unit {R : Type*} [CommRing R] (M a : R) :
    (∃ u v : Fin 4 → R,
      wedgeCoord u v 0 1 = 1 ∧ wedgeCoord u v 0 3 = 0 ∧ wedgeCoord u v 2 3 = 1 ∧
        wedgeCoord u v 0 2 - M * wedgeCoord u v 1 2 = a) ↔
    ∃ z y : R, (a + M * z) * y = 1 := by
  constructor
  · rintro ⟨u, v, h12, h14, h34, hlin⟩
    refine ⟨wedgeCoord u v 1 2, wedgeCoord u v 1 3, ?_⟩
    have h13 : wedgeCoord u v 0 2 = a + M * wedgeCoord u v 1 2 := by
      linear_combination hlin
    have hp := pfaffian_of_wedge u v
    rw [h12, h14, h34, h13] at hp
    linear_combination -hp
  · rintro ⟨z, y, hxy⟩
    refine ⟨![1, 0, -z, -y], ![0, 1, a + M * z, 0], ?_, ?_, ?_, ?_⟩
    · change 1 * 1 - 0 * 0 = 1
      ring
    · change 1 * 0 - (-y) * 0 = 0
      ring
    · change (-z) * 0 - (-y) * (a + M * z) = 1
      linear_combination hxy
    · change (1 * (a + M * z) - (-z) * 0) - M * (0 * (a + M * z) - (-z) * 1) = a
      ring

end ManinLocalization

#print axioms ManinLocalization.exterior_target_iff_affine_unit
