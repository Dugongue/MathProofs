import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Ring

namespace StrengthPartitionRank

variable {R : Type*} [CommRing R]

/-- The sum of the two alternating minors for the ordered row pairs `(0, 1)` and `(2, 3)`. -/
def pairedMinor (A : Matrix (Fin 4) (Fin 4) R) (j k : Fin 4) : R :=
  A 0 j * A 1 k - A 0 k * A 1 j + (A 2 j * A 3 k - A 2 k * A 3 j)

private def trailingMinor (A : Matrix (Fin 4) (Fin 4) R) (i j k : Fin 4) : R :=
  A 1 i * A 2 j * A 3 k - A 1 i * A 2 k * A 3 j -
    A 1 j * A 2 i * A 3 k + A 1 j * A 2 k * A 3 i +
    A 1 k * A 2 i * A 3 j - A 1 k * A 2 j * A 3 i

/-- The Pfaffian of the sum of the two row wedges expands a four-by-four determinant
into three products. The identity holds over arbitrary commutative rings. -/
theorem determinant_eq_three_products (A : Matrix (Fin 4) (Fin 4) R) :
    A.det =
      pairedMinor A 0 1 * pairedMinor A 2 3 - pairedMinor A 0 2 * pairedMinor A 1 3 +
        pairedMinor A 0 3 * pairedMinor A 1 2 := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero, Matrix.det_fin_three,
    Matrix.submatrix_apply]
  change (-1 : R) ^ 0 * A 0 0 * trailingMinor A 1 2 3 +
      ((-1 : R) ^ 1 * A 0 1 * trailingMinor A 0 2 3 +
        ((-1 : R) ^ 2 * A 0 2 * trailingMinor A 0 1 3 +
          (-1 : R) ^ 3 * A 0 3 * trailingMinor A 0 1 2)) = _
  unfold pairedMinor trailingMinor
  ring

#print axioms determinant_eq_three_products

end StrengthPartitionRank
