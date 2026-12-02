import Mathlib.Tactic.Ring

namespace AffineDeterminantRecovery

variable {R : Type*} [CommRing R]

theorem quadratic_grid_mixed (a b c : R) :
    (a * 1^2 + b * 1 * 1 + c * 1^2) -
      (a * 1^2 + b * 1 * 0 + c * 0^2) -
      (a * 0^2 + b * 0 * 1 + c * 1^2) = b := by
  ring

theorem det_two_line (a b c d u v w z t : R) :
    (a + t*u)*(d + t*z) - (b + t*v)*(c + t*w) =
      (a*d-b*c) + t*(a*z+u*d-b*w-v*c) + t^2*(u*z-v*w) := by
  ring

end AffineDeterminantRecovery
