import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Hom.Defs

namespace QuotientFactorMerge

/-- A pair of homomorphisms inducing the same map modulo the center
    has a multiplicative difference. -/
theorem central_difference_mul {P C : Type*} [Group P] [Group C]
    (f g : P →* C)
    (central : ∀ x c, f x * (g x)⁻¹ * c = c * (f x * (g x)⁻¹))
    (x y : P) :
    f (x * y) * (g (x * y))⁻¹ =
      (f x * (g x)⁻¹) * (f y * (g y)⁻¹) := by
  calc
    f (x * y) * (g (x * y))⁻¹ = f x * ((f y * (g y)⁻¹) * (g x)⁻¹) := by
      simp only [map_mul, mul_inv_rev, mul_assoc]
    _ = f x * ((g x)⁻¹ * (f y * (g y)⁻¹)) := by rw [central y]
    _ = (f x * (g x)⁻¹) * (f y * (g y)⁻¹) := by rw [mul_assoc]

end QuotientFactorMerge
