import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff

open scoped BigOperators

namespace OptionalLayerMinors

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- The signed sum of principal minors computes the identity-minus-matrix determinant. -/
theorem det_one_sub_eq_signed_minor_sum (M : Matrix ι ι R) :
    (1 - M).det = ∑ s : Finset ι, (-1 : R) ^ s.card *
      (M.submatrix (Subtype.val : s → ι) (Subtype.val : s → ι)).det := by
  rw [sub_eq_add_neg, add_comm]
  let D := (Matrix.detRowAlternating : (ι → R) [⋀^ι]→ₗ[R] R)
  change D ((-M).row + (1 : Matrix ι ι R).row) = _
  rw [D.map_add_univ]
  apply Finset.sum_congr rfl
  intro s _
  change (Matrix.of (s.piecewise (-M).row (1 : Matrix ι ι R).row)).det = _
  rw [Matrix.det_piecewise_one_eq_submatrix_det]
  change (-(M.submatrix (Subtype.val : s → ι) (Subtype.val : s → ι))).det = _
  rw [Matrix.det_neg]
  simp

end OptionalLayerMinors
