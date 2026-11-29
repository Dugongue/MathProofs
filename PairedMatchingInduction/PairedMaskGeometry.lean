import MixedCorrectionMaskRanks
import PairedSplitKernelSupport
import PairedBlockCostFinish

open Finset Matrix

namespace MatchingRank

variable {r l F : Type*} [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l] [Field F]

def classPairedLabels (X : Finset (PairVertex r l)) : Finset l :=
  Finset.univ.filter (fun i => Sum.inr (Sum.inl i) ∈ X)

omit [Fintype r] in
@[simp] theorem mem_classPairedLabels (X : Finset (PairVertex r l)) (i : l) :
    i ∈ classPairedLabels X ↔ Sum.inr (Sum.inl i) ∈ X := by
  simp [classPairedLabels]

theorem classPairedLabels_compl (X : Finset (PairVertex r l)) :
    classPairedLabels Xᶜ = (classPairedLabels X)ᶜ := by
  ext i
  simp

theorem live_pairMark_mem_mask_iff (X : Finset (PairVertex r l))
    (hpair : ∀ i : l, Sum.inr (Sum.inl i) ∈ X ↔ Sum.inr (Sum.inr i) ∈ X)
    (p : PairVertex r l × PairVertex r l) (hp : p.1 ≠ p.2) :
    p ∈ (pairEdgeList r l).map (maskInternalMark X) ↔
      ∃ i ∈ (classPairedLabels X)ᶜ, p = pairEdge r i := by
  constructor
  · intro hm
    obtain ⟨q,hq,he⟩ := List.mem_map.mp hm
    obtain ⟨i,rfl⟩ := (mem_pairEdgeList_iff q).mp hq
    by_cases hi : Sum.inr (Sum.inl i) ∈ X
    · have hz : maskInternalMark X (pairEdge r i) =
          (Sum.inr (Sum.inl i),Sum.inr (Sum.inl i)) := by
        simp [maskInternalMark,pairEdge,hi,(hpair i).mp hi]
      rw [← he,hz] at hp
      exact (hp rfl).elim
    · have hz : maskInternalMark X (pairEdge r i) = pairEdge r i := by
        simp [maskInternalMark,pairEdge,hi]
      exact ⟨i,by simpa using hi,he.symm.trans hz⟩
  · rintro ⟨i,hi,rfl⟩
    have hn : Sum.inr (Sum.inl i) ∉ X := by simpa using hi
    exact List.mem_map.mpr ⟨pairEdge r i,(mem_pairEdgeList_iff _).mpr ⟨i,rfl⟩,
      by simp [maskInternalMark,pairEdge,hn]⟩

theorem card_of_class_paired (X : Finset (PairVertex r l))
    (hpair : ∀ i : l, Sum.inr (Sum.inl i) ∈ X ↔ Sum.inr (Sum.inr i) ∈ X) :
    X.card = (leftPart X).card + 2 * (classPairedLabels X).card := by
  have h₁ : leftPart (rightPart X) = classPairedLabels X := by ext i; simp
  have h₂ : rightPart (rightPart X) = classPairedLabels X := by ext i; simp [hpair]
  have h := card_sum_parts X
  rw [card_sum_parts (rightPart X),h₁,h₂] at h
  omega

theorem pairedConstant_sub (A B : Matrix r (l ⊕ l) F) :
    pairedConstant A - pairedConstant B = pairedConstant (A-B) := by
  apply Matrix.ext
  rintro (i | i) (j | j) <;> simp [pairedConstant,Matrix.sub_apply,sub_eq_add_neg,add_comm]

omit [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l] in
theorem exists_constant_of_bipartite_blocks (K : Matrix (PairVertex r l) (PairVertex r l) F)
    (hs : ∀ i j, K i j = -K j i) (hr : ∀ a b : r, K (Sum.inl a) (Sum.inl b) = 0)
    (hc : ∀ i j : l ⊕ l, K (Sum.inr i) (Sum.inr j) = 0) :
    ∃ B : Matrix r (l ⊕ l) F, K = pairedConstant B := by
  refine ⟨Matrix.of (fun a i => K (Sum.inl a) (Sum.inr i)),?_⟩
  apply Matrix.ext
  rintro (i | i) (j | j)
  · exact hr i j
  · rfl
  · exact hs _ _
  · exact hc i j

end MatchingRank

