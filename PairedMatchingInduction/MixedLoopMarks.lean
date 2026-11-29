import PairedSupportedRank

/-!
# Loop marks do not affect generic rank

A self-edge cannot be used by the all-edge determinant recurrence.
So loop marks can be dropped without changing any generic principal
nonsingularity or the resulting matrix rank.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

/-- Dropping all self-edges preserves the edge-deletion certificate. -/
theorem edgeDeletion_filter_nonloops_iff
    (A : Matrix n n F) (es : List (n × n)) (s : Finset n) :
    EdgeDeletion A (es.filter (fun e => decide (e.1 ≠ e.2))) s ↔
      EdgeDeletion A es s := by
  induction es generalizing s with
  | nil => rfl
  | cons p es ih =>
    rcases p with ⟨a,b⟩
    by_cases hab : a = b
    · simpa [List.filter_cons,EdgeDeletion,hab] using ih s
    · have hkeep : decide (a ≠ b) = true := decide_eq_true hab
      simp only [List.filter_cons,hkeep,if_true,EdgeDeletion,ih]

variable [Fintype n]

/-- Removing loop marks preserves the full generic rank. -/
theorem mixed_fraction_rank_filter_nonloops
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    (es : List (n × n)) :
    (mixedFractionMatrix A (es.filter (fun e => decide (e.1 ≠ e.2)))).rank =
      (mixedFractionMatrix A es).rank := by
  let ts := es.filter (fun e => decide (e.1 ≠ e.2))
  let G := mixedFractionMatrix A ts
  let H := mixedFractionMatrix A es
  have hdet (s : Finset n) : (principal G s).det ≠ 0 ↔ (principal H s).det ≠ 0 :=
    (mixed_fraction_det_iff_edgeDeletion A hd hs ts s).trans
      ((edgeDeletion_filter_nonloops_iff A es s).trans
        (mixed_fraction_det_iff_edgeDeletion A hd hs es s).symm)
  change G.rank = H.rank
  apply le_antisymm
  · obtain ⟨s,_,hc,hD⟩ := exists_full_rank_principal_superset G
      (mixed_fraction_matrix_skew A hs ts) ∅ (by rw [Matrix.det_isEmpty]; exact one_ne_zero)
    have hr := Matrix.rank_submatrix_le H (Subtype.val : ↥s → n) (Subtype.val : ↥s → n)
    change (principal H s).rank ≤ H.rank at hr
    rwa [Matrix.rank_of_det_ne_zero ((hdet s).mp hD),Fintype.card_coe,hc] at hr
  · obtain ⟨s,_,hc,hD⟩ := exists_full_rank_principal_superset H
      (mixed_fraction_matrix_skew A hs es) ∅ (by rw [Matrix.det_isEmpty]; exact one_ne_zero)
    have hr := Matrix.rank_submatrix_le G (Subtype.val : ↥s → n) (Subtype.val : ↥s → n)
    change (principal G s).rank ≤ G.rank at hr
    rwa [Matrix.rank_of_det_ne_zero ((hdet s).mpr hD),Fintype.card_coe,hc] at hr

/-- Generic rank depends only on which nonloop marks occur. -/
theorem mixed_fraction_rank_eq_of_nonloop_mark_mem_iff
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    {es ts : List (n × n)}
    (h : ∀ p : n × n, p.1 ≠ p.2 → (p ∈ es ↔ p ∈ ts)) :
    (mixedFractionMatrix A es).rank = (mixedFractionMatrix A ts).rank := by
  rw [← mixed_fraction_rank_filter_nonloops A hd hs es,
    ← mixed_fraction_rank_filter_nonloops A hd hs ts]
  apply mixed_fraction_rank_eq_of_edge_mem_iff A hd hs
  intro p
  simp only [List.mem_filter,decide_eq_true_eq]
  exact ⟨fun ⟨hp,hne⟩ => ⟨(h p hne).mp hp,hne⟩,
    fun ⟨hp,hne⟩ => ⟨(h p hne).mpr hp,hne⟩⟩

variable {r l : Type*} [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]

/-- The localized paired-rank theorem also permits unused loops in the
ambient mark list, since they do not change generic rank. -/
theorem paired_rank_eq_selected_of_exact_live_pair_marks
    (A : Matrix r (l ⊕ l) F) (J : Finset l)
    (es : List (PairVertex r l × PairVertex r l))
    (hmark : ∀ p, p.1 ≠ p.2 → (p ∈ es ↔ ∃ i ∈ J, p = pairEdge r i))
    (hzero : ∀ i : l, i ∉ J → ∀ a : r,
      A a (Sum.inl i) = 0 ∧ A a (Sum.inr i) = 0) :
    (mixedFractionMatrix (pairedConstant A) es).rank =
      (pairedMixedMatrix (selectedPairColumns A J)).rank := by
  rw [← mixed_fraction_rank_filter_nonloops (pairedConstant A)
    (pairedConstant_diag A) (pairedConstant_skew A) es]
  apply paired_rank_eq_selected_of_exact_pair_marks A J _ _ hzero
  intro p
  simp only [List.mem_filter,decide_eq_true_eq]
  constructor
  · exact fun ⟨h,hn⟩ => (hmark p hn).mp h
  · rintro ⟨i,hi,rfl⟩
    have hne : (pairEdge r i).1 ≠ (pairEdge r i).2 := by simp [pairEdge]
    exact ⟨(hmark _ hne).mpr ⟨i,hi,rfl⟩,hne⟩

end MatchingRank
