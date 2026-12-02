import Mathlib.LinearAlgebra.Matrix.Rank

namespace PartialTransposeCorner

open scoped BigOperators

/-- Swapping any row/column digit pairs preserves their total radix-weighted degree. -/
theorem digitSwap_preserves_weighted_degree {ι : Type*} [Fintype ι]
    (swap : ι → Bool) (weight row col : ι → ℕ) :
    (∑ i, weight i * ((if swap i then col i else row i) +
      (if swap i then row i else col i))) =
      ∑ i, weight i * (row i + col i) := by
  apply Finset.sum_congr rfl
  intro i _
  cases swap i <;> simp [Nat.add_comm]

/-- Nonzero cells on the first occupied anti-diagonal give a full-rank minor. -/
theorem rank_least_antidiagonal {K : Type*} [Field K] {m k : ℕ}
    (A : Matrix (Fin m) (Fin m) K) (row col : Fin k → Fin m) (n : ℕ)
    (hrow : StrictMono row)
    (hdegree : ∀ i, (row i).val + (col i).val = n)
    (hzero : ∀ i j : Fin m, i.val + j.val < n → A i j = 0)
    (hnonzero : ∀ i, A (row i) (col i) ≠ 0) :
    k ≤ A.rank := by
  have htri : (A.submatrix row col).IsLowerTriangular := by
    intro i j hij
    apply hzero
    have hlt : (row i).val < (row j).val := hrow hij
    have heq := hdegree j
    omega
  have hdet : (A.submatrix row col).det ≠ 0 := by
    rw [Matrix.det_of_isLowerTriangular _ htri]
    exact Finset.prod_ne_zero_iff.mpr fun i _ => hnonzero i
  have hrank : (A.submatrix row col).rank = k := by
    simpa using Matrix.rank_of_det_ne_zero hdet
  rw [← hrank]
  exact A.rank_submatrix_le row col

end PartialTransposeCorner
