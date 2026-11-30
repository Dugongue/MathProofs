import Mathlib.Algebra.Group.Basic

namespace CentroidSignNormalForm

/-- Evenly many dual copies preserve the original sign when the underlying
dimension is even, so the extra factor acting on the copies cancels. -/
theorem even_dual_copies_keep_sign {G : Type*} [CommGroup G]
    (d s : G) (copies length : ℕ) (hd : d ^ 2 = 1) (hs : s ^ 2 = 1) :
    d * (d⁻¹) ^ (2 * copies) * s ^ (2 * length) = d := by
  have h_inv : (d⁻¹) ^ 2 = 1 := by rw [inv_pow, hd, inv_one]
  rw [pow_mul, pow_mul, h_inv, hs, one_pow, one_pow, mul_one, mul_one]

end CentroidSignNormalForm
