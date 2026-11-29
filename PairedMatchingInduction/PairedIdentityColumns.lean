import NontrivialOddSeries
import PairedRankWitness

/-!
# Identity-column normal form supplies a mark-or-leaf cover

A full-row-rank matrix can be normalized by an invertible row operation.
Its unit columns represent the constant leaves needed for the
non-singleton series argument, while original pair marks cover all
column vertices.
-/

open Finset Matrix

namespace MatchingRank

variable {F r l n : Type*} [Field F]
  [Fintype r] [DecidableEq r] [Fintype n] [DecidableEq n]

omit [DecidableEq n] in
/-- An invertible row transformation makes some chosen columns the identity
when the input has full row rank. -/
theorem exists_identity_columns_of_full_row_rank (A : Matrix r n F)
    (hA : A.rank = Fintype.card r) :
    ∃ (R : Matrix r r F) (f : r ↪ n), R.det ≠ 0 ∧
      (R * A).submatrix id f = 1 := by
  have ht : Aᵀ.rank = Fintype.card r := by rwa [Matrix.rank_transpose]
  obtain ⟨f,hf⟩ := exists_nonsingular_row_restriction Aᵀ ht
  let B := A.submatrix id f
  have hBt : Bᵀ = Aᵀ.submatrix f id := rfl
  have hB : B.det ≠ 0 := by rw [← Matrix.det_transpose,hBt]; exact hf
  let R := B⁻¹
  have hRB : R * B = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hB)
  have hR : R.det ≠ 0 := by
    intro hzero
    have he := congrArg Matrix.det hRB
    rw [Matrix.det_mul,hzero,zero_mul,Matrix.det_one] at he
    exact zero_ne_one he
  refine ⟨R,f,hR,?_⟩
  rw [← hRB]
  apply Matrix.ext
  intro i j
  simp only [Matrix.submatrix_apply,Matrix.mul_apply,B,id_eq]

variable [Fintype l] [DecidableEq l]

/-- The original finite mark set of a paired representation. -/
def pairedMarkSet : Finset (PairVertex r l × PairVertex r l) :=
  (Finset.univ : Finset l).map (pairEdgeEmbedding r)

omit [Fintype r] [DecidableEq l] in
/-- A paired representation in identity-column normal form has the
mark-or-leaf cover. -/
theorem paired_mark_or_leaf_cover_of_identity_columns
    (A : Matrix r (l ⊕ l) F) (f : r ↪ (l ⊕ l)) (hA : A.submatrix id f = 1) :
    ∀ a : PairVertex r l, ∃ b : PairVertex r l, a ≠ b ∧
      ((a,b) ∈ pairedMarkSet ∨ (b,a) ∈ pairedMarkSet ∨
        (pairedConstant A a b ≠ 0 ∧
          ∀ z : PairVertex r l, z ≠ a → pairedConstant A b z = 0)) := by
  classical
  have hcol (i j : r) : A i (f j) = (1 : Matrix r r F) i j :=
    congrFun (congrFun hA i) j
  have hpair (j : l) : pairEdge r j ∈ (pairedMarkSet : Finset (PairVertex r l × PairVertex r l)) :=
    Finset.mem_map.mpr ⟨j,Finset.mem_univ _,rfl⟩
  rintro (i | (j | j))
  · refine ⟨Sum.inr (f i),Sum.inl_ne_inr,Or.inr (Or.inr ⟨?_,?_⟩)⟩
    · change A i (f i) ≠ 0
      rw [hcol,Matrix.one_apply_eq]
      exact one_ne_zero
    · rintro (j | j) hj
      · have hji : j ≠ i := fun h => hj (congrArg Sum.inl h)
        change -A j (f i) = 0
        rw [hcol,Matrix.one_apply_ne hji,neg_zero]
      · rfl
  · refine ⟨Sum.inr (Sum.inr j),?_,Or.inl (hpair j)⟩
    exact fun h => Sum.inl_ne_inr (Sum.inr.inj h)
  · refine ⟨Sum.inr (Sum.inl j),?_,Or.inr (Or.inl (hpair j))⟩
    exact fun h => Sum.inr_ne_inl (Sum.inr.inj h)

end MatchingRank
