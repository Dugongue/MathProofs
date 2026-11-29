import PairedCorrectedOddBlock
import PairedOddClassToCost
import PairedCostToDiagonal

/-!
# The paired rank-cost theorem and diagonal completion

The odd-block argument follows Geelen and Iwata, Theorem 4.4, and
the representable matroid parity min-max theorem of Lovasz.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {F : Type*} [Field F]

private theorem pairEdgeList_nodup (r l : Type) [Fintype l] [DecidableEq l] :
    (pairEdgeList r l).Nodup := by
  unfold pairEdgeList
  exact List.Nodup.map (pairEdgeEmbedding r).injective (Finset.nodup_toList _)

/-- The actual nonempty cost block for every reduced paired matrix. -/
theorem pairedCostBlockSplit_of_reduced
    (r l : Type) [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]
    (A : Matrix r (l ⊕ l) F)
    (hFull : A.rank = Fintype.card r)
    (hPair : ∀ k : l, (selectedPairColumns A {k}).rank = 2)
    (hPos : 0 < pairedMatchingCount A)
    (hIrr : ∀ B C : Matrix r (l ⊕ l) F, A = B+C →
      pairedMatchingCount A = B.rank + pairedMatchingCount C → B.rank = 0) :
    PairedCostBlockSplit r l A := by
  obtain ⟨U,f,hU,hUA⟩ := exists_identity_columns_of_full_row_rank A hFull
  apply pairedCostBlockSplit_of_invertible_row_mul U A hU
  let T := U * A
  have ht (i : l) : (selectedPairColumns T {i}).rank = 2 :=
    (selectedPairRank_row_mul_eq U A {i} hU).trans (hPair i)
  have hp : 0 < pairedMatchingCount T := (pairedMatchingCount_row_mul_eq U A hU).symm ▸ hPos
  have hi := paired_irreducible_row_mul U A hU hIrr
  obtain ⟨S,X,B,hmarks,hcross,hodd,hsize,hOff,hwhole,_,hres,hadd⟩ :=
    exists_corrected_paired_odd_block_of_identity_columns T f hUA ht hp hi
  have hmem (k : l) : pairEdge r k ∈ S :=
    Finset.mem_toList.mp (hmarks _ ((mem_pairEdgeList_iff _).mpr ⟨k,rfl⟩))
  have hc (k : l) : Sum.inr (Sum.inl k) ∈ X ↔ Sum.inr (Sum.inr k) ∈ X :=
    hcross _ _ (hmem k)
  have hφ := exists_mixedMarkSpecialization_of_mem (F := F) (pairEdgeList_nodup r l) hmarks
  have hspec := mixedCorrection_rank_specializes (pairedConstant T) (pairedConstant B) X hφ
    (pairedConstant_skew T) (pairedConstant_skew B) hwhole.symm hadd
  exact pairedCostBlockSplit_of_corrected_odd_class T X B hOff hc hodd hsize hi
    ⟨hspec.2.2,hspec.2.1.trans hres⟩

/-- Over any field a paired matrix admits a constant summand and a partition
whose rank-cost bound is attained. -/
theorem exists_pairedCostWitness (r l : Type) [Fintype r] [DecidableEq r]
    [Fintype l] [DecidableEq l] (A : Matrix r (l ⊕ l) F) : PairedCostWitness A :=
  pairedCostWitness_of_reduced_split pairedCostBlockSplit_of_reduced r l A

end MatchingRank

namespace DiagonalRank

open MatchingRank

variable {F : Type*} [Field F] {N : ℕ}

/-- The exact matching certificate exists for every square input. -/
theorem exists_hasMatchingCertificate (A : Matrix (Fin N) (Fin N) F) :
    HasMatchingCertificate A :=
  hasMatchingCertificate_of_pairedCostWitness A (exists_pairedCostWitness _ _ _)

/-- For any valid disjoint-cut rank bound, diagonal completion achieves
the sharp universal bound. -/
theorem exists_sharp_diagonal_completion (A : Matrix (Fin N) (Fin N) F) (r : ℕ)
    (hcuts : ∀ I J : Finset (Fin N), Disjoint I J → (cut A I J).rank ≤ r) :
    ∃ d : Fin N → F, (A + Matrix.diagonal d).rank ≤ min (N-1) (2*r) :=
  diagonal_completion_upper_of_pairedCostWitness A r hcuts (exists_pairedCostWitness _ _ _)

/-- The universal diagonal-completion bound is attained in every feasible
dimension and disjoint-cut rank, over the same field. -/
theorem diagonal_completion_optimal_worst_case (F : Type*) [Field F] (N r : ℕ)
    (hN : 0 < N) (hr : 2*r ≤ N) :
    (∀ A : Matrix (Fin N) (Fin N) F,
      (∀ I J : Finset (Fin N), Disjoint I J → (cut A I J).rank ≤ r) →
        ∃ d : Fin N → F, (A + Matrix.diagonal d).rank ≤ min (N-1) (2*r)) ∧
    ∃ A : Matrix (Fin N) (Fin N) F,
      (∀ I J : Finset (Fin N), Disjoint I J → (cut A I J).rank ≤ r) ∧
      (∃ I J : Finset (Fin N), Disjoint I J ∧ (cut A I J).rank = r) ∧
      (∀ d : Fin N → F, min (N-1) (2*r) ≤ (A + Matrix.diagonal d).rank) ∧
      (∃ d : Fin N → F, (A + Matrix.diagonal d).rank = min (N-1) (2*r)) :=
  ⟨fun A hcuts => exists_sharp_diagonal_completion A r hcuts,
    sharp_diagonal_completion F N r hN hr⟩

end DiagonalRank

