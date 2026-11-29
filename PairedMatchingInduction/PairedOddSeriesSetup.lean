import PairedNormalization

/-!
# Odd-series data for an irreducible paired normal form

The original paired rank and principal avoidance are unchanged when
the original mark list is viewed as a finite set. This feeds the
non-singleton odd-class theorem using the identity-column leaves.
-/

open Finset Matrix

namespace MatchingRank

variable {F : Type*} [Field F] {r l : Type}
  [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]

/-- A full-rank nonsingular principal minor avoiding a given vertex proves
that vertex is no coloop. -/
theorem kernelCoordinate_ne_zero_of_full_principal_avoidance
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n F) (i : n) (s : Finset n) (hi : i ∉ s)
    (hcard : s.card = A.rank) (hdet : (principal A s).det ≠ 0) :
    kernelCoordinate A i ≠ 0 := by
  intro hz
  have hdrop := (kernelCoordinate_eq_zero_iff_column_deletion_rank_lt A i).mp hz
  let e : ↥s → {x // x ∉ ({i} : Finset n)} := fun a =>
    ⟨a.val,fun ha => hi (Finset.mem_singleton.mp ha ▸ a.property)⟩
  let B := A.submatrix id (Subtype.val : {x // x ∉ ({i} : Finset n)} → n)
  have hle := Matrix.rank_submatrix_le B (Subtype.val : ↥s → n) e
  change (principal A s).rank ≤ B.rank at hle
  rw [Matrix.rank_of_det_ne_zero hdet,Fintype.card_coe,hcard] at hle
  exact (not_lt_of_ge hle) hdrop

omit [Fintype r] [DecidableEq r] in
/-- The finite-set and enumerated-list forms of the original pair marks
have the same membership. -/
theorem mem_pairedMarkSet_toList_iff
    (p : PairVertex r l × PairVertex r l) :
    p ∈ (pairedMarkSet : Finset (PairVertex r l × PairVertex r l)).toList ↔
      p ∈ pairEdgeList r l := by
  simp [pairedMarkSet,Finset.mem_map,mem_pairEdgeList_iff]

/-- For an irreducible normalized matrix with rank-two pairs and positive
matching count, actual rank-saturated odd-series data exist. -/
theorem exists_paired_odd_series_of_identity_columns
    (A : Matrix r (l ⊕ l) F) (f : r ↪ (l ⊕ l)) (hA : A.submatrix id f = 1)
    (hpair : ∀ i : l, (selectedPairColumns A {i}).rank = 2)
    (hpos : 0 < pairedMatchingCount A)
    (hirr : ∀ B C : Matrix r (l ⊕ l) F, A = B+C →
      pairedMatchingCount A = B.rank + pairedMatchingCount C → B.rank = 0) :
    ∃ (S : Finset (PairVertex r l × PairVertex r l)) (x : PairVertex r l)
      (X : Finset (PairVertex r l)),
      pairedMarkSet ⊆ S ∧
      (mixedFractionMatrix (pairedConstant A) S.toList).rank = (pairedMixedMatrix A).rank ∧
      (∀ a, kernelCoordinate (mixedFractionMatrix (pairedConstant A) S.toList) a ≠ 0) ∧
      (∀ a b : PairVertex r l, a ≠ b →
        ((a,b) ∈ S ↔
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix (pairedConstant A) S.toList)) a =
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix (pairedConstant A) S.toList)) b)) ∧
      (∀ a, a ∈ X ↔
        Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix (pairedConstant A) S.toList)) a =
        Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix (pairedConstant A) S.toList)) x) ∧
      Odd X.card ∧ 3 ≤ X.card ∧
      ((mixedFractionMatrix (pairedConstant A) S.toList).submatrix id
        (Subtype.val : ↥Xᶜ → PairVertex r l)).rank =
        (principal (mixedFractionMatrix (pairedConstant A) S.toList) Xᶜ).rank := by
  let E : Finset (PairVertex r l × PairVertex r l) := pairedMarkSet
  let M := pairedMixedMatrix A
  let U := mixedFractionMatrix (pairedConstant A) E.toList
  have hRank : U.rank = M.rank :=
    mixed_fraction_rank_eq_of_edge_mem_iff (pairedConstant A)
      (pairedConstant_diag A) (pairedConstant_skew A) mem_pairedMarkSet_toList_iff
  have hM : ∀ a, kernelCoordinate M a ≠ 0 :=
    paired_no_coloop_of_irreducible_nonzero_columns A hirr
      (paired_nonzero_columns_of_full_pair_ranks A hpair)
  have hs : ∀ a b, M a b = -M b a :=
    mixed_fraction_matrix_skew (pairedConstant A) (pairedConstant_skew A) (pairEdgeList r l)
  have havoidM (a : PairVertex r l) :
      ∃ s : Finset (PairVertex r l), a ∉ s ∧ s.card = M.rank ∧
        (principal M s).det ≠ 0 :=
    exists_avoiding_principal_of_kernelCoordinate_ne_zero M hs a (hM a)
  have havoidU := preserves_principal_avoidance_of_rank_preserving_mark_extension
    (pairedConstant A) (pairedConstant_diag A) (pairedConstant_skew A)
    (fun e => (mem_pairedMarkSet_toList_iff e).mpr) hRank.symm havoidM
  have hU (a : PairVertex r l) : kernelCoordinate U a ≠ 0 := by
    obtain ⟨s,ha,hcard,hdet⟩ := havoidU a
    exact kernelCoordinate_ne_zero_of_full_principal_avoidance U a s ha hcard hdet
  have hsing : U.rank < Fintype.card (PairVertex r l) := by
    obtain ⟨J,_,hr,_⟩ := paired_mixed_rank_of_maximum_independent_pairs A
    rw [paired_mixed_rank_eq_matchingCount] at hr
    have hc : 0 < J.card := by omega
    obtain ⟨j,_⟩ := Finset.card_pos.mp hc
    let u : PairVertex r l := Sum.inr (Sum.inl j)
    have hlt := Matrix.rank_le_card_width U
    refine lt_of_le_of_ne hlt (fun he => hU u ?_)
    have hd := det_ne_zero_of_rank_card U he
    have hker : LinearMap.ker U.mulVecLin = ⊥ :=
      LinearMap.ker_eq_bot.mpr
        (Matrix.mulVec_injective_iff_isUnit.mpr
          ((Matrix.isUnit_iff_isUnit_det U).mpr (isUnit_iff_ne_zero.mpr hd)))
    apply LinearMap.ext
    intro v
    have hv : v.val = 0 := by
      let w : PairVertex r l → _ := v.val
      have hmem : w ∈ LinearMap.ker U.mulVecLin := v.property
      rw [hker] at hmem
      exact (Submodule.mem_bot _).mp hmem
    change v.val u = 0
    exact congrFun hv u
  obtain ⟨S,x,X,hES,hR,hno,hmark,hX,hodd,hlarge,hborder⟩ :=
    exists_nontrivial_odd_series_class_of_mark_or_leaf_cover
      (pairedConstant A) (pairedConstant_diag A) (pairedConstant_skew A) E hU hsing
      (paired_mark_or_leaf_cover_of_identity_columns A f hA)
  exact ⟨S,x,X,hES,hR.trans hRank,hno,hmark,hX,hodd,hlarge,hborder⟩

end MatchingRank
