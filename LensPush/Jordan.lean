import Mathlib.Tactic

theorem lens_jordan_coordinate {R : Type*} [CommRing R] (z a b : R) (hv : z * a = 0) (hw : z * b = a) : a ^ 2 = 0 := by
  calc
    a ^ 2 = a * (z * b) := by rw [hw, pow_two]
    _ = (z * a) * b := by ring
    _ = 0 := by rw [hv, zero_mul]
