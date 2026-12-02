import Mathlib.Data.Matrix.Basis

open scoped BigOperators

/-- A square-zero difference supplies each matrix unit after diagonal compression. -/
theorem squareZero_split_matrix_units {K ι : Type*} [Field K] [Fintype ι] [DecidableEq ι]
    (h : ι → K) (hsum : ∑ j, h j = 0) (hne : ∀ j, h j ≠ 0) :
    let N : Matrix ι ι K := Matrix.of fun _ j => h j
    N * N = 0 ∧ ∀ i j, (h j)⁻¹ • (Matrix.single i i 1 * N * Matrix.single j j 1) =
      Matrix.single i j 1 := by
  dsimp only
  constructor
  · ext a b
    simp [Matrix.mul_apply, ← Finset.sum_mul, hsum]
  · intro i j
    simp [Matrix.smul_single, hne]
