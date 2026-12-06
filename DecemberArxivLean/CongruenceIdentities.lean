import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Ring

namespace MatrixCongruence

open Matrix

variable {k ι I : Type*} [Field k] [Fintype ι] [DecidableEq ι]

theorem transport_congruence (B C : I → Matrix ι ι k)
    (E F P Q U : Matrix ι ι k)
    (hEF : ∀ i, F.transpose * B i * E = C i)
    (hFU : U * F = 1) (hPQ : ∀ i, P.transpose * B i = B i * Q)
    (hnorm : Q * P = E * U) (i : I) :
    (P * F).transpose * B i * (P * F) = C i := by
  rw [transpose_mul]
  calc
    F.transpose * P.transpose * B i * (P * F) =
        F.transpose * (P.transpose * B i) * (P * F) := by simp [mul_assoc]
    _ = F.transpose * B i * (Q * P) * F := by rw [hPQ]; simp [mul_assoc]
    _ = C i := by rw [hnorm]; simp only [mul_assoc, hFU, mul_one]; simpa [mul_assoc] using hEF i

theorem determinant_ratio_is_square (G H X : Matrix ι ι k)
    (hG : G.det ≠ 0) (h : X.transpose * G * X = G * H) :
    H.det = X.det ^ 2 := by
  have hdet := congrArg Matrix.det h
  simp only [det_mul, det_transpose] at hdet
  apply mul_left_cancel₀ hG
  calc
    G.det * H.det = X.det * G.det * X.det := hdet.symm
    _ = G.det * X.det ^ 2 := by ring

theorem newton_square_error {R : Type*} [CommRing R]
    (a y inverse : R) (h : y * inverse = 1) :
    (y + a * inverse) ^ 2 - 4 * a = ((y ^ 2 - a) * inverse) ^ 2 := by
  have hy : y ^ 2 * inverse = y := by
    calc
      y ^ 2 * inverse = y * (y * inverse) := by ring
      _ = y := by rw [h, mul_one]
  rw [sub_mul, hy]
  calc
    (y + a * inverse) ^ 2 - 4 * a =
        (y - a * inverse) ^ 2 + 4 * a * (y * inverse - 1) := by ring
    _ = (y - a * inverse) ^ 2 := by rw [h, sub_self, mul_zero, add_zero]

#print axioms transport_congruence
#print axioms determinant_ratio_is_square
#print axioms newton_square_error

end MatrixCongruence

