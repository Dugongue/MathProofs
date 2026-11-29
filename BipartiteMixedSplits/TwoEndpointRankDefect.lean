import AlternatingPencil

open Matrix

namespace MatchingRank

variable {F ι : Type*} [Field F] [Fintype ι] [DecidableEq ι]

private theorem rank_updateRow_bound {j : Type*} [Fintype j] [DecidableEq j]
    (A : Matrix j j F) (i : j) (u : j → F) : (A.updateRow i u).rank ≤ A.rank + 1 := by
  let U := Submodule.span F (Set.range A.row)
  let V := Submodule.span F {u}
  have hs : Submodule.span F (Set.range (A.updateRow i u).row) ≤ U ⊔ V := by
    apply Submodule.span_le.mpr
    rintro _ ⟨a,rfl⟩
    by_cases h : a = i
    · subst a
      have he : (A.updateRow i u).row i = u := by ext b; simp [Matrix.row, updateRow_apply]
      rw [he]
      exact Submodule.mem_sup_right (Submodule.subset_span (Set.mem_singleton u))
    · have he : (A.updateRow i u).row a = A.row a := by
        ext b
        simp [Matrix.row, updateRow_apply, h]
      rw [he]
      exact Submodule.mem_sup_left (Submodule.subset_span ⟨a,rfl⟩)
  rw [Matrix.rank_eq_finrank_span_row, Matrix.rank_eq_finrank_span_row A]
  have hV : Module.finrank F V ≤ 1 := by
    simpa [V] using (finrank_span_le_card ({u} : Set (j → F)))
  exact (Submodule.finrank_mono hs).trans
    ((Submodule.finrank_add_le_finrank_add_finrank U V).trans (Nat.add_le_add_left hV _))

private def plusRow : Fin 2 ⊕ ι → F := fun j => if j = Sum.inl 1 then 1 else 0

private def minusRow : Fin 2 ⊕ ι → F := fun j => if j = Sum.inl 0 then -1 else 0

/-- Adding a skew edge between the first two coordinates of a square matrix
with rank deficit at least two has purely quadratic determinant. -/
theorem det_edge_of_rank_defect_two (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) F)
    (hr : A.rank + 1 < Fintype.card (Fin 2 ⊕ ι)) (t : F) :
    (Matrix.fromBlocks (A.toBlocks₁₁ + t • !![0,1;-1,0])
      A.toBlocks₁₂ A.toBlocks₂₁ A.toBlocks₂₂).det = t^2 * A.toBlocks₂₂.det := by
  let u : Fin 2 ⊕ ι → F := plusRow
  let v : Fin 2 ⊕ ι → F := minusRow
  have hne : (Sum.inl (0 : Fin 2) : Fin 2 ⊕ ι) ≠ Sum.inl 1 := by simp
  have h0 : A.det = 0 := by
    by_contra hz
    have hh := Matrix.rank_of_det_ne_zero hz
    omega
  have hu : (A.updateRow (Sum.inl 0) u).det = 0 := by
    by_contra hz
    have hh := rank_updateRow_bound A (Sum.inl 0) u
    rw [Matrix.rank_of_det_ne_zero hz] at hh
    omega
  have hv : (A.updateRow (Sum.inl 1) v).det = 0 := by
    by_contra hz
    have hh := rank_updateRow_bound A (Sum.inl 1) v
    rw [Matrix.rank_of_det_ne_zero hz] at hh
    omega
  have hquad :
      ((A.updateRow (Sum.inl 0) u).updateRow (Sum.inl 1) v).det = A.toBlocks₂₂.det := by
    have hm :
        (A.updateRow (Sum.inl 0) u).updateRow (Sum.inl 1) v =
        Matrix.fromBlocks !![0,1;-1,0] 0 A.toBlocks₂₁ A.toBlocks₂₂ := by
      ext i j
      rcases i with i | i
      · rcases j with j | j
        · fin_cases i <;> fin_cases j <;> simp [Matrix.updateRow_apply,u,v,plusRow,minusRow]
        · fin_cases i <;> simp [Matrix.updateRow_apply,u,v,plusRow,minusRow]
      · rcases j with j | j <;> simp [Matrix.updateRow_apply,Matrix.toBlocks₂₁,Matrix.toBlocks₂₂]
    rw [hm,Matrix.det_fromBlocks_zero₁₂,Matrix.det_fin_two_of]
    simp
  have he :
      twoRowPencil A (Sum.inl 0) (Sum.inl 1) u v t =
      Matrix.fromBlocks (A.toBlocks₁₁ + t • !![0,1;-1,0])
        A.toBlocks₁₂ A.toBlocks₂₁ A.toBlocks₂₂ := by
    ext i j
    rcases i with i | i
    · rcases j with j | j
      · fin_cases i <;> fin_cases j <;>
          simp [twoRowPencil,Matrix.updateRow_apply,Matrix.toBlocks₁₁,u,v,plusRow,minusRow,vecHead,vecTail]
      · fin_cases i <;> simp [twoRowPencil,Matrix.updateRow_apply,Matrix.toBlocks₁₂,u,v,plusRow,minusRow]
    · rcases j with j | j <;>
        simp [twoRowPencil,Matrix.updateRow_apply,Matrix.toBlocks₂₁,Matrix.toBlocks₂₂]
  rw [← he,det_twoRowPencil A hne,h0,hu,hv,hquad]
  simp

end MatchingRank
