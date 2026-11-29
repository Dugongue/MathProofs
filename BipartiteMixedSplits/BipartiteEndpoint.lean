import TwoEndpointRankDefect
import BipartiteRank

open Matrix

namespace MatchingRank

variable {F : Type*} [Field F]

private theorem bipartite_rank_bound_by_color {α : Type*} [Fintype α] [DecidableEq α]
    (A : Matrix α α F) (c : α → Bool) (s : Bool)
    (hzero : ∀ i j, c i = c j → A i j = 0)
    (hskew : ∀ i j, A i j = -A j i) :
    A.rank ≤ 2*Fintype.card {i // c i = s} ∧
      A.rank ≤ 2*Fintype.card {i // c i ≠ s} ∧
      Fintype.card {i // c i = s} + Fintype.card {i // c i ≠ s} = Fintype.card α := by
  let e : ({i // c i = s} ⊕ {i // c i ≠ s}) ≃ α := Equiv.sumCompl (fun i => c i = s)
  let B : Matrix {i // c i = s} {i // c i ≠ s} F := Matrix.of fun i j => A i.val j.val
  have heq {i j : α} (hi : c i ≠ s) (hj : c j ≠ s) : c i = c j := by
    exact (Bool.eq_not_of_ne hi).trans (Bool.eq_not_of_ne hj).symm
  have hB : A.submatrix e e = Matrix.fromBlocks 0 B (-Bᵀ) 0 := by
    ext i j
    rcases i with i | i <;> rcases j with j | j
    · exact hzero i.val j.val (i.property.trans j.property.symm)
    · rfl
    · exact hskew i.val j.val
    · exact hzero i.val j.val (heq i.property j.property)
  have hR := Matrix.rank_submatrix A e e
  rw [hB,rank_bipartite_alternating] at hR
  refine ⟨?_,?_,?_⟩
  · rw [← hR]
    exact Nat.mul_le_mul_left _ (Matrix.rank_le_card_height B)
  · rw [← hR]
    exact Nat.mul_le_mul_left _ (Matrix.rank_le_card_width B)
  · simpa only [Fintype.card_sum] using Fintype.card_congr e

/-- Adjacent alternating augmentation of a nonsingular bipartite block by two
indices of the same color is nonsingular once a nonzero edge joins those indices. -/
theorem det_ne_zero_of_added_same_side_edge {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) F) (c : Fin 2 ⊕ ι → Bool)
    (hcolor : c (Sum.inl 0) = c (Sum.inl 1))
    (hzero : ∀ i j, c i = c j → A i j = 0)
    (hskew : ∀ i j, A i j = -A j i) (hbottom : A.toBlocks₂₂.det ≠ 0)
    (t : F) (ht : t ≠ 0) :
    (Matrix.fromBlocks (A.toBlocks₁₁ + t • !![0,1;-1,0])
      A.toBlocks₁₂ A.toBlocks₂₁ A.toBlocks₂₂).det ≠ 0 := by
  let s := c (Sum.inl 0)
  let d : ι → Bool := fun i => c (Sum.inr i)
  have htop (i : Fin 2) : c (Sum.inl i) = s := by
    fin_cases i
    · rfl
    · exact hcolor.symm
  have hbottomZero (i j : ι) (h : d i = d j) : A.toBlocks₂₂ i j = 0 :=
    hzero (Sum.inr i) (Sum.inr j) h
  have hbottomSkew (i j : ι) : A.toBlocks₂₂ i j = -A.toBlocks₂₂ j i :=
    hskew (Sum.inr i) (Sum.inr j)
  obtain ⟨hl,hr,hcard⟩ := bipartite_rank_bound_by_color _ d s hbottomZero hbottomSkew
  rw [Matrix.rank_of_det_ne_zero hbottom] at hl hr
  have hb : 2*Fintype.card {i // d i ≠ s} = Fintype.card ι := by omega
  let e : {i : Fin 2 ⊕ ι // c i ≠ s} ≃ {i : ι // d i ≠ s} := {
    toFun := fun ⟨i,hi⟩ => match i with
      | .inl i => False.elim (hi (htop i))
      | .inr i => ⟨i,hi⟩
    invFun i := ⟨Sum.inr i.val,i.property⟩
    left_inv := by
      rintro ⟨i,hi⟩
      rcases i with i | i
      · exact (hi (htop i)).elim
      · rfl
    right_inv := by
      intro i
      rfl
  }
  have he := Fintype.card_congr e
  have hfull := (bipartite_rank_bound_by_color A c s hzero hskew).2.1
  rw [he,hb] at hfull
  have hdef : A.rank + 1 < Fintype.card (Fin 2 ⊕ ι) := by
    simp only [Fintype.card_sum,Fintype.card_fin]
    omega
  rw [det_edge_of_rank_defect_two A hdef t]
  exact mul_ne_zero (pow_ne_zero _ ht) hbottom

end MatchingRank
