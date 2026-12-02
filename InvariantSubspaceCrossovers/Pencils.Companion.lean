import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Group.Nat.Even

open scoped BigOperators

namespace CyclicPencil

/-- Weighting basis column i by s ^ w i multiplies the determinant by the
corresponding sum of exponents. -/
theorem det_krylov_weighting
    {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (B : Matrix ι ι R) (s : R) (w : ι → ℕ) :
    (B * Matrix.diagonal (fun i => s ^ w i)).det = B.det * s ^ (∑ i, w i) := by
  rw [Matrix.det_mul, Matrix.det_diagonal, Finset.prod_pow_eq_pow_sum]

/-- The weighted determinant exponent after ramification is divisible by the
matrix size exactly when the product with the doubled exponent factor is even. -/
theorem krylov_ramification_iff
    {n M a h : ℕ} (hn : 0 < n) (hM : 2 * M = n * a) :
    n ∣ h * M ↔ Even (h * a) := by
  rw [even_iff_two_dvd]
  have hprod : n * (h * a) = 2 * (h * M) := by
    calc
      n * (h * a) = h * (n * a) := by ac_rfl
      _ = h * (2 * M) := by rw [hM]
      _ = 2 * (h * M) := by ac_rfl
  constructor
  · rintro ⟨u, hu⟩
    refine ⟨u, Nat.eq_of_mul_eq_mul_left hn ?_⟩
    rw [hprod, hu]
    ac_rfl
  · rintro ⟨u, hu⟩
    refine ⟨u, Nat.eq_of_mul_eq_mul_left (by decide : 0 < (2 : ℕ)) ?_⟩
    rw [← hprod, hu]
    ac_rfl

/-- A two-tag moment of absolute value 2 forces the claimed slot lower bound. -/
theorem multiplier_count_lower
    {ι : Type*} [Fintype ι] (u : ι → ℂ) (τ : ℝ) (q : ℕ)
    (hu : ∀ i, ‖u i‖ ≤ τ) (h₂ : (∑ i, u i ^ q) = -2) :
    (2 : ℝ) ≤ (Fintype.card ι : ℝ) * τ ^ q := by
  calc
    (2 : ℝ) = ‖∑ i, u i ^ q‖ := by rw [h₂, norm_neg]; norm_num
    _ ≤ ∑ i, ‖u i ^ q‖ := norm_sum_le Finset.univ _
    _ ≤ ∑ _i : ι, τ ^ q := Finset.sum_le_sum fun i _ => by
      rw [norm_pow]
      exact pow_le_pow_left₀ (norm_nonneg _) (hu i) q
    _ = (Fintype.card ι : ℝ) * τ ^ q := by simp

end CyclicPencil

#print axioms CyclicPencil.det_krylov_weighting
#print axioms CyclicPencil.krylov_ramification_iff
#print axioms CyclicPencil.multiplier_count_lower
