import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring

namespace CentroidRingOrientation

/-- The fourth-power gadget detects a chosen square class when negation
preserves square classes. -/
theorem square_iff_fourth_power_of_square_neg_one {K : Type*} [Field K]
    (i : K) (hi : i ^ 2 = -1) (x : K) :
    (∃ a : K, x = a ^ 2) ↔ ∃ a : K, x ^ 2 = a ^ 4 := by
  constructor
  · rintro ⟨a, rfl⟩
    exact ⟨a, by ring⟩
  · rintro ⟨a, ha⟩
    have hzero : (x - a ^ 2) * (x + a ^ 2) = 0 := by
      calc
        _ = x ^ 2 - a ^ 4 := by ring
        _ = 0 := sub_eq_zero.mpr ha
    rcases mul_eq_zero.mp hzero with hm | hp
    · exact ⟨a, sub_eq_zero.mp hm⟩
    · refine ⟨i * a, ?_⟩
      calc
        x = -(a ^ 2) := eq_neg_of_add_eq_zero_left hp
        _ = (i * a) ^ 2 := by rw [mul_pow, hi]; ring

end CentroidRingOrientation
