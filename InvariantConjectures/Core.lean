import Mathlib.LinearAlgebra.Basis.Defs

namespace QuantumMemory

theorem common_slot_recovers_left_multiplication
    {R A ι κ : Type*} [CommSemiring R] [Semiring A]
    [Module R A] [SMulCommClass R A A] [IsScalarTower R A A]
    (leftBasis : Module.Basis ι R A) (rightBasis : Module.Basis κ R A)
    (Y C : A →ₗ[R] A)
    (h : ∀ i j x, Y (leftBasis i * x * rightBasis j) =
      C (leftBasis i) * x * rightBasis j) :
    ∀ x, Y x = C 1 * x := by
  have onRightBasis (a : A) (j : κ) (x : A) :
      Y (a * x * rightBasis j) = C a * x * rightBasis j := by
    have equality :
        Y.comp (LinearMap.mulRight R (x * rightBasis j)) =
          (LinearMap.mulRight R (x * rightBasis j)).comp C := by
      apply leftBasis.ext
      intro i
      simpa only [LinearMap.comp_apply, LinearMap.mulRight_apply, mul_assoc] using h i j x
    simpa only [LinearMap.comp_apply, LinearMap.mulRight_apply, mul_assoc] using
      LinearMap.congr_fun equality a
  intro x
  have equality :
      Y.comp (LinearMap.mulLeft R x) = LinearMap.mulLeft R (C 1 * x) := by
    apply rightBasis.ext
    intro j
    simpa only [LinearMap.comp_apply, LinearMap.mulLeft_apply, one_mul] using
      onRightBasis 1 j x
  simpa only [LinearMap.comp_apply, LinearMap.mulLeft_apply, mul_one] using
    LinearMap.congr_fun equality 1

end QuantumMemory
