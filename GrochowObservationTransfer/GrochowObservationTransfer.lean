import Mathlib.LinearAlgebra.Matrix.Rank

namespace GrochowObservationTransfer

/-- A symmetric matrix pushed forward from an r-dimensional probe has rank at most r. -/
theorem probe_rank_bound {K : Type*} [Field K] {n r : Nat}
    (A : Matrix (Fin n) (Fin r) K) (B : Matrix (Fin r) (Fin r) K) :
    (A * B * A.transpose).rank ≤ r := by
  calc
    (A * B * A.transpose).rank ≤ (A.transpose).rank := Matrix.rank_mul_le_right _ _
    _ = A.rank := Matrix.rank_transpose _
    _ ≤ r := by simpa using Matrix.rank_le_width A

/-- The homogeneous Boolean relation allows just zero and the chart coordinate. -/
theorem homogeneous_boolean {K : Type*} [Field K] (t x : K) :
    x * x = t * x ↔ x = 0 ∨ x = t := by
  rw [← sub_eq_zero, ← sub_mul, mul_eq_zero, sub_eq_zero, or_comm]

/-- In the zero chart the homogeneous Boolean relations force the zero tuple. -/
theorem zero_chart {K I : Type*} [Field K] {x : I → K}
    (h : ∀ i, x i * x i = 0 * x i) : x = 0 := by
  funext i
  rcases (homogeneous_boolean 0 (x i)).mp (h i) with hi | hi <;> exact hi

end GrochowObservationTransfer
