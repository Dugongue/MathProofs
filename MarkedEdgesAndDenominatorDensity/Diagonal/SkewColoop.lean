import SkewPrincipal

/-!
# Rank reduction at a coordinate coloop

Deleting a coordinate in the column space of an alternating matrix lowers rank by exactly
two. This works over all fields, including characteristic two.
-/

open Finset Function Matrix Module

namespace MatchingRank

variable {F : Type*} [Field F] {n m : Type*} [Fintype n] [Fintype m]

private theorem rank_le_omit_col_add_one [DecidableEq n] (A : Matrix m n F) (i : n) :
    A.rank ≤ (A.submatrix id (Subtype.val : {j // j ≠ i} → n)).rank + 1 := by
  classical
  let B := A.submatrix id (Subtype.val : {j // j ≠ i} → n)
  let W := Submodule.span F (Set.range B.col)
  let C := Submodule.span F {A.col i}
  have hle : Submodule.span F (Set.range A.col) ≤ W ⊔ C := by
    apply Submodule.span_le.mpr
    rintro _ ⟨j, rfl⟩
    by_cases h : j = i
    · subst j
      exact Submodule.mem_sup_right (Submodule.subset_span (by simp))
    · exact Submodule.mem_sup_left (Submodule.subset_span ⟨⟨j,h⟩, rfl⟩)
  have hC : finrank F C ≤ 1 := by
    by_cases h0 : A.col i = 0
    · change finrank F (Submodule.span F {A.col i}) ≤ 1
      rw [h0, Submodule.span_zero_singleton]
      simp
    · exact (finrank_span_singleton h0).le
  calc
    A.rank = finrank F (Submodule.span F (Set.range A.col)) :=
      Matrix.rank_eq_finrank_span_cols A
    _ ≤ finrank F (W ⊔ C : Submodule F (m → F)) := Submodule.finrank_mono hle
    _ ≤ finrank F W + finrank F C := Submodule.finrank_add_le_finrank_add_finrank _ _
    _ ≤ B.rank + 1 := by rw [Matrix.rank_eq_finrank_span_cols]; exact Nat.add_le_add_left hC _

private theorem rank_le_omit_principal_add_two [DecidableEq n] (A : Matrix n n F) (i : n) :
    A.rank ≤ (A.submatrix (Subtype.val : {j // j ≠ i} → n) (Subtype.val : {j // j ≠ i} → n)).rank + 2 := by
  classical
  let f : {j // j ≠ i} → n := Subtype.val
  let B := A.submatrix f id
  have h₁ := rank_le_omit_col_add_one Aᵀ i
  change Aᵀ.rank ≤ Bᵀ.rank + 1 at h₁
  simp only [Matrix.rank_transpose] at h₁
  have h₂ := rank_le_omit_col_add_one B i
  change B.rank ≤ (A.submatrix f f).rank + 1 at h₂
  change A.rank ≤ (A.submatrix f f).rank + 2
  omega

/-- If the coordinate vector at i belongs to the column space, its alternating principal
deletion has rank precisely two less. -/
theorem rank_omit_principal_add_two_of_coordinate_in_range
    (A : Matrix n n F) (hdiag : ∀ j, A j j = 0)
    (hskew : ∀ j k, A j k = -A k j) (i : n) [DecidableEq n]
    (hi : Pi.single i (1 : F) ∈ Submodule.span F (Set.range A.col)) :
    (A.submatrix (Subtype.val : {j // j ≠ i} → n) (Subtype.val : {j // j ≠ i} → n)).rank + 2 = A.rank := by
  classical
  let f : {j // j ≠ i} → n := Subtype.val
  let C := A.submatrix id f
  let B := A.submatrix f f
  rw [← Matrix.range_mulVecLin] at hi
  obtain ⟨x, hx⟩ := hi
  let ell : (n → F) →ₗ[F] F := ∑ j, x j • LinearMap.proj j
  let v : n → F := Pi.single i (1 : F)
  have hell (j : n) : ell (A.col j) = -v j := by
    have hxj : (∑ k, A j k * x k) = v j := congrFun hx j
    rw [← hxj, ← Finset.sum_neg_distrib]
    have heval : ell (A.col j) = ∑ k, x k * A k j := by
      simp [ell, Matrix.col_apply]
    rw [heval]
    apply Finset.sum_congr rfl
    intro k _
    rw [hskew k j, mul_neg, mul_comm (x k)]
  have hker : Submodule.span F (Set.range C.col) ≤ LinearMap.ker ell := by
    apply Submodule.span_le.mpr
    rintro _ ⟨j, rfl⟩
    change ell (A.col j.val) = 0
    rw [hell]
    simp [v, j.property]
  have hlt : Submodule.span F (Set.range C.col) < Submodule.span F (Set.range A.col) := by
    refine lt_of_le_not_ge (Submodule.span_mono ?_) (fun hle => ?_)
    · rintro _ ⟨j, rfl⟩
      exact ⟨j.val, rfl⟩
    · have hz : ell (A.col i) = 0 :=
        hker (hle (Submodule.subset_span ⟨i, rfl⟩))
      rw [hell] at hz
      simp [v] at hz
  have lessC : C.rank < A.rank := by
    rw [Matrix.rank_eq_finrank_span_cols, Matrix.rank_eq_finrank_span_cols]
    exact Submodule.finrank_lt_finrank_of_lt hlt
  have leB : B.rank ≤ C.rank := Matrix.rank_submatrix_le C f id
  have hupper : A.rank ≤ B.rank + 2 := rank_le_omit_principal_add_two A i
  have heA := even_rank_of_alternating A hdiag hskew
  have heB := even_rank_of_alternating B
    (fun j => hdiag (f j)) (fun j k => hskew (f j) (f k))
  change B.rank + 2 = A.rank
  obtain ⟨a, ha⟩ := heA
  obtain ⟨b, hb⟩ := heB
  omega

end MatchingRank
