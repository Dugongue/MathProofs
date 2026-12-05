import Mathlib.Data.Matrix.Mul

namespace MatrixReadout

theorem anchored_split {R : Type*} [CommRing R] {k s p : ℕ}
    (A : Matrix (Fin k) (Fin s) R) (V : Matrix (Fin s) (Fin p) R)
    (L Y : Matrix (Fin k) (Fin p) R) (E : Matrix (Fin p) (Fin k) R)
    (expr : A * V + L = Y) (affine : L * E = 0) (anchor : Y * E = 1) :
    ∃ B : Matrix (Fin s) (Fin k) R, A * B = 1 ∧
      ∀ x : Matrix (Fin s) (Fin 1) R, ∃ w : Matrix (Fin s) (Fin 1) R, A * w = (0 : Matrix (Fin k) (Fin 1) R) ∧ x = B * (A * x) + w := by
  let B := V * E
  have hB : A * B = 1 := by
    calc
      A * B = (A * V + L) * E := by
        rw [Matrix.add_mul, affine, add_zero, Matrix.mul_assoc]
      _ = 1 := by rw [expr, anchor]
  refine ⟨B, hB, ?_⟩
  intro x
  refine ⟨x - B * (A * x), ?_, ?_⟩
  · rw [Matrix.mul_sub, ← Matrix.mul_assoc, hB, Matrix.one_mul, sub_self]
  · rw [add_comm, sub_add_cancel]

end MatrixReadout
