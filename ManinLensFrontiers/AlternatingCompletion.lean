import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.Abel

namespace ManinRankTwo

/-- Complete an alternating bilinear block with one linear term in each variable. -/
theorem alternating_bilinear_complete_square
    {A C : Type*} [AddCommGroup A] [AddCommGroup C]
    (pairing : A →ₗ[ℤ] A →ₗ[ℤ] C)
    (skew : ∀ u v, pairing u v = -pairing v u)
    (d : ℤ) (x y a b : A) :
    pairing (d • x - b) (d • y + a) + pairing b a =
      d • (d • pairing x y + pairing x a + pairing y b) := by
  have hfirst (z : A) : pairing (d • x - b) z = d • pairing x z - pairing b z := by
    have h := (pairing.flip z).map_sub (d • x) b
    rw [LinearMap.map_smul] at h
    exact h
  rw [hfirst]
  simp only [map_add, LinearMap.map_smul, smul_add, skew b y, smul_neg]
  abel

end ManinRankTwo

#print axioms ManinRankTwo.alternating_bilinear_complete_square
