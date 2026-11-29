import MixedVertexRestriction

/-!
# Restricting the generic rank to a supported pair block

A constant matrix supported on a pair block, with exactly the original
marks on that block, has the generic rank of the smaller paired problem.
-/

open Finset Matrix

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [DecidableEq r]
  [Fintype l] [DecidableEq l]

/-- Generic rank localizes to a selected set of labels once both constant
columns and marks are supported on that set. -/
theorem paired_rank_eq_selected_of_exact_pair_marks
    (A : Matrix r (l ⊕ l) F) (J : Finset l)
    (es : List (PairVertex r l × PairVertex r l))
    (hmark : ∀ p, p ∈ es ↔ ∃ i ∈ J, p = pairEdge r i)
    (hzero : ∀ i : l, i ∉ J → ∀ a : r,
      A a (Sum.inl i) = 0 ∧ A a (Sum.inr i) = 0) :
    (mixedFractionMatrix (pairedConstant A) es).rank =
      (pairedMixedMatrix (selectedPairColumns A J)).rank := by
  classical
  let f : ↥J ↪ l := ⟨Subtype.val,Subtype.val_injective⟩
  let g : PairVertex r ↥J ↪ PairVertex r l :=
    (Function.Embedding.refl r).sumMap (f.sumMap f)
  let es' := pairEdgeList r ↥J
  let E := es'.map (Prod.map g g)
  have hmem (e : PairVertex r l × PairVertex r l) : e ∈ es ↔ e ∈ E := by
    rw [hmark e]
    constructor
    · rintro ⟨i,hi,rfl⟩
      apply List.mem_map.mpr
      refine ⟨pairEdge r (⟨i,hi⟩ : ↥J),?_,rfl⟩
      exact (mem_pairEdgeList_iff _).mpr ⟨_,rfl⟩
    · intro h
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp h
      obtain ⟨i,rfl⟩ := (mem_pairEdgeList_iff p).mp hp
      exact ⟨i.val,i.property,rfl⟩
  have hK : (pairedConstant A).submatrix g g = pairedConstant (selectedPairColumns A J) := by
    apply Matrix.ext
    rintro (i | i) (j | j) <;> rfl
  have hzr (i : PairVertex r l) (hi : i ∉ Set.range g)
      (j : PairVertex r l) : pairedConstant A i j = 0 := by
    rcases i with (i | (i | i))
    · exact (hi ⟨Sum.inl i,rfl⟩).elim
    · have hib : i ∉ J := fun h => hi ⟨Sum.inr (Sum.inl ⟨i,h⟩),rfl⟩
      rcases j with (j | j)
      · change -A j (Sum.inl i) = 0
        rw [(hzero i hib j).1,neg_zero]
      · rfl
    · have hib : i ∉ J := fun h => hi ⟨Sum.inr (Sum.inr ⟨i,h⟩),rfl⟩
      rcases j with (j | j)
      · change -A j (Sum.inr i) = 0
        rw [(hzero i hib j).2,neg_zero]
      · rfl
  have hEq :=
    mixed_fraction_rank_eq_of_edge_mem_iff (pairedConstant A)
      (pairedConstant_diag A) (pairedConstant_skew A) hmem
  rw [hEq]
  have hr := mixed_fraction_rank_eq_of_isolated_outside_embedding (pairedConstant A)
    (pairedConstant_diag A) (pairedConstant_skew A) g es' hzr
  rw [hK] at hr
  exact hr

end MatchingRank
