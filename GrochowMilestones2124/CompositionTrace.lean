import Mathlib.LinearAlgebra.Matrix.Trace

open scoped BigOperators

namespace FixedSliceRefutations

/-- The trace comparison on one semisimple block of the endpoint algebra. -/
theorem equal_multiplicity {R : Type*} [CommSemiring R] [CharZero R]
    {a b m : Nat}
    (P : Fin m → Matrix (Fin a) (Fin b) R)
    (Q : Fin m → Matrix (Fin b) (Fin a) R)
    (left : (∑ i, P i * Q i) = 1)
    (right : (∑ i, Q i * P i) = 1) :
    a = b := by
  have hLeft : (∑ i, Matrix.trace (P i * Q i)) = (a : R) := by
    rw [← Matrix.trace_sum, left]
    simp
  have hRight : (∑ i, Matrix.trace (Q i * P i)) = (b : R) := by
    rw [← Matrix.trace_sum, right]
    simp
  have hTrace :
      (∑ i, Matrix.trace (P i * Q i)) = ∑ i, Matrix.trace (Q i * P i) := by
    apply Finset.sum_congr rfl
    intro i _
    exact Matrix.trace_mul_comm (P i) (Q i)
  exact Nat.cast_injective (R := R) (hLeft.symm.trans (hTrace.trans hRight))

end FixedSliceRefutations
