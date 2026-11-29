import PairedIrreducibility
import SeriesPrincipal
import PairedKernelEquation

open Matrix Finset

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l]

private theorem mixed_entry_congr_const {n : Type*} [DecidableEq n]
    (A B : Matrix n n F) (es : List (n × n)) (i j : n) (h : A i j = B i j) :
    mixedEdgeMatrix A es i j = mixedEdgeMatrix B es i j := by
  induction es with
  | nil => simp [mixedEdgeMatrix,h]
  | cons e es ih =>
    obtain ⟨a,b⟩ := e
    simp [mixedEdgeMatrix,ih]

private theorem rank_ignore_zero_row_col {L n : Type*} [Field L] [Fintype n] [DecidableEq n]
    (G : Matrix n n L) (x : n) (hrow : ∀ j, G x j = 0) (hcol : ∀ i, G i x = 0) :
    G.rank = (principal G ({x} : Finset n)ᶜ).rank := by
  let P : n → Prop := fun i => i ∈ ({x} : Finset n)
  let e := Equiv.sumCompl P
  let X : Finset n := ({x} : Finset n)ᶜ
  let g : {i // ¬ P i} ≃ ↥X :=
    Equiv.subtypeEquivRight (fun _ => Finset.mem_compl.symm)
  let e' : ({i // P i} ⊕ ↥X) ≃ n := (Equiv.sumCongr (Equiv.refl _) g.symm).trans e
  have hblock : G.submatrix e' e' =
      Matrix.fromBlocks (0 : Matrix {i // P i} {i // P i} L) 0 0 (principal G X) := by
    ext a b
    rcases a with a | a <;> rcases b with b | b
    · change G a.val b.val = 0
      rw [Finset.mem_singleton.mp a.property,hrow]
    · change G a.val b.val = 0
      rw [Finset.mem_singleton.mp a.property,hrow]
    · change G a.val b.val = 0
      rw [Finset.mem_singleton.mp b.property,hcol]
    · rfl
  have h := Matrix.rank_submatrix G e' e'
  rw [hblock,rank_fromBlocks_rect_diagonal,Matrix.rank_zero,zero_add] at h
  exact h.symm

private theorem rank_delete_paired_row (A : Matrix r (l ⊕ l) F) (a : r) :
    (pairedMixedMatrix (A.updateRow a 0)).rank =
      (principal (pairedMixedMatrix A) ({Sum.inl a} : Finset (PairVertex r l))ᶜ).rank := by
  let D := A.updateRow a 0
  let x : PairVertex r l := Sum.inl a
  let es := pairEdgeList r l
  let U := pairedMixedMatrix D
  let G := pairedMixedMatrix A
  have hmark (i j : PairVertex r l) (hi : i = x ∨ j = x) :
      ∀ p ∈ es, p.1 ≠ p.2 → (i,j) ≠ p ∧ (j,i) ≠ p := by
    intro p hp _
    obtain ⟨k,rfl⟩ := (mem_pairEdgeList_iff p).mp hp
    rcases hi with rfl | rfl
    · exact ⟨fun h => Sum.inl_ne_inr (congrArg Prod.fst h),
        fun h => Sum.inl_ne_inr (congrArg Prod.snd h)⟩
    · exact ⟨fun h => Sum.inl_ne_inr (congrArg Prod.snd h),
        fun h => Sum.inl_ne_inr (congrArg Prod.fst h)⟩
  have hr (j : PairVertex r l) : U x j = 0 := by
    change algebraMap _ _ (mixedEdgeMatrix (pairedConstant D) es x j) = 0
    rw [mixedEdgeMatrix_entry_eq_C_of_no_live_mark _ _ _ _ (hmark _ _ (Or.inl rfl))]
    have h0 : pairedConstant D x j = 0 := by
      rcases j with j | j <;> simp [pairedConstant,x,D,Matrix.updateRow_apply]
    rw [h0,map_zero,map_zero]
  have hc (i : PairVertex r l) : U i x = 0 := by
    change mixedFractionMatrix (pairedConstant D) es i x = 0
    rw [mixed_fraction_matrix_skew _ (pairedConstant_skew D) _ i x,
      show mixedFractionMatrix (pairedConstant D) es x i = 0 from hr i,neg_zero]
  have hentry (i j : PairVertex r l) (hi : i ≠ x) (hj : j ≠ x) :
      pairedConstant D i j = pairedConstant A i j := by
    rcases i with i | i <;> rcases j with j | j
    · rfl
    · have hh : i ≠ a := fun h => hi (congrArg Sum.inl h)
      simp [pairedConstant,D,Matrix.updateRow_apply,hh]
    · have hh : j ≠ a := fun h => hj (congrArg Sum.inl h)
      simp [pairedConstant,D,Matrix.updateRow_apply,hh]
    · rfl
  have heq : principal U ({x} : Finset (PairVertex r l))ᶜ =
      principal G ({x} : Finset (PairVertex r l))ᶜ := by
    ext i j
    change algebraMap _ _ (mixedEdgeMatrix (pairedConstant D) es i.val j.val) =
      algebraMap _ _ (mixedEdgeMatrix (pairedConstant A) es i.val j.val)
    rw [mixed_entry_congr_const _ _ _
      i.val j.val (hentry i.val j.val
        (fun h => Finset.mem_compl.mp i.property (Finset.mem_singleton.mpr h))
        (fun h => Finset.mem_compl.mp j.property (Finset.mem_singleton.mpr h)))]
  change U.rank = (principal G ({x} : Finset (PairVertex r l))ᶜ).rank
  rw [rank_ignore_zero_row_col U x hr hc,heq]

/-- An irreducible paired matrix cannot have a zero row coordinate on its
generic right kernel. A coloop would provide a rank-one constant summand. -/
theorem row_kernel_coordinate_ne_zero_of_irreducible (A : Matrix r (l ⊕ l) F)
    (hI : ∀ D E : Matrix r (l ⊕ l) F, A = D+E →
      pairedMatchingCount A = D.rank + pairedMatchingCount E → D.rank = 0)
    (a : r) : kernelCoordinate (pairedMixedMatrix A) (Sum.inl a) ≠ 0 := by
  let B := A.updateRow a 0
  let C := A-B
  have hA : A = C+B := by simp [C]
  have hrc : C.rank ≤ 1 := by
    let u : r → F := Pi.single a 1
    have hs : Submodule.span F (Set.range C.col) ≤ Submodule.span F {u} := by
      apply Submodule.span_le.mpr
      rintro _ ⟨j,rfl⟩
      apply Submodule.mem_span_singleton.mpr
      refine ⟨A a j,?_⟩
      funext i
      by_cases hi : i = a
      · subst i
        simp [C,B,u,Matrix.col,Matrix.updateRow_apply]
      · simp [C,B,u,Matrix.col,Matrix.updateRow_apply,hi]
    rw [Matrix.rank_eq_finrank_span_cols]
    refine (Submodule.finrank_mono hs).trans ?_
    simpa using (finrank_span_le_card ({u} : Set (r → F)))
  intro hz
  let G := pairedMixedMatrix A
  let x : PairVertex r l := Sum.inl a
  let X := ({x} : Finset (PairVertex r l))ᶜ
  have hs : ∀ i j, G i j = -G j i :=
    mixed_fraction_matrix_skew _ (pairedConstant_skew A) _
  have hltcol := (kernelCoordinate_eq_zero_iff_column_deletion_rank_lt G x).mp hz
  let e : {i // i ∉ ({x} : Finset (PairVertex r l))} ≃ ↥X :=
    Equiv.subtypeEquivRight (fun _ => Finset.mem_compl.symm)
  have hcols : (G.submatrix id (Subtype.val : {i // i ∉ ({x} : Finset (PairVertex r l))} → _)).rank =
      (G.submatrix id (Subtype.val : ↥X → _)).rank :=
    Matrix.rank_submatrix (G.submatrix id Subtype.val) (Equiv.refl _) e
  rw [hcols] at hltcol
  have hlt : (principal G X).rank < G.rank := lt_of_le_of_ne
    (Matrix.rank_submatrix_le G _ _) (fun he =>
      (ne_of_lt hltcol) ((principal_rank_eq_full_iff_column_rank_eq_full G hs X).mp he))
  have hB : (pairedMixedMatrix B).rank = (principal G X).rank := rank_delete_paired_row A a
  have hlt' : (pairedMixedMatrix B).rank < (pairedMixedMatrix A).rank := by
    rw [hB]
    exact hlt
  have hsub := paired_rank_subadditive_of_constant_summand C B
  rw [← hA] at hsub
  rw [paired_mixed_rank_eq_matchingCount A,paired_mixed_rank_eq_matchingCount B] at hlt' hsub
  have heq : pairedMatchingCount A = C.rank + pairedMatchingCount B := by omega
  have hc0 := hI C B hA heq
  omega

end MatchingRank
