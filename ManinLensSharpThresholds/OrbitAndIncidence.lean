import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.Ring

namespace ManinLensRoundThree

/-- Two commuting rank-one operations have zero product if the first is nilpotent. -/
theorem commuting_rankOne_product_zero {K V : Type*} [Field K] [AddCommGroup V]
    [Module K V] (u v : V) (f g : V →ₗ[K] K) (hf : f u = 0)
    (hcomm : ∀ x, f (g x • v) • u = g (f x • u) • v) :
    ∀ x, f (g x • v) • u = 0 := by
  intro x
  have hcoef : g (f x • u) * f v = 0 := by
    have h := congrArg f (hcomm x)
    simpa only [map_smul, smul_eq_mul, hf, mul_zero] using h.symm
  by_cases hv : f v = 0
  · simp only [map_smul, smul_eq_mul, hv, mul_zero, zero_smul]
  · rw [hcomm x, (mul_eq_zero.mp hcoef).resolve_right hv, zero_smul]

/-- The three marked-vertex anchors multiply to the cube of the witness anchor. -/
theorem ternary_incidence_anchors {R : Type*} [CommRing R] (u v w : R) :
    (v * w) ^ 3 * (u * w) ^ 3 * (u * v) ^ 3 = ((u * v * w) ^ 2) ^ 3 := by
  ring

end ManinLensRoundThree

#print axioms ManinLensRoundThree.commuting_rankOne_product_zero
#print axioms ManinLensRoundThree.ternary_incidence_anchors
