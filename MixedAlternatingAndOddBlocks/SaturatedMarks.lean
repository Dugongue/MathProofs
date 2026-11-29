import GenericEdgeRank

/-!
# Rank-preserving saturation of a mixed marked graph

Starting from any marked graph, complete a maximal collection of edges without
increasing the generic rank. The resulting graph contains exactly the distinct
endpoint pairs whose deletion lowers the rank by at least two.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

/-- A maximal rank-preserving marked edge set exists. In its generic matrix, a
nonloop edge is present exactly when deleting its endpoints loses at least two rank. -/
theorem exists_rank_saturated_edges (A : Matrix n n F)
    (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    (E : Finset (n × n)) :
    ∃ S : Finset (n × n), E ⊆ S ∧
      (mixedFractionMatrix A S.toList).rank = (mixedFractionMatrix A E.toList).rank ∧
      ∀ a b : n, a ≠ b →
        ((a,b) ∈ S ↔
          (principal (mixedFractionMatrix A S.toList) ((Finset.univ.erase a).erase b)).rank+2 ≤
            (mixedFractionMatrix A S.toList).rank) := by
  classical
  let f := fun T : Finset (n × n) => (mixedFractionMatrix A T.toList).rank
  let Good := (Finset.univ : Finset (Finset (n × n))).filter fun T => E ⊆ T ∧ f T = f E
  have hGood : Good.Nonempty := ⟨E,Finset.mem_filter.mpr ⟨Finset.mem_univ _,Finset.Subset.rfl,rfl⟩⟩
  obtain ⟨S,hS,hmax⟩ := Finset.exists_max_image Good Finset.card hGood
  have hSE := (Finset.mem_filter.mp hS).2
  refine ⟨S,hSE.1,hSE.2,fun a b hab => ?_⟩
  let A₀ := mixedFractionMatrix A S.toList
  have heq := mixed_fraction_rank_cons_edge A hd hs S.toList hab
  constructor
  · intro he
    have hm (e : n × n) : e ∈ ((a,b)::S.toList) ↔ e ∈ S.toList := by
      rw [List.mem_cons]
      exact ⟨fun h => h.elim (fun h => h.symm ▸ Finset.mem_toList.mpr he) id, Or.inr⟩
    have hr := mixed_fraction_rank_eq_of_edge_mem_iff A hd hs hm
    rw [hr] at heq
    exact le_max_right _ _ |>.trans_eq heq.symm
  · intro hr
    by_contra he
    let T := insert (a,b) S
    have hm (e : n × n) : e ∈ T.toList ↔ e ∈ ((a,b)::S.toList) := by
      simp [T]
    have hrT : f T = f S := by
      unfold f
      rw [mixed_fraction_rank_eq_of_edge_mem_iff A hd hs hm,heq,max_eq_left hr]
    have hET : E ⊆ T := hSE.1.trans (Finset.subset_insert _ _)
    have hTG : T ∈ Good := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hET,hrT.trans hSE.2⟩
    have hle := hmax T hTG
    change (insert (a,b) S).card ≤ S.card at hle
    rw [Finset.card_insert_of_notMem he] at hle
    omega

/-- Adding marked edges at unchanged rank preserves the existence of rank-realizing
principal minors avoiding any prescribed vertex. -/
theorem preserves_principal_avoidance_of_rank_preserving_mark_extension
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    {es fs : List (n × n)} (hef : ∀ e, e ∈ es → e ∈ fs)
    (hr : (mixedFractionMatrix A es).rank = (mixedFractionMatrix A fs).rank)
    (h : ∀ a : n, ∃ s : Finset n, a ∉ s ∧ s.card = (mixedFractionMatrix A es).rank ∧
      (principal (mixedFractionMatrix A es) s).det ≠ 0) :
    ∀ a : n, ∃ s : Finset n, a ∉ s ∧ s.card = (mixedFractionMatrix A fs).rank ∧
      (principal (mixedFractionMatrix A fs) s).det ≠ 0 := by
  intro a
  obtain ⟨s,ha,hcard,hnz⟩ := h a
  exact ⟨s,ha,hcard.trans hr,mixed_principal_det_mono_of_edge_mem A hd hs hef s hnz⟩

end MatchingRank
