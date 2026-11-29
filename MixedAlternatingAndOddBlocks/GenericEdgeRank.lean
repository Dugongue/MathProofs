import MaximalCliqueBlocks
import PrincipalBasisGrowth

/-!
# Exact change of generic rank under a new marked edge

The two determinant branches give the exact maximum of the old rank and the
rank on the deleted-endpoint principal block plus two. All statements hold
over arbitrary fields and use genuinely fresh variable positions.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

omit [Fintype n] in
theorem mixed_fraction_det_iff_edgeDeletion (A : Matrix n n F)
    (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    (es : List (n × n)) (s : Finset n) :
    (principal (mixedFractionMatrix A es) s).det ≠ 0 ↔ EdgeDeletion A es s := by
  let j : MvPolynomial (EdgeVariables es) F →+*
      FractionRing (MvPolynomial (EdgeVariables es) F) := algebraMap _ _
  change (j.mapMatrix (principal (mixedEdgeMatrix A es) s)).det ≠ 0 ↔ _
  rw [← RingHom.map_det, map_ne_zero_iff j
    (IsFractionRing.injective (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F)))]
  exact mixed_edge_det_nonzero_iff A hd hs es s

omit [Fintype n] in
theorem mixed_fraction_matrix_skew (A : Matrix n n F) (hs : ∀ i j, A i j = -A j i)
    (es : List (n × n)) (i j : n) :
    mixedFractionMatrix A es i j = -mixedFractionMatrix A es j i := by
  change algebraMap _ _ (mixedEdgeMatrix A es i j) = -algebraMap _ _ (mixedEdgeMatrix A es j i)
  rw [mixedEdgeMatrix_skew A hs es i j,map_neg]

private theorem exists_principal_finset_full_rank {R : Type*} [Field R] (A : Matrix n n R)
    (hs : ∀ i j, A i j = -A j i) :
    ∃ s : Finset n, s.card = A.rank ∧ (principal A s).det ≠ 0 := by
  have he : (principal A ∅).det ≠ 0 := by
    rw [Matrix.det_isEmpty]
    exact one_ne_zero
  obtain ⟨s,_,hr,hd⟩ := exists_full_rank_principal_superset A hs ∅ he
  exact ⟨s,hr,hd⟩

omit [Fintype n] [DecidableEq n] in
private theorem principal_rank_mono {R : Type*} [Field R] (A : Matrix n n R)
    {s t : Finset n} (h : s ⊆ t) : (principal A s).rank ≤ (principal A t).rank := by
  let e : ↥s → ↥t := fun i => ⟨i.val,h i.property⟩
  exact Matrix.rank_submatrix_le (principal A t) e e

omit [Fintype n] in
private theorem exists_principal_finset_within_full_rank {R : Type*} [Field R] (A : Matrix n n R)
    (hs : ∀ i j, A i j = -A j i) (U : Finset n) :
    ∃ s : Finset n, s ⊆ U ∧ s.card = (principal A U).rank ∧ (principal A s).det ≠ 0 := by
  let H := principal A U
  obtain ⟨s,hr,hd⟩ := exists_principal_finset_full_rank H (fun i j => hs i.val j.val)
  let f : ↥U ↪ n := ⟨Subtype.val,Subtype.val_injective⟩
  let t := s.map f
  have hsub : t ⊆ U := by
    intro i hi
    obtain ⟨j,_,rfl⟩ := Finset.mem_map.mp hi
    exact j.property
  let e : ↥s ≃ ↥t := Finset.equivMap f s
  have heq : (principal A t).submatrix e e = principal H s := by
    apply Matrix.ext
    intro i j
    rfl
  rw [← heq, Matrix.det_submatrix_equiv_self] at hd
  exact ⟨t,hsub,(Finset.card_map f).trans hr,hd⟩

