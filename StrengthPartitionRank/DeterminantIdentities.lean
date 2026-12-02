import Mathlib.Tactic.Ring

namespace FourBlockStrength

variable {R : Type*} [CommRing R]

/-- The determinant of a two-by-two matrix after perturbing an outer product. -/
theorem outerDetExpansion (u₁ u₂ v₁ v₂ a b c d s : R) :
    (u₁ * v₁ + s * a) * (u₂ * v₂ + s * d) -
        (u₁ * v₂ + s * b) * (u₂ * v₁ + s * c) =
      s * (u₂ * (a * v₂ - b * v₁) - u₁ * (c * v₂ - d * v₁)) +
        s ^ 2 * (a * d - b * c) := by
  ring

/-- Moving either outer-product factor matches the indicated first-order correction. -/
theorem outerFactorCorrection (u v z w s : R) :
    (u + s * z) * (v + s * w) =
      u * v + s * (u * w + z * v) + s ^ 2 * (z * w) := by
  ring

/-- The skew correction sends the orthogonal vector to a multiple of the original vector. -/
theorem skewAction (x y h : R) :
    ((-h) * (-x), h * y) = (x * h, y * h) := by
  congr 1 <;> ring

/-- Modulo the two leading linear forms, the skew correction has square determinant. -/
theorem skewDetExpansion (z₁ z₂ x y h : R) :
    (z₁ * x) * (z₂ * y) - (z₁ * y - h) * (z₂ * x + h) =
      h ^ 2 + h * (z₂ * x - z₁ * y) := by
  ring

#print axioms outerDetExpansion
#print axioms outerFactorCorrection
#print axioms skewAction
#print axioms skewDetExpansion

end FourBlockStrength
