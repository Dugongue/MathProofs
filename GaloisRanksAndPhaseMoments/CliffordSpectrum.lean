import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Star.Basic

namespace CliffordPhase

theorem three_anticommuting_square {R : Type*} [Ring R]
    (a b c : R) (hab : a * b + b * a = 0)
    (hac : a * c + c * a = 0) (hbc : b * c + c * b = 0) :
    (a + b + c) * (a + b + c) = a * a + b * b + c * c := by
  calc
    (a + b + c) * (a + b + c) =
        a * a + b * b + c * c +
          (a * b + b * a) + (a * c + c * a) + (b * c + c * b) := by
      noncomm_ring
    _ = _ := by simp [hab, hac, hbc]

theorem squared_singular_value_identity {R : Type*} [Ring R] [StarRing R]
    (s t w : R) (hsum : star s * s + s * star s = t)
    (hsquare : s * s = w) :
    (star s * s) * (t - star s * s) = star s * w * star s := by
  rw [← hsum]
  calc
    (star s * s) * (star s * s + s * star s - star s * s) =
        star s * (s * s) * star s := by noncomm_ring
    _ = _ := by rw [hsquare]

end CliffordPhase
