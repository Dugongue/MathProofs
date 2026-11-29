import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

open scoped BigOperators

namespace EdgeSyndrome

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- Delete one matrix entry while retaining every other entry. -/
def deleteEntry (M : Matrix ι ι R) (i j : ι) : Matrix ι ι R :=
  fun a b => if a = i ∧ b = j then 0 else M a b

/-- The determinant difference extracts exactly the permutations using the entry. -/
theorem det_sub_deleteEntry (M : Matrix ι ι R) (i j : ι) :
    M.det - (deleteEntry M i j).det =
      ∑ σ : Equiv.Perm ι, if σ j = i then
        Equiv.Perm.sign σ • ∏ b, M (σ b) b
      else 0 := by
  rw [Matrix.det_apply, Matrix.det_apply, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro σ _
  by_cases h : σ j = i
  · have hzero : (∏ b, deleteEntry M i j (σ b) b) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ j) (by simp [deleteEntry, h])
    simp [h, hzero]
  · have hentry (b : ι) : deleteEntry M i j (σ b) b = M (σ b) b := by
      by_cases hb : b = j
      · subst b
        simp [deleteEntry, h]
      · simp [deleteEntry, hb]
    simp [h, hentry]

end EdgeSyndrome
