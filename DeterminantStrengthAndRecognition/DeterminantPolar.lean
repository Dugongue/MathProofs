import Mathlib.Tactic.Ring

namespace DeterminantStrength

variable {R : Type*} [CommRing R]

theorem det_two_polar (a b c d e f g h : R) :
    ((a+e)*(d+h)-(b+f)*(c+g)) - (a*d-b*c) - (e*h-f*g) =
      d*e - c*f - b*g + a*h := by
  ring

def normalPolar (x : R × R × R × R) : R × R × R × R :=
  (x.2.2.2, -x.2.2.1, -x.2.1, x.1)

theorem normalPolar_involutive (x : R × R × R × R) :
    normalPolar (normalPolar x) = x := by
  rcases x with ⟨a, b, c, d⟩
  simp [normalPolar]

end DeterminantStrength
