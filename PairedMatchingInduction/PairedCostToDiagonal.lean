import PairedCostInduction
import DecompositionCertificate

/-!
# From the paired cost witness to the precise diagonal certificate

The partition of pair labels can be represented by finite sets or by
subtypes of its fibers. The two descriptions give equal block ranks.
-/

open Finset Matrix MatchingRank

namespace DiagonalRank

variable {F : Type*} [Field F] {N m : ℕ}

/-- The selected-pair block and the quotient-certificate block describe
the same columns, with equivalent finite index types. -/
theorem rank_pairClassMatrix_eq_selectedPairColumns
    (B : Matrix (Fin N) (Fin N ⊕ Fin N) F) (p : Fin N → Fin m) (j : Fin m) :
    (pairClassMatrix B p j).rank =
      (selectedPairColumns B (Finset.univ.filter fun i => p i = j)).rank := by
  classical
  let S := (Finset.univ : Finset (Fin N)).filter fun i => p i = j
  let e₀ : ↥S ≃ {i // p i = j} :=
    Equiv.subtypeEquivRight (fun i => by simp [S])
  let e := Equiv.sumCongr e₀ e₀
  have hpart : (pairClassMatrix B p j).submatrix id e = selectedPairColumns B S := by
    apply Matrix.ext
    rintro i (k | k) <;> rfl
  have hr := Matrix.rank_submatrix (pairClassMatrix B p j) (Equiv.refl (Fin N)) e
  change ((pairClassMatrix B p j).submatrix id e).rank = (pairClassMatrix B p j).rank at hr
  rw [hpart] at hr
  exact hr.symm

/-- The paired cost witness on the coordinate-pair matrix supplies the
exact certificate used by the sharp diagonal-completion theorem. -/
theorem hasMatchingCertificate_of_pairedCostWitness
    (A : Matrix (Fin N) (Fin N) F)
    (h : PairedCostWitness (coordinatePairMatrix A)) :
    HasMatchingCertificate A := by
  obtain ⟨B,C,m,p,hs,hc⟩ := h
  apply quotient_certificate_of_generic_rank_decomposition A p B C hs
  simpa only [rank_pairClassMatrix_eq_selectedPairColumns,pairedPartitionCost,
    pairedMatchingCount,Fintype.card_fin] using hc

/-- A paired cost witness gives the sharp universal upper bound for any
valid upper bound on all disjoint cut ranks. -/
theorem diagonal_completion_upper_of_pairedCostWitness
    (A : Matrix (Fin N) (Fin N) F) (r : ℕ)
    (hcuts : ∀ I J : Finset (Fin N), Disjoint I J → (cut A I J).rank ≤ r)
    (h : PairedCostWitness (coordinatePairMatrix A)) :
    ∃ d : Fin N → F, (A + Matrix.diagonal d).rank ≤ min (N-1) (2*r) := by
  by_cases hN : 0 < N
  · obtain ⟨J,m,U,p,hJ,hcost⟩ := hasMatchingCertificate_of_pairedCostWitness A h
    obtain ⟨d,hd⟩ := exists_completion_rank_le_of_matching_certificate A hN J hJ U p hcost
    have hdij : Disjoint Jᶜ J :=
      Finset.disjoint_left.mpr fun _ hi hj => (Finset.mem_compl.mp hi) hj
    exact ⟨d,hd.trans (min_le_min le_rfl (Nat.mul_le_mul_left 2 (hcuts Jᶜ J hdij)))⟩
  · refine ⟨0,?_⟩
    have hz : N = 0 := Nat.eq_zero_of_not_pos hN
    have hrank := Matrix.rank_le_card_width (A + Matrix.diagonal (0 : Fin N → F))
    rw [Fintype.card_fin] at hrank
    simpa [hz] using hrank

end DiagonalRank
