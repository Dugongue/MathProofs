import PairedRepresentation
import MaximalCliqueBlocks

/-!
# Extracting an independent pair family from mixed rank

A rank-realizing principal block can be chosen to include all marked column
vertices. The mixed determinant criterion then extracts a family of independent
pairs whose cardinality accounts exactly for the rank beyond those vertices.
-/

open Finset Matrix

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [Fintype l]
  [DecidableEq r] [DecidableEq l]

/-- Restrict the columns to both members of each pair in J. -/
abbrev selectedPairColumns (A : Matrix r (l ⊕ l) F) (J : Finset l) :
    Matrix r (↥J ⊕ ↥J) F :=
  A.submatrix id (Sum.map Subtype.val Subtype.val)

/-- The mixed bipartite matrix over the generic field of the pair variables. -/
noncomputable def pairedMixedMatrix (A : Matrix r (l ⊕ l) F) :=
  mixedFractionMatrix (pairedConstant A) (pairEdgeList r l)

omit [Fintype r] in
private theorem mapped_det_iff (A : Matrix r (l ⊕ l) F) (s : Finset (PairVertex r l)) :
    (principal (pairedMixedMatrix A) s).det ≠ 0 ↔
      (principal (mixedEdgeMatrix (pairedConstant A) (pairEdgeList r l)) s).det ≠ 0 := by
  let j : MvPolynomial (EdgeVariables (pairEdgeList r l)) F →+*
      FractionRing (MvPolynomial (EdgeVariables (pairEdgeList r l)) F) := algebraMap _ _
  change (j.mapMatrix (principal (mixedEdgeMatrix (pairedConstant A) (pairEdgeList r l)) s)).det ≠ 0 ↔ _
  rw [← RingHom.map_det]
  exact map_ne_zero_iff j (IsFractionRing.injective (MvPolynomial (EdgeVariables (pairEdgeList r l)) F)
    (FractionRing (MvPolynomial (EdgeVariables (pairEdgeList r l)) F)))

