import PairedSupportedRank
import PairedCostInduction
import PairedOddBlockCost

/-!
# Finishing an odd paired cost block from its local ranks

The rank identity for the two restricted paired representations gives
additivity of matching counts. On the odd block, row support and its
realized mixed rank give matching count equal to half its ordinary rank.
-/

open Finset Matrix

namespace MatchingRank

variable {F : Type*} [Field F] {r l : Type}
  [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]

omit [Fintype l] in
/-- A positive generic rank of a selected pair block implies that the
block contains at least one pair. -/
theorem nonempty_of_paired_selected_positive_rank
    (A : Matrix r (l ⊕ l) F) (J : Finset l)
    (h : 0 < (pairedMixedMatrix (selectedPairColumns A J)).rank) : J.Nonempty := by
  by_contra hn
  have hJ : J = ∅ := Finset.not_nonempty_iff_eq_empty.mp hn
  rw [paired_mixed_rank_eq_matchingCount,Fintype.card_coe,hJ,Finset.card_empty] at h
  have hz : pairedMatchingCount (selectedPairColumns A (∅ : Finset l)) = 0 := by
    apply (pairedMatchingCount_eq_zero_iff_singleton_rank_le_one _).mpr
    intro i
    exact (Finset.notMem_empty _ i.property).elim
  omega

/-- Exact generic rank splitting and an odd top-block rank give the
nonempty cost block required by the general certificate induction. -/
theorem pairedCostBlockSplit_of_localized_ranks
    (A : Matrix r (l ⊕ l) F) (J : Finset l) (R : Finset r)
    (hsupp : Function.support (selectedPairColumns A J).row ⊆ R)
    (hodd : Odd R.card)
    (hpos : 0 < (pairedMixedMatrix (selectedPairColumns A J)).rank)
    (htop : (pairedMixedMatrix (selectedPairColumns A J)).rank + 1 =
      2*J.card + R.card)
    (hsum : (pairedMixedMatrix A).rank =
      (pairedMixedMatrix (selectedPairColumns A J)).rank +
      (pairedMixedMatrix (selectedPairColumns A Jᶜ)).rank) :
    PairedCostBlockSplit r l A := by
  refine ⟨J,nonempty_of_paired_selected_positive_rank A J hpos,?_⟩
  have hfloor := pairedMatchingCount_eq_half_rank_of_odd_row_support
    (selectedPairColumns A J) R hsupp hodd (by rwa [Fintype.card_coe])
  rw [← hfloor]
  have hcards := J.card_add_card_compl
  rw [paired_mixed_rank_eq_matchingCount A,
    paired_mixed_rank_eq_matchingCount (selectedPairColumns A J),
    paired_mixed_rank_eq_matchingCount (selectedPairColumns A Jᶜ),
    Fintype.card_coe,Fintype.card_coe] at hsum
  omega

end MatchingRank
