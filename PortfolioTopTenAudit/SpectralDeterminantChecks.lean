import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

open Matrix
open scoped BigOperators

namespace PortfolioSpectralAudit

/-- The denominator of a scaled Schur complement cancels against the determinant
of the complementary block. The computed cycle sum supplies hSchur. -/
theorem determinant_of_scaled_schur {R a b : Type*} [CommRing R]
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (A : Matrix a a R) (B : Matrix a b R) (C : Matrix b a R)
    (D : Matrix b b R) [Invertible D] (p q w : R) (defect : Matrix a a R)
    (hD : D.det = p ^ Fintype.card a)
    (hSchur : p • (A - B * ⅟D * C) = q • (1 : Matrix a a R) - w • defect) :
    (Matrix.fromBlocks A B C D).det =
      (q • (1 : Matrix a a R) - w • defect).det := by
  rw [Matrix.det_fromBlocks₂₂, hD, ← Matrix.det_smul, hSchur]

/-- Transfer a Gram-block defect determinant to the corresponding selected-sum
determinant, including unequal weights and unequal matrix dimensions. -/
theorem ambient_defect_determinant {R a b : Type*} [CommRing R]
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (X : Matrix a b R) (Y : Matrix b a R) (W : Matrix b b R) (t q w : R)
    (defect : Matrix b b R)
    (hGram : (1 - t • ((Y * X) * W)).det =
      (q • (1 : Matrix b b R) - w • defect).det) :
    (1 - t • ((X * W) * Y)).det = (q • (1 : Matrix b b R) - w • defect).det := by
  calc
    (1 - t • ((X * W) * Y)).det = (1 - (t • (X * W)) * Y).det := by
      rw [Matrix.smul_mul]
    _ = (1 - Y * (t • (X * W))).det := Matrix.det_one_sub_mul_comm _ _
    _ = (q • (1 : Matrix b b R) - w • defect).det := by
      rw [Matrix.mul_smul, ← Matrix.mul_assoc]
      exact hGram

/-- A rectangular version of the weighted Gram resolvent transfer with no
appeal to a choice of orthonormal bases for the ambient space. -/
theorem ambient_resolvent_right_inverse {R a b : Type*} [Field R]
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (z : R) (hz : z ≠ 0) (X : Matrix a b R) (Y : Matrix b a R)
    (Q : Matrix b b R) (hQ : (z • (1 : Matrix b b R) - Y * X) * Q = 1) :
    (z • (1 : Matrix a a R) - X * Y) *
      (z⁻¹ • (1 + X * Q * Y)) = 1 := by
  have hQ' : z • Q - (Y * X) * Q = 1 := by
    simpa only [Matrix.sub_mul, Matrix.smul_mul, Matrix.one_mul] using hQ
  have hmiddle : X * (z • Q - (Y * X) * Q) * Y = X * Y := by
    rw [hQ', Matrix.mul_one]
  have hExpansion :
      (z • (1 : Matrix a a R) - X * Y) * (1 + X * Q * Y) =
        z • (1 : Matrix a a R) := by
    calc
      (z • (1 : Matrix a a R) - X * Y) * (1 + X * Q * Y) =
          z • (1 : Matrix a a R) - X * Y +
          (X * (z • Q - (Y * X) * Q) * Y) := by
        simp only [Matrix.mul_add, Matrix.mul_one, Matrix.sub_mul, Matrix.mul_sub,
          Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_assoc]
      _ = z • (1 : Matrix a a R) := by rw [hmiddle, sub_add_cancel]
  rw [Matrix.mul_smul, hExpansion, smul_smul, inv_mul_cancel₀ hz, one_smul]

/-- Nonnegative witness calibrated by deleting one weight, as used to prove
the maximal-eigenspace parent has feasible setting-by-setting white noise. -/
theorem marginal_score_at_least_uniform
    (w benchmark value valueWithout score : ℝ) (hw : 0 < w)
    (hLow : valueWithout + w * benchmark ≤ value)
    (hHigh : value - w * score ≤ valueWithout) : benchmark ≤ score := by
  apply (mul_le_mul_iff_right₀ hw).mp
  linarith

end PortfolioSpectralAudit