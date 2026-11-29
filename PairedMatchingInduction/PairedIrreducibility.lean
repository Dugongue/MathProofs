import PairedRankSubadditive

open Matrix Module

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l]

noncomputable def pairedMatchingCount (A : Matrix r (l ⊕ l) F) : ℕ :=
  ((pairedMixedMatrix A).rank - 2*Fintype.card l) / 2

theorem paired_mixed_rank_eq_matchingCount (A : Matrix r (l ⊕ l) F) :
    (pairedMixedMatrix A).rank = 2*Fintype.card l + 2*pairedMatchingCount A := by
  obtain ⟨J,_,h,_⟩ := paired_mixed_rank_of_maximum_independent_pairs A
  unfold pairedMatchingCount
  omega

theorem pairedMatchingCount_add_le (A B : Matrix r (l ⊕ l) F) :
    pairedMatchingCount (A+B) ≤ A.rank + pairedMatchingCount B := by
  have h := paired_rank_subadditive_of_constant_summand A B
  rw [paired_mixed_rank_eq_matchingCount (A+B),paired_mixed_rank_eq_matchingCount B] at h
  omega

private theorem constant_summand_rank_add_le (A B : Matrix r (l ⊕ l) F) :
    (A+B).rank ≤ A.rank+B.rank := by
  have hsub : LinearMap.range (A+B).mulVecLin ≤
      LinearMap.range A.mulVecLin ⊔ LinearMap.range B.mulVecLin := by
    rintro _ ⟨v,rfl⟩
    change (A+B) *ᵥ v ∈ _
    rw [add_mulVec]
    exact Submodule.add_mem_sup (LinearMap.mem_range_self A.mulVecLin v)
      (LinearMap.mem_range_self B.mulVecLin v)
  exact (Submodule.finrank_mono hsub).trans
    (Submodule.finrank_add_le_finrank_add_finrank _ _)

/-- The reduction that strips off a constant summand accounting exactly for
its rank in the matching count. The remainder has no further positive-rank
summand with this property. -/
theorem exists_irreducible_constant_summand (A : Matrix r (l ⊕ l) F) :
    ∃ B C : Matrix r (l ⊕ l) F, A = B+C ∧
      pairedMatchingCount A = B.rank + pairedMatchingCount C ∧
      ∀ D E : Matrix r (l ⊕ l) F, C = D+E →
        pairedMatchingCount C = D.rank + pairedMatchingCount E → D.rank = 0 := by
  generalize hn : pairedMatchingCount A = n
  induction n using Nat.strong_induction_on generalizing A with
  | h n ih =>
    by_cases hsplit : ∃ B C : Matrix r (l ⊕ l) F, A = B+C ∧
        pairedMatchingCount A = B.rank + pairedMatchingCount C ∧ 0 < B.rank
    · obtain ⟨B,C,hA,hcount,hpos⟩ := hsplit
      have hlt : pairedMatchingCount C < n := by omega
      obtain ⟨D,E,hC,hE,hfinal⟩ := ih _ hlt C rfl
      have hAs : A = (B+D)+E := by rw [hA,hC,add_assoc]
      have hu := pairedMatchingCount_add_le (B+D) E
      rw [← hAs] at hu
      have hb := constant_summand_rank_add_le B D
      refine ⟨B+D,E,hAs,?_,hfinal⟩
      omega
    · refine ⟨0,A,(zero_add A).symm,?_,?_⟩
      · simp [hn]
      · intro D E hEq hCount
        by_contra hD
        exact hsplit ⟨D,E,hEq,hCount,Nat.pos_of_ne_zero hD⟩

end MatchingRank
