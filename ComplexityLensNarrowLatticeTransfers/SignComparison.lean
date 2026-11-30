import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Basic

namespace NarrowLatticeLens

theorem odd_modulus_sign_unique {R : Type*} [CommRing R]
    (twoIsUnit : IsUnit (2 : R)) {a : R} (nonzero : a ≠ 0) : a ≠ -a := by
  intro equalSigns
  apply nonzero
  apply twoIsUnit.mul_left_cancel
  calc
    (2 : R) * a = a + a := two_mul a
    _ = -a + a := congrArg (fun x : R => x + a) equalSigns
    _ = 0 := neg_add_cancel a
    _ = (2 : R) * 0 := (mul_zero _).symm

end NarrowLatticeLens