/-- The exact rank recurrence for prepending an independent marked edge. -/
theorem mixed_fraction_rank_cons_edge (A : Matrix n n F)
    (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    (es : List (n × n)) {a b : n} (hab : a ≠ b) :
    (mixedFractionMatrix A ((a,b)::es)).rank =
      max (mixedFractionMatrix A es).rank
        ((principal (mixedFractionMatrix A es) ((Finset.univ.erase a).erase b)).rank+2) := by
  let P := mixedFractionMatrix A es
  let Q := mixedFractionMatrix A ((a,b)::es)
  let U := ((Finset.univ : Finset n).erase a).erase b
  let hP := mixed_fraction_det_iff_edgeDeletion A hd hs es
  let hQ := mixed_fraction_det_iff_edgeDeletion A hd hs ((a,b)::es)
  have hsP := mixed_fraction_matrix_skew A hs es
  have hsQ := mixed_fraction_matrix_skew A hs ((a,b)::es)
  change Q.rank = max P.rank ((principal P U).rank+2)
  apply le_antisymm
  · obtain ⟨s,hcard,hdet⟩ := exists_principal_finset_full_rank Q hsQ
    have h := (hQ s).mp hdet
    change EdgeDeletion A es s ∨ _ at h
    rcases h with (h | ⟨hne,ha,hb,h⟩)
    · have hr := Matrix.rank_submatrix_le P (Subtype.val : ↥s → n) (Subtype.val : ↥s → n)
      rw [Matrix.rank_of_det_ne_zero ((hP s).mpr h), Fintype.card_coe,hcard] at hr
      exact hr.trans (le_max_left _ _)
    · let t := (s.erase a).erase b
      have htu : t ⊆ U := by
        intro i hi
        have h₁ := Finset.mem_erase.mp hi
        have h₂ := Finset.mem_erase.mp h₁.2
        exact Finset.mem_erase.mpr ⟨h₁.1,Finset.mem_erase.mpr ⟨h₂.1,Finset.mem_univ _⟩⟩
      have ht : (principal P t).det ≠ 0 := (hP t).mpr h
      have hle := principal_rank_mono P htu
      rw [Matrix.rank_of_det_ne_zero ht,Fintype.card_coe] at hle
      have hb' : b ∈ s.erase a := Finset.mem_erase.mpr ⟨hab.symm,hb⟩
      have htcard : t.card = s.card-1-1 := by
        change ((s.erase a).erase b).card = _
        rw [Finset.card_erase_of_mem hb',Finset.card_erase_of_mem ha]
      have : Q.rank ≤ (principal P U).rank+2 := by omega
      exact this.trans (le_max_right _ _)
  · apply max_le
    · obtain ⟨s,hcard,hdet⟩ := exists_principal_finset_full_rank P hsP
      have h : (principal Q s).det ≠ 0 := (hQ s).mpr (Or.inl ((hP s).mp hdet))
      have hr := Matrix.rank_submatrix_le Q (Subtype.val : ↥s → n) (Subtype.val : ↥s → n)
      rw [Matrix.rank_of_det_ne_zero h,Fintype.card_coe,hcard] at hr
      exact hr
    · obtain ⟨t,ht,hcard,hdet⟩ := exists_principal_finset_within_full_rank P hsP U
      have ha : a ∉ t := fun ha =>
        (Finset.mem_erase.mp (Finset.mem_erase.mp (ht ha)).2).1 rfl
      have hb : b ∉ t := fun hb => (Finset.mem_erase.mp (ht hb)).1 rfl
      let s := insert a (insert b t)
      have ha' : a ∈ s := by simp [s]
      have hb' : b ∈ s := by simp [s]
      have he : (s.erase a).erase b = t := by
        ext x
        simp only [s, Finset.mem_erase, Finset.mem_insert]
        by_cases hx : x ∈ t
        · have hxa : x ≠ a := fun h => ha (h ▸ hx)
          have hxb : x ≠ b := fun h => hb (h ▸ hx)
          simp [hx,hxa,hxb]
        · by_cases hxa : x = a <;> by_cases hxb : x = b <;> simp [hx,hxa,hxb,ha,hb]
      have h : (principal Q s).det ≠ 0 := by
        apply (hQ s).mpr
        change EdgeDeletion A es s ∨
          (a ≠ b ∧ a∈s ∧ b∈s ∧ EdgeDeletion A es ((s.erase a).erase b))
        exact Or.inr ⟨hab,ha',hb',by rw [he]; exact (hP t).mp hdet⟩
      have hr := Matrix.rank_submatrix_le Q (Subtype.val : ↥s → n) (Subtype.val : ↥s → n)
      have hna : a ∉ insert b t := by simp [ha,hab]
      have hc : s.card = t.card+2 := by
        change (insert a (insert b t)).card = _
        rw [Finset.card_insert_of_notMem hna,Finset.card_insert_of_notMem hb]
      rw [Matrix.rank_of_det_ne_zero h,Fintype.card_coe,hc,hcard] at hr
      exact hr

omit [Fintype n] in
/-- Adding eligible marked edges preserves nonvanishing of every mixed principal minor. -/
theorem mixed_principal_det_mono_of_edge_mem
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    {es fs : List (n × n)} (hef : ∀ e, e ∈ es → e ∈ fs) (s : Finset n)
    (h : (principal (mixedFractionMatrix A es) s).det ≠ 0) :
    (principal (mixedFractionMatrix A fs) s).det ≠ 0 := by
  apply (mixed_fraction_det_iff_edgeDeletion A hd hs fs s).mpr
  apply (edgeDeletion_iff_exists_markedMatching A fs s).mpr
  obtain ⟨M,hM,hMdet⟩ := (edgeDeletion_iff_exists_markedMatching A es s).mp
    ((mixed_fraction_det_iff_edgeDeletion A hd hs es s).mp h)
  exact ⟨M,⟨fun e he => ⟨hef e (hM.1 e he).1,(hM.1 e he).2⟩,hM.2⟩,hMdet⟩

/-- The generic rank is monotone under inclusion of the available marked edges. -/
theorem mixed_fraction_rank_mono_of_edge_mem
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    {es fs : List (n × n)} (hef : ∀ e, e ∈ es → e ∈ fs) :
    (mixedFractionMatrix A es).rank ≤ (mixedFractionMatrix A fs).rank := by
  obtain ⟨s,hcard,hdet⟩ := exists_principal_finset_full_rank (mixedFractionMatrix A es)
    (mixed_fraction_matrix_skew A hs es)
  have hfs := mixed_principal_det_mono_of_edge_mem A hd hs hef s hdet
  have hr := Matrix.rank_submatrix_le (mixedFractionMatrix A fs)
    (Subtype.val : ↥s → n) (Subtype.val : ↥s → n)
  rwa [Matrix.rank_of_det_ne_zero hfs,Fintype.card_coe,hcard] at hr

/-- The ordering and repetition of a marked edge list do not affect generic rank. -/
theorem mixed_fraction_rank_eq_of_edge_mem_iff
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    {es fs : List (n × n)} (hef : ∀ e, e ∈ es ↔ e ∈ fs) :
    (mixedFractionMatrix A es).rank = (mixedFractionMatrix A fs).rank :=
  le_antisymm (mixed_fraction_rank_mono_of_edge_mem A hd hs fun e => (hef e).mp)
    (mixed_fraction_rank_mono_of_edge_mem A hd hs fun e => (hef e).mpr)
end MatchingRank
