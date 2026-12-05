# Multiplier ranks and centering identities

~~~lean
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.Tactic.Ring

namespace PermanentQuadraticDeviations

theorem insert_multiplier_range_le
    {K A : Type*} [Field K] [CommRing A] [Algebra K A]
    (p w : A) :
    LinearMap.range (LinearMap.mulLeft K (p * w)) ≤
      LinearMap.range (LinearMap.mulLeft K w) := by
  intro y hy
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hy
  apply LinearMap.mem_range.mpr
  exact ⟨p * x, by change w * (p * x) = (p * w) * x; ac_rfl⟩

theorem insert_multiplier_rank_le
    {K A : Type*} [Field K] [CommRing A] [Algebra K A] [Module.Finite K A]
    (p w : A) :
    Module.finrank K (LinearMap.range (LinearMap.mulLeft K (p * w))) ≤
      Module.finrank K (LinearMap.range (LinearMap.mulLeft K w)) :=
  Submodule.finrank_mono (insert_multiplier_range_le (K := K) p w)

theorem center_quadratic_numerator {A : Type*} [CommRing A] (f a u c : A) :
    f ^ 2 - a * u = (f - c * a) ^ 2 - a * (u - 2 * c * f + c ^ 2 * a) := by
  ring

theorem center_determinant_numerator {A : Type*} [CommRing A] (f p h j c d : A) :
    f * j - p * h =
      (f - c * p) * (j - d * p) - p * (h - c * j - d * f + c * d * p) := by
  ring

end PermanentQuadraticDeviations
~~~
