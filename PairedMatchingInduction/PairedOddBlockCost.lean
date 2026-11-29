import PairedIrreducibility

/-!
# The cost of an odd supported block

The generic mixed rank computes the exact contribution of a supported odd
block to the half-rank partition cost in Geelen--Iwata, Theorem 4.4.
-/

open Finset Matrix

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l]

theorem pairedMatchingCount_le_half_rank (A : Matrix r (l ⊕ l) F) :
    pairedMatchingCount A ≤ A.rank / 2 := by
  obtain ⟨J, hJ, hRank, _⟩ := paired_mixed_rank_of_maximum_independent_pairs A
  have hJrank := (full_column_rank_iff_independent _).mpr hJ
  rw [Fintype.card_sum, Fintype.card_coe] at hJrank
  let j : ↥J ⊕ ↥J → l ⊕ l := Sum.map Subtype.val Subtype.val
  have hsub := Matrix.rank_submatrix_le A id j
  change (selectedPairColumns A J).rank ≤ A.rank at hsub
  rw [hJrank] at hsub
  unfold pairedMatchingCount
  omega

/-- A paired block of generic rank one below its supporting vertex count
contributes exactly the integer half of its constant rectangular rank. -/
theorem pairedMatchingCount_eq_half_rank_of_odd_row_support
    (A : Matrix r (l ⊕ l) F) (S : Finset r)
    (hs : Function.support A.row ⊆ S) (hodd : Odd S.card)
    (hmax : (pairedMixedMatrix A).rank + 1 = 2 * Fintype.card l + S.card) :
    pairedMatchingCount A = A.rank / 2 := by
  have hlow := pairedMatchingCount_le_half_rank A
  have hhigh := Matrix.rank_le_card_of_support_subset A S hs
  have hcounter := paired_mixed_rank_eq_matchingCount A
  obtain ⟨k,hk⟩ := hodd
  omega

end MatchingRank
