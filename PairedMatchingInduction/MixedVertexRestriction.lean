import PairedIrreducibleKernel

/-!
# Removing isolated vertices from a mixed matrix

Reindexing by an embedding transports the all-edge determinant criterion.
Zero rows outside its image cannot occur in a maximal nonsingular
principal block, so the generic rank is preserved.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n d F : Type*} [DecidableEq n] [DecidableEq d] [Field F]

/-- Mapped edge deletion is equivalent to edge deletion before mapping
the vertex and principal index sets. -/
theorem edgeDeletion_map_vertices_iff
    (A : Matrix n n F) (g : d ↪ n) (es : List (d × d)) (s : Finset d) :
    EdgeDeletion A (es.map (Prod.map g g)) (s.map g) ↔
      EdgeDeletion (A.submatrix g g) es s := by
  induction es generalizing s with
  | nil =>
    change (principal A (s.map g)).det ≠ 0 ↔ (principal (A.submatrix g g) s).det ≠ 0
    let e : ↥s ≃ ↥(s.map g) := Finset.equivMap g s
    have he : (principal A (s.map g)).submatrix e e = principal (A.submatrix g g) s := by
      apply Matrix.ext
      intro i j
      rfl
    rw [← he, Matrix.det_submatrix_equiv_self]
  | cons p es ih =>
    rcases p with ⟨a,b⟩
    change (EdgeDeletion A (es.map (Prod.map g g)) (s.map g) ∨
      (g a ≠ g b ∧ g a ∈ s.map g ∧ g b ∈ s.map g ∧
        EdgeDeletion A (es.map (Prod.map g g)) (((s.map g).erase (g a)).erase (g b)))) ↔
      (EdgeDeletion (A.submatrix g g) es s ∨
        (a ≠ b ∧ a ∈ s ∧ b ∈ s ∧ EdgeDeletion (A.submatrix g g) es ((s.erase a).erase b)))
    have he : (((s.map g).erase (g a)).erase (g b)) = ((s.erase a).erase b).map g := by
      simp only [Finset.map_erase]
    rw [he,ih s,ih ((s.erase a).erase b)]
    simp only [g.injective.ne_iff,Finset.mem_map']

/-- Nonzero generic principal determinants are preserved under an
embedding of the complete marked input. -/
theorem mixed_fraction_det_map_vertices_iff
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    (g : d ↪ n) (es : List (d × d)) (s : Finset d) :
    (principal (mixedFractionMatrix A (es.map (Prod.map g g))) (s.map g)).det ≠ 0 ↔
      (principal (mixedFractionMatrix (A.submatrix g g) es) s).det ≠ 0 := by
  rw [mixed_fraction_det_iff_edgeDeletion A hd hs,
    mixed_fraction_det_iff_edgeDeletion (A.submatrix g g)
      (fun i => hd (g i)) (fun i j => hs (g i) (g j)),
    edgeDeletion_map_vertices_iff]

variable [Fintype n] [Fintype d]

/-- Mapped marks and isolated complementary vertices have the same
generic rank as the restricted mixed matrix. -/
theorem mixed_fraction_rank_eq_of_isolated_outside_embedding
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    (g : d ↪ n) (es : List (d × d))
    (hzero : ∀ i : n, i ∉ Set.range g → ∀ j : n, A i j = 0) :
    (mixedFractionMatrix A (es.map (Prod.map g g))).rank =
      (mixedFractionMatrix (A.submatrix g g) es).rank := by
  classical
  let E := es.map (Prod.map g g)
  let A' := A.submatrix g g
  let M := mixedFractionMatrix A E
  let N := mixedFractionMatrix A' es
  have hdM : ∀ i j, M i j = -M j i := mixed_fraction_matrix_skew _ hs E
  have hdN : ∀ i j, N i j = -N j i :=
    mixed_fraction_matrix_skew _ (fun i j => hs (g i) (g j)) es
  have hrow (i : n) (hi : i ∉ Set.range g) (j : n) : M i j = 0 := by
    change algebraMap _ _ (mixedEdgeMatrix A E i j) = 0
    rw [mixedEdgeMatrix_entry_eq_C_of_no_live_mark A E i j]
    · rw [hzero i hi j,map_zero,map_zero]
    · intro p hp _
      obtain ⟨q,_,rfl⟩ := List.mem_map.mp hp
      exact ⟨fun he => hi ⟨q.1,(congrArg Prod.fst he).symm⟩,
        fun he => hi ⟨q.2,(congrArg Prod.snd he).symm⟩⟩
  change M.rank = N.rank
  apply le_antisymm
  · obtain ⟨T,_,hc,hdet⟩ := exists_full_rank_principal_superset M hdM ∅
      (by rw [Matrix.det_isEmpty]; exact one_ne_zero)
    have hT (i : n) (hi : i ∈ T) : i ∈ Set.range g := by
      by_contra h
      exact hdet (Matrix.det_eq_zero_of_row_eq_zero ⟨i,hi⟩ (fun j => hrow i h j.val))
    let S := (Finset.univ : Finset d).filter (fun i => g i ∈ T)
    have hST : S.map g = T := by
      ext i
      constructor
      · intro hi
        obtain ⟨j,hj,rfl⟩ := Finset.mem_map.mp hi
        exact (Finset.mem_filter.mp hj).2
      · intro hi
        obtain ⟨j,rfl⟩ := hT i hi
        exact Finset.mem_map.mpr ⟨j,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hi⟩,rfl⟩
    have hSdet : (principal N S).det ≠ 0 := by
      apply (mixed_fraction_det_map_vertices_iff A hd hs g es S).mp
      change (principal M (S.map g)).det ≠ 0
      rwa [hST]
    have hS := Matrix.rank_submatrix_le N (Subtype.val : ↥S → d) (Subtype.val : ↥S → d)
    change (principal N S).rank ≤ N.rank at hS
    rw [Matrix.rank_of_det_ne_zero hSdet,Fintype.card_coe] at hS
    rwa [← hc,← hST,Finset.card_map]
  · obtain ⟨S,_,hc,hdet⟩ := exists_full_rank_principal_superset N hdN ∅
      (by rw [Matrix.det_isEmpty]; exact one_ne_zero)
    let T := S.map g
    have hTdet : (principal M T).det ≠ 0 :=
      (mixed_fraction_det_map_vertices_iff A hd hs g es S).mpr hdet
    have hT := Matrix.rank_submatrix_le M (Subtype.val : ↥T → n) (Subtype.val : ↥T → n)
    change (principal M T).rank ≤ M.rank at hT
    rwa [Matrix.rank_of_det_ne_zero hTdet,Fintype.card_coe,Finset.card_map,hc] at hT

end MatchingRank
