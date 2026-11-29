import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators

namespace MatchingProduct

variable {ι R : Type*} [Fintype ι] [DecidableEq ι]

/-- Independent matching blocks distribute into the weighted sum of compatible choices. -/
theorem independent_block_sum [CommSemiring R] (L U : ι → Bool → R) :
    (∏ i, (L i false * U i false + L i true * U i true)) =
      ∑ s : ι → Bool, ∏ i, L i (s i) * U i (s i) := by
  classical
  simpa only [Fintype.sum_bool, add_comm] using
    (Fintype.prod_sum (κ := fun _ : ι => Bool) (fun i b => L i b * U i b))

/-- The product of local equality filters has the identity as its global coefficient matrix. -/
noncomputable def equalityMatrix [CommSemiring R] : Matrix (ι → Bool) (ι → Bool) R := by
  classical
  exact fun s t => ∏ i, if s i = t i then 1 else 0

omit [DecidableEq ι] in
theorem equalityMatrix_eq_one [CommSemiring R] : equalityMatrix (ι := ι) (R := R) = 1 := by
  classical
  ext s t
  by_cases h : s = t
  · subst t
    simp [equalityMatrix]
  · obtain ⟨i, hi⟩ : ∃ i, s i ≠ t i := by
      by_contra! hall
      exact h (funext hall)
    have hv : (∏ j, (if s j = t j then 1 else 0 : R)) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])
    simpa [equalityMatrix, Matrix.one_apply_ne h] using hv

/-- Every switch pattern contributes one independent row to the coefficient matrix. -/
theorem equalityMatrix_rank [Field R] :
    (equalityMatrix (ι := ι) (R := R)).rank = 2 ^ Fintype.card ι := by
  classical
  rw [equalityMatrix_eq_one, Matrix.rank_one, Fintype.card_fun, Fintype.card_bool]

end MatchingProduct