omit [Fintype r] in
private theorem used_pair_left_iff
    (M : Finset (PairVertex r l × PairVertex r l))
    (hM : ∀ e ∈ M, e ∈ pairEdgeList r l) (i : l) :
    Sum.inr (Sum.inl i) ∈ M.biUnion markedEndpoints ↔ pairEdge r i ∈ M := by
  constructor
  · intro h
    obtain ⟨e,he,hend⟩ := Finset.mem_biUnion.mp h
    obtain ⟨j,rfl⟩ := (mem_pairEdgeList_iff e).mp (hM e he)
    have h' : i = j := by simpa [markedEndpoints,pairEdge] using hend
    rwa [h']
  · intro h
    exact Finset.mem_biUnion.mpr ⟨pairEdge r i,h,by simp [markedEndpoints,pairEdge]⟩

omit [Fintype r] in
private theorem used_pair_right_iff
    (M : Finset (PairVertex r l × PairVertex r l))
    (hM : ∀ e ∈ M, e ∈ pairEdgeList r l) (i : l) :
    Sum.inr (Sum.inr i) ∈ M.biUnion markedEndpoints ↔ pairEdge r i ∈ M := by
  constructor
  · intro h
    obtain ⟨e,he,hend⟩ := Finset.mem_biUnion.mp h
    obtain ⟨j,rfl⟩ := (mem_pairEdgeList_iff e).mp (hM e he)
    have h' : i = j := by simpa [markedEndpoints,pairEdge] using hend
    rwa [h']
  · intro h
    exact Finset.mem_biUnion.mpr ⟨pairEdge r i,h,by simp [markedEndpoints,pairEdge]⟩

omit [Fintype r] in
private theorem row_not_in_used
    (M : Finset (PairVertex r l × PairVertex r l))
    (hM : ∀ e ∈ M, e ∈ pairEdgeList r l) (a : r) :
    Sum.inl a ∉ M.biUnion markedEndpoints := by
  intro h
  obtain ⟨e,he,hend⟩ := Finset.mem_biUnion.mp h
  obtain ⟨j,rfl⟩ := (mem_pairEdgeList_iff e).mp (hM e he)
  simp [markedEndpoints,pairEdge] at hend

private def finsetEqIndex {s t : Finset l} (h : s = t) : ↥s ≃ ↥t := by
  subst t
  exact Equiv.refl _

omit [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l] in
@[simp] private theorem finsetEqIndex_val {s t : Finset l} (h : s = t) (x : ↥s) :
    (finsetEqIndex h x).val = x.val := by subst t; rfl

private noncomputable def doubleIndex (S : Finset (l ⊕ l)) (J : Finset l)
    (hl : leftPart S = J) (hr : rightPart S = J) : (↥J ⊕ ↥J) ≃ ↥S :=
  (Equiv.sumCongr (finsetEqIndex hl.symm) (finsetEqIndex hr.symm)).trans (sumPartIndex S)

omit [Fintype r] [DecidableEq r] in
private theorem doubleIndex_val (S : Finset (l ⊕ l)) (J : Finset l)
    (hl : leftPart S = J) (hr : rightPart S = J) (x : ↥J ⊕ ↥J) :
    (doubleIndex S J hl hr x).val = Sum.map Subtype.val Subtype.val x := by
  cases x <;> simp [doubleIndex]

/-- The mixed rank equals the number of column vertices plus twice the size of
some independent family of pairs. -/
theorem paired_mixed_rank_has_independent_witness (A : Matrix r (l ⊕ l) F) :
    ∃ J : Finset l, (selectedPairColumns A J).rank = 2*J.card ∧
      (pairedMixedMatrix A).rank = 2*Fintype.card l+2*J.card := by
  classical
  let K := pairedConstant A
  let E := pairEdgeList r l
  let G := pairedMixedMatrix A
  let V := pairSupport r (Finset.univ : Finset l)
  have hKdiag : ∀ x, K x x = 0 := pairedConstant_diag A
  have hKskew : ∀ x y, K x y = -K y x := pairedConstant_skew A
  have hGskew (x y : PairVertex r l) : G x y = -G y x := by
    change algebraMap _ _ (mixedEdgeMatrix K E x y) = -algebraMap _ _ (mixedEdgeMatrix K E y x)
    rw [mixedEdgeMatrix_skew K hKskew E x y, map_neg]
  let criterion := mixed_edge_det_nonzero_iff_exists_markedMatching K hKdiag hKskew E
  have hV : (principal (mixedEdgeMatrix K E) V).det ≠ 0 := by
    apply (criterion V).mpr
    let N := (Finset.univ : Finset l).map (pairEdgeEmbedding r)
    have hN := pairSelection_is_perfect (r := r) (Finset.univ : Finset l)
    refine ⟨N,hN.1,?_⟩
    rw [hN.2, Finset.sdiff_self, Matrix.det_isEmpty]
    exact one_ne_zero
  obtain ⟨S,hVS,hcardS,hS⟩ := exists_full_rank_principal_superset G hGskew V
    ((mapped_det_iff A V).mpr hV)
  obtain ⟨M,hM,hdet⟩ := (criterion S).mp ((mapped_det_iff A S).mp hS)
  let W := S \ M.biUnion markedEndpoints
  let J : Finset l := Finset.univ.filter (fun i => pairEdge r i ∉ M)
  have hMl : ∀ e ∈ M, e ∈ pairEdgeList r l := fun e he => (hM.1 e he).1
  have hsCol (x : l ⊕ l) : Sum.inr x ∈ S := by
    apply hVS
    cases x <;> simp [V]
  have hScol : rightPart S = Finset.univ := by
    apply Finset.eq_univ_iff_forall.mpr
    intro x
    exact (mem_rightPart S x).2 (hsCol x)
  have hWrow : leftPart W = leftPart S := by
    ext a
    simp [W, row_not_in_used M hMl a]
  have hWcol₁ : leftPart (rightPart W) = J := by
    ext a
    simp [W,J,hsCol,used_pair_left_iff M hMl]
  have hWcol₂ : rightPart (rightPart W) = J := by
    ext a
    simp [W,J,hsCol,used_pair_right_iff M hMl]
  have hwcard : (rightPart W).card = 2*J.card := by
    rw [card_sum_parts (rightPart W), hWcol₁, hWcol₂]
    omega
  have hslice := (pairedConstant_principal_det_ne_zero_iff A W).mp hdet
  let e := doubleIndex (rightPart W) J hWcol₁ hWcol₂
  let B := pairedSlice A W
  let D := selectedPairColumns A J
  have hEq : B.submatrix id e = D.submatrix (Subtype.val : ↥(leftPart W) → r) id := by
    apply Matrix.ext
    intro i j
    exact congrArg (A i.val) (doubleIndex_val (rightPart W) J hWcol₁ hWcol₂ j)
  have hr := Matrix.rank_submatrix_le D (Subtype.val : ↥(leftPart W) → r) id
  have he : (B.submatrix id e).rank = B.rank := Matrix.rank_submatrix B (Equiv.refl _) e
  rw [← hEq, he] at hr
  have hlow : 2*J.card ≤ D.rank := by
    rw [← hwcard, ← hslice.2]
    exact hr
  have hhigh := Matrix.rank_le_card_width D
  rw [Fintype.card_sum, Fintype.card_coe] at hhigh
  have hDhigh : D.rank ≤ 2*J.card := by omega
  refine ⟨J, le_antisymm hDhigh hlow, ?_⟩
  have hfinal := card_sum_parts S
  rw [hScol, Finset.card_univ, Fintype.card_sum, ← hWrow, hslice.1, hwcard] at hfinal
  change G.rank = _
  omega

omit [Fintype r] [Fintype l] in
private def rowSupport (R : Finset r) : Finset (PairVertex r l) :=
  R.map ⟨Sum.inl,Sum.inl_injective⟩

omit [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l] in
@[simp] private theorem mem_rowSupport_inl (R : Finset r) (a : r) :
    Sum.inl a ∈ (rowSupport (l := l) R) ↔ a ∈ R := by
  simp [rowSupport]

omit [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l] in
@[simp] private theorem not_mem_rowSupport_inr (R : Finset r) (a : l ⊕ l) :
    Sum.inr a ∉ (rowSupport (l := l) R) := by
  simp [rowSupport]

/-- Every independent family of pairs contributes twice its cardinality beyond all
the column vertices to the rank of the mixed bipartite matrix. -/
theorem paired_mixed_rank_ge_of_full_pair_columns (A : Matrix r (l ⊕ l) F)
    (J : Finset l) (hJ : (selectedPairColumns A J).rank = 2*J.card) :
    2*Fintype.card l+2*J.card ≤ (pairedMixedMatrix A).rank := by
  classical
  let C := selectedPairColumns A J
  have hcols : Fintype.card (↥J ⊕ ↥J) = 2*J.card := by
    rw [Fintype.card_sum, Fintype.card_coe]
    omega
  obtain ⟨g,hg⟩ := exists_nonsingular_row_restriction C (hJ.trans hcols.symm)
  let R := Finset.univ.map g
  let V := pairSupport r (Finset.univ : Finset l)
  let S := rowSupport (l := l) R ∪ V
  let T := pairSupport r Jᶜ
  let W := S \ T
  have hSR : leftPart S = R := by
    ext a
    simp [S,V]
  have hsCol (a : l ⊕ l) : Sum.inr a ∈ S := by
    apply Finset.mem_union_right
    cases a <;> simp [V]
  have hSV : rightPart S = Finset.univ := by
    apply Finset.eq_univ_iff_forall.mpr
    intro a
    exact (mem_rightPart S a).2 (hsCol a)
  have hWL : leftPart W = R := by
    ext a
    simp [W,T,S,V]
  have hWR₁ : leftPart (rightPart W) = J := by
    ext a
    simp [W,T,hsCol]
  have hWR₂ : rightPart (rightPart W) = J := by
    ext a
    simp [W,T,hsCol]
  have hRcard : R.card = 2*J.card := by
    rw [show R = Finset.univ.map g from rfl,Finset.card_map,Finset.card_univ,hcols]
  have hWright : (rightPart W).card = 2*J.card := by
    rw [card_sum_parts (rightPart W), hWR₁,hWR₂]
    omega
  let e₀ : (↥J ⊕ ↥J) ≃ ↥R :=
    Equiv.ofBijective (fun i => ⟨g i,Finset.mem_map.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩) <| by
      constructor
      · intro a b h
        exact g.injective (congrArg (fun z : ↥R => z.val) h)
      · intro w
        obtain ⟨i,_,hi⟩ := Finset.mem_map.mp w.property
        exact ⟨i,Subtype.ext hi⟩
  let eR := e₀.trans (finsetEqIndex hWL.symm)
  let eC := doubleIndex (rightPart W) J hWR₁ hWR₂
  let B := pairedSlice A W
  have hER (a : ↥J ⊕ ↥J) : (eR a).val = g a := by simp [eR]; rfl
  have hB : B.submatrix eR eC = C.submatrix g id := by
    apply Matrix.ext
    intro i j
    change A (eR i).val (eC j).val = A (g i) (Sum.map Subtype.val Subtype.val j)
    rw [hER,doubleIndex_val]
  have hr := Matrix.rank_submatrix B eR eC
  rw [hB, Matrix.rank_of_det_ne_zero hg,hcols] at hr
  have hconst : (principal (pairedConstant A) W).det ≠ 0 := by
    apply (pairedConstant_principal_det_ne_zero_iff A W).mpr
    constructor
    · rw [hWL,hRcard,hWright]
    · change B.rank = (rightPart W).card
      rw [hWright]
      exact hr.symm
  let es := pairEdgeList r l
  let M := Jᶜ.map (pairEdgeEmbedding r)
  have hmark := pairSelection_is_perfect (r := r) Jᶜ
  have hT : T ⊆ S := by
    intro a ha
    rcases a with a | a
    · exact (not_mem_pairSupport_row Jᶜ a ha).elim
    · exact hsCol a
  have hM : IsMarkedMatching es S M := by
    refine ⟨fun e he => ?_,hmark.1.2⟩
    have h := hmark.1.1 e he
    exact ⟨h.1,h.2.1,h.2.2.trans hT⟩
  have hdet : (principal (mixedEdgeMatrix (pairedConstant A) es) S).det ≠ 0 := by
    apply (mixed_edge_det_nonzero_iff_exists_markedMatching (pairedConstant A)
      (pairedConstant_diag A) (pairedConstant_skew A) es S).mpr
    refine ⟨M,hM,?_⟩
    rw [hmark.2]
    exact hconst
  have hRank := Matrix.rank_submatrix_le (pairedMixedMatrix A)
    (Subtype.val : ↥S → PairVertex r l) (Subtype.val : ↥S → PairVertex r l)
  rw [Matrix.rank_of_det_ne_zero ((mapped_det_iff A S).mpr hdet), Fintype.card_coe] at hRank
  have hS := card_sum_parts S
  rw [hSR,hRcard,hSV,Finset.card_univ,Fintype.card_sum] at hS
  omega

/-- The rank formula for linear matroid matching, with an independent maximizer of
the selected pairs. This is Geelen–Iwata, Theorem 4.1. -/
theorem paired_mixed_rank_of_maximum_independent_pairs (A : Matrix r (l ⊕ l) F) :
    ∃ J : Finset l, LinearIndependent F (selectedPairColumns A J).col ∧
      (pairedMixedMatrix A).rank = 2*Fintype.card l+2*J.card ∧
      ∀ I : Finset l, LinearIndependent F (selectedPairColumns A I).col → I.card ≤ J.card := by
  obtain ⟨J,hJ,hR⟩ := paired_mixed_rank_has_independent_witness A
  have hcard (S : Finset l) : Fintype.card (↥S ⊕ ↥S) = 2*S.card := by
    rw [Fintype.card_sum,Fintype.card_coe]
    omega
  refine ⟨J,(full_column_rank_iff_independent _).mp (hJ.trans (hcard J).symm),hR,?_⟩
  intro I hI
  have hrank := (full_column_rank_iff_independent _).mpr hI
  rw [hcard I] at hrank
  have h := paired_mixed_rank_ge_of_full_pair_columns A I hrank
  rw [hR] at h
  omega

end MatchingRank
