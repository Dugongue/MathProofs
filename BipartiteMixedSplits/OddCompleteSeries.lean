import CompleteSeries

/-!
# Odd kernel-coordinate series class of a mixed graph

A singular mixed alternating graph with no coordinate coloops has a
rank-preserving marked extension and an odd series class whose exterior
columns have the same rank as the exterior principal block.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

/-- The missing odd block in a saturated graph can be taken to be a full
proportionality class of the coordinate functions on its kernel. -/
theorem exists_odd_complete_series_mark_extension
    (A : Matrix n n F) (hd : ∀ a, A a a = 0) (hs : ∀ a b, A a b = -A b a)
    (E : Finset (n × n))
    (havoid : ∀ a : n, ∃ s : Finset n, a ∉ s ∧
      s.card = (mixedFractionMatrix A E.toList).rank ∧
      (principal (mixedFractionMatrix A E.toList) s).det ≠ 0)
    (hsing : (mixedFractionMatrix A E.toList).rank < Fintype.card n) :
    ∃ (S : Finset (n × n)) (x : n), E ⊆ S ∧
      (mixedFractionMatrix A S.toList).rank = (mixedFractionMatrix A E.toList).rank ∧
      (∀ a, kernelCoordinate (mixedFractionMatrix A S.toList) a ≠ 0) ∧
      (∀ a b : n, a ≠ b →
        ((a,b) ∈ S ↔
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) a =
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) b)) ∧
      ∃ X : Finset n,
        (∀ a, a ∈ X ↔
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) a =
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) x) ∧
        Odd X.card ∧
        ((mixedFractionMatrix A S.toList).submatrix id (Subtype.val : ↥Xᶜ → n)).rank =
          (principal (mixedFractionMatrix A S.toList) Xᶜ).rank := by
  classical
  obtain ⟨S,hsub,hr,hn,hmark⟩ := exists_complete_series_mark_extension A hd hs E havoid
  let G := mixedFractionMatrix A S.toList
  let k := kernelSeriesSetoid G
  let q : n → Quotient k := Quotient.mk k
  let : Fintype (Quotient k) := Fintype.ofSurjective q Quotient.mk_surjective
  let P (j : Quotient k) : Finset n := Finset.univ.filter (fun a => q a = j)
  have hmem (j : Quotient k) (a : n) : a ∈ P j ↔ q a = j := by simp [P]
  have hdis : Pairwise fun i j => Disjoint (P i) (P j) := by
    intro i j hij
    exact Finset.disjoint_left.mpr (fun a hi hj =>
      hij (((hmem i a).mp hi).symm.trans ((hmem j a).mp hj)))
  have hcover (a : n) : ∃ i, a ∈ P i := ⟨q a,(hmem _ _).mpr rfl⟩
  have hclique (i : Quotient k) : MarkedClique S.toList (P i) := by
    intro a ha b hb hab
    exact Or.inl (Finset.mem_toList.mpr ((hmark a b hab).mpr
      (((hmem i a).mp ha).trans ((hmem i b).mp hb).symm)))
  have hsg : (principal (mixedEdgeMatrix A S.toList) Finset.univ).det = 0 := by
    by_contra hnot
    have hdg := (mixed_fraction_det_iff_edgeDeletion A hd hs S.toList Finset.univ).mpr
      ((mixed_edge_det_nonzero_iff A hd hs S.toList Finset.univ).mp hnot)
    have hsubrank := Matrix.rank_submatrix_le G
      (Subtype.val : ↥(Finset.univ : Finset n) → n) (Subtype.val : ↥(Finset.univ : Finset n) → n)
    change (principal G Finset.univ).rank ≤ G.rank at hsubrank
    rw [Matrix.rank_of_det_ne_zero hdg,Fintype.card_coe,Finset.card_univ] at hsubrank
    exact (not_lt_of_ge hsubrank) (hr ▸ hsing)
  obtain ⟨i,hi,hout⟩ :=
    exists_odd_class_preserving_exterior_rank P hdis hcover A hd hs S.toList hclique hsg
  obtain ⟨x,hx⟩ := (Quotient.mk_surjective (s := k)) i
  refine ⟨S,x,hsub,hr,hn,hmark,P i,fun a => ?_,hi,hout⟩
  rw [hmem,hx]

end MatchingRank
