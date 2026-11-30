import Mathlib.Tactic.Abel
import Mathlib.Algebra.Group.Hom.Defs

theorem lens_involution_quadratic_cancel {A : Type} [AddCommGroup A] (T : AddMonoidHom A A) (c : A) (hc : T c + c = 0) : c - T c = c + c := by
    calc
      c - T c = (c + c) - (T c + c) := by abel
      _ = c + c := by rw [hc, sub_zero]
