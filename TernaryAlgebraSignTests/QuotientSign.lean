import Mathlib.Algebra.Group.Defs
import Mathlib.Tactic.Group

namespace TernaryAlgebraSignTests

theorem relativeDetThroughQuotient {G : Type*} [CommGroup G]
    (input ambient subspace quotient sourceBasis targetBasis : G)
    (h : ambient = (targetBasis / sourceBasis) * subspace * quotient) :
    input * subspace =
      (sourceBasis / targetBasis) * (input * ambient) / quotient := by
  rw [h]
  symm
  calc
    (sourceBasis / targetBasis) *
        (input * ((targetBasis / sourceBasis) * subspace * quotient)) / quotient =
        (sourceBasis / targetBasis) * (targetBasis / sourceBasis) *
          (input * subspace) * quotient / quotient := by
      simp only [div_eq_mul_inv]
      ac_rfl
    _ = input * subspace * (sourceBasis * sourceBasis⁻¹) *
          (targetBasis * targetBasis⁻¹) * (quotient * quotient⁻¹) := by
      simp only [div_eq_mul_inv]
      ac_rfl
    _ = input * subspace := by simp

end TernaryAlgebraSignTests
