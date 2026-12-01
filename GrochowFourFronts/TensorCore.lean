import Mathlib.Algebra.Module.Defs

namespace TensorResidualStabilizers

theorem squareZeroPairFix_iff {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    {D E : R} {T : M} (hD : D * D = 0) :
    (D + E + D * E) • T = 0 ↔ (D + E) • T = 0 := by
  have first : D * (D + E) = D * E := by
    rw [mul_add, hD, zero_add]
  have second : D * (D + E + D * E) = D * E := by
    rw [mul_add, first, ← mul_assoc, hD, zero_mul, add_zero]
  constructor
  · intro fixed
    have product_zero : (D * E) • T = 0 := by
      rw [← second, mul_smul, fixed, smul_zero]
    simpa only [add_smul, product_zero, add_zero] using fixed
  · intro fixed
    have product_zero : (D * E) • T = 0 := by
      rw [← first, mul_smul, fixed, smul_zero]
    rw [add_smul, fixed, product_zero, add_zero]

end TensorResidualStabilizers
