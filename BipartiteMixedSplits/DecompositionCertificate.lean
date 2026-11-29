import DiagonalMatching
import PairedRankWitness

open Matrix Module

namespace DiagonalRank

variable {F : Type*} [Field F] {N : ℕ}

/-- The matrix whose paired columns are the coordinate vector and matrix column. -/
def coordinatePairMatrix (A : Matrix (Fin N) (Fin N) F) :
    Matrix (Fin N) (Fin N ⊕ Fin N) F :=
  Matrix.of fun i j => (Sum.elim (fun k => Pi.single k (1 : F)) A.col j) i

/-- Select both columns of each pair lying in a class of the partition. -/
def pairClassMatrix {m : ℕ} (B : Matrix (Fin N) (Fin N ⊕ Fin N) F)
    (p : Fin N → Fin m) (j : Fin m) :
    Matrix (Fin N) ({i // p i = j} ⊕ {i // p i = j}) F :=
  B.submatrix id (Sum.map Subtype.val Subtype.val)

theorem quotient_certificate_of_matrix_decomposition
    (A : Matrix (Fin N) (Fin N) F) {m : ℕ} (p : Fin N → Fin m)
    (J : Finset (Fin N)) (hJ : LinearIndependent F (pairedColumns A J))
    (B₁ B₂ : Matrix (Fin N) (Fin N ⊕ Fin N) F)
    (hsplit : coordinatePairMatrix A = B₁ + B₂)
    (hcost : B₁.rank + ∑ j, (pairClassMatrix B₂ p j).rank / 2 ≤ J.card) :
    HasMatchingCertificate A := by
  let U := Submodule.span F (Set.range B₁.col)
  have hcol (z : Fin N ⊕ Fin N) :
      U.mkQ ((coordinatePairMatrix A).col z) = U.mkQ (B₂.col z) := by
    rw [hsplit]
    change U.mkQ (B₁.col z + B₂.col z) = U.mkQ (B₂.col z)
    have hz : B₁.col z ∈ LinearMap.ker U.mkQ := by
      rw [Submodule.ker_mkQ]
      exact Submodule.subset_span ⟨z,rfl⟩
    rw [map_add, LinearMap.mem_ker.mp hz, zero_add]
  have hdim (j : Fin m) :
      finrank F (quotientBlockSpan A U p j) ≤ (pairClassMatrix B₂ p j).rank := by
    let L := Submodule.span F (Set.range (pairClassMatrix B₂ p j).col)
    have hsub : quotientBlockSpan A U p j ≤ L.map U.mkQ := by
      apply Submodule.span_le.mpr
      rintro w (⟨i,rfl⟩ | ⟨i,rfl⟩)
      · have hi : B₂.col (Sum.inl i.val) ∈ L :=
          Submodule.subset_span ⟨Sum.inl i,rfl⟩
        exact ⟨_,hi,(hcol (Sum.inl i.val)).symm⟩
      · have hi : B₂.col (Sum.inr i.val) ∈ L :=
          Submodule.subset_span ⟨Sum.inr i,rfl⟩
        exact ⟨_,hi,(hcol (Sum.inr i.val)).symm⟩
    rw [Matrix.rank_eq_finrank_span_cols]
    exact (Submodule.finrank_mono hsub).trans (Submodule.finrank_map_le _ _)
  refine ⟨J,m,U,p,hJ,?_⟩
  have hr : finrank F U = B₁.rank := (Matrix.rank_eq_finrank_span_cols B₁).symm
  rw [hr]
  refine le_trans (Nat.add_le_add_left (Finset.sum_le_sum ?_) _) hcost
  intro j _
  exact Nat.div_le_div_right (hdim j)

/-- The generic mixed rank computes the block-cost threshold sufficient for the
quotient certificate. An independently chosen maximum matching is unnecessary. -/
theorem quotient_certificate_of_generic_rank_decomposition
    (A : Matrix (Fin N) (Fin N) F) {m : ℕ} (p : Fin N → Fin m)
    (B₁ B₂ : Matrix (Fin N) (Fin N ⊕ Fin N) F)
    (hsplit : coordinatePairMatrix A = B₁ + B₂)
    (hcost : B₁.rank + ∑ j, (pairClassMatrix B₂ p j).rank / 2 ≤
      ((MatchingRank.pairedMixedMatrix (coordinatePairMatrix A)).rank - 2*N) / 2) :
    HasMatchingCertificate A := by
  obtain ⟨J, hJ, hRank, _⟩ :=
    MatchingRank.paired_mixed_rank_of_maximum_independent_pairs (coordinatePairMatrix A)
  rw [Fintype.card_fin] at hRank
  have hcard : ((MatchingRank.pairedMixedMatrix (coordinatePairMatrix A)).rank - 2*N) / 2 =
      J.card := by omega
  rw [hcard] at hcost
  have hcols : (MatchingRank.selectedPairColumns (coordinatePairMatrix A) J).col =
      pairedColumns A J := by
    funext z i
    cases z <;> rfl
  rw [hcols] at hJ
  exact quotient_certificate_of_matrix_decomposition A p J hJ B₁ B₂ hsplit hcost

end DiagonalRank
