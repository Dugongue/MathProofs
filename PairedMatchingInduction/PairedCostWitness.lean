import PairedRowCompression

/-!
# Transporting a paired rank-cost certificate

The partition is a map to a finite type. Cost witnesses use a finite
standard indexing type so that they can be combined in a strong induction
over the number of paired labels.
-/

open Finset Matrix

namespace MatchingRank

variable {F a r l m : Type*} [Field F] [Fintype r] [Fintype a]
  [Fintype l] [DecidableEq r] [DecidableEq a] [DecidableEq l]

/-- The sum of half-ranks of the blocks of a partition of pair labels. -/
noncomputable def pairedPartitionCost {k : Type*} [Fintype k] [DecidableEq k]
    (A : Matrix r (l ⊕ l) F) (p : l → k) : ℕ :=
  ∑ j : k, (selectedPairColumns A (Finset.univ.filter fun i => p i = j)).rank / 2

/-- The cost inequality required for the paired matching certificate. -/
def PairedCostWitness (A : Matrix r (l ⊕ l) F) : Prop :=
  ∃ (B C : Matrix r (l ⊕ l) F) (m : ℕ) (p : l → Fin m),
    A = B+C ∧ B.rank + pairedPartitionCost C p ≤ pairedMatchingCount A

omit [Fintype a] [Fintype r] [DecidableEq a] [DecidableEq r] [DecidableEq l] in
/-- Renaming partition tags preserves the half-rank cost. -/
theorem pairedPartitionCost_equiv_comp {k q : Type*}
    [Fintype k] [DecidableEq k] [Fintype q] [DecidableEq q]
    (A : Matrix r (l ⊕ l) F) (p : l → k) (e : k ≃ q) :
    pairedPartitionCost A p = pairedPartitionCost A (e ∘ p) := by
  unfold pairedPartitionCost
  apply Fintype.sum_equiv e
  intro j
  have he : (Finset.univ.filter fun i : l => p i = j) =
      (Finset.univ.filter fun i : l => (e ∘ p) i = e j) := by
    ext i
    simp [Function.comp_apply]
  rw [he]

omit [Fintype a] [DecidableEq a] in
/-- A certificate may be assembled using any finite set of partition tags. -/
theorem pairedCostWitness_of_partition {k : Type*} [Fintype k] [DecidableEq k]
    (A B C : Matrix r (l ⊕ l) F) (p : l → k) (h : A = B+C)
    (hc : B.rank + pairedPartitionCost C p ≤ pairedMatchingCount A) :
    PairedCostWitness A := by
  classical
  let e := Fintype.equivFin k
  exact ⟨B,C,Fintype.card k,e ∘ p,h,(pairedPartitionCost_equiv_comp C p e) ▸ hc⟩

omit [Fintype a] [DecidableEq a] in
/-- With matching count zero, singleton blocks supply a zero-cost
certificate. -/
theorem pairedCostWitness_of_matchingCount_zero (A : Matrix r (l ⊕ l) F)
    (ha : pairedMatchingCount A = 0) : PairedCostWitness A := by
  classical
  apply pairedCostWitness_of_partition A 0 A id (by rw [zero_add])
  have hb := (pairedMatchingCount_eq_zero_iff_singleton_rank_le_one A).mp ha
  have hsum : pairedPartitionCost A id = 0 := by
    unfold pairedPartitionCost
    apply Finset.sum_eq_zero
    intro i _
    have hfilter : Finset.univ.filter (fun j : l => id j = i) = {i} := by
      ext j
      simp
    rw [hfilter]
    have hh := hb i
    omega
  simp [hsum,ha]

/-- A certificate for a row factor lifts without increasing any block rank. -/
theorem pairedCostWitness_of_row_factor
    (A : Matrix r (l ⊕ l) F) (C : Matrix a (l ⊕ l) F) (L : Matrix r a F)
    (hA : A = L*C) (hcount : pairedMatchingCount A = pairedMatchingCount C)
    (h : PairedCostWitness C) : PairedCostWitness A := by
  obtain ⟨B,D,m,p,hC,hbd⟩ := h
  have hsum : A = L*B + L*D := by rw [hA,hC,Matrix.mul_add]
  refine ⟨L*B,L*D,m,p,hsum,?_⟩
  have hcost : pairedPartitionCost (L*D) p ≤ pairedPartitionCost D p := by
    unfold pairedPartitionCost
    apply Finset.sum_le_sum
    intro k _
    rw [selectedPairColumns_left_mul]
    exact Nat.div_le_div_right (Matrix.rank_mul_le_right _ _)
  rw [hcount]
  exact (Nat.add_le_add (Matrix.rank_mul_le_right _ _) hcost).trans hbd

omit [Fintype a] [DecidableEq a] in
/-- A cost certificate for the remainder lifts through a constant
summand which accounts exactly for its rank in the matching count. -/
theorem pairedCostWitness_of_exact_constant_summand
    (A B C : Matrix r (l ⊕ l) F) (hA : A = B+C)
    (hcount : pairedMatchingCount A = B.rank + pairedMatchingCount C)
    (h : PairedCostWitness C) : PairedCostWitness A := by
  obtain ⟨D,E,m,p,hC,hDE⟩ := h
  refine ⟨B+D,E,m,p,by rw [hA,hC,add_assoc],?_⟩
  have hsub : (B+D).rank ≤ B.rank + D.rank := by
    have hsubspace : LinearMap.range (B+D).mulVecLin ≤
        LinearMap.range B.mulVecLin ⊔ LinearMap.range D.mulVecLin := by
      rintro _ ⟨v,rfl⟩
      change (B+D) *ᵥ v ∈ _
      rw [Matrix.add_mulVec]
      exact Submodule.add_mem_sup (LinearMap.mem_range_self B.mulVecLin v)
        (LinearMap.mem_range_self D.mulVecLin v)
    exact (Submodule.finrank_mono hsubspace).trans
      (Submodule.finrank_add_le_finrank_add_finrank _ _)
  omega

end MatchingRank
