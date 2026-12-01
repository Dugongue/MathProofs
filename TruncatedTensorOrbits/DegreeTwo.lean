import Mathlib.LinearAlgebra.Matrix.Determinant.Misc
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring

namespace TruncatedOrientation

/-- The two nonconstant graded pieces for two generators through degree two. -/
theorem linear_and_quadratic_determinant {K : Type*} [CommRing K] (a b c d : K) :
    Matrix.det !![a, b; c, d] *
      Matrix.det !![a^2, a*b, b^2; 2*a*c, a*d+b*c, 2*b*d; c^2, c*d, d^2] =
      (a*d-b*c)^4 := by
  simp [Matrix.det_fin_two, Matrix.det_fin_three]
  <;> ring

end TruncatedOrientation
