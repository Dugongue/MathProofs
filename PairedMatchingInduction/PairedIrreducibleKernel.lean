import RowProjection
import PairedIrreducibility
import KernelAnnihilatorRank

/-!
# Irreducibility forces nondegenerate kernel row coordinates

An annihilating ground-field row functional represents a nonzero vector
in the range of the generic skew matrix. Projecting it away strictly
reduces that rank while discarding a rank-at-most-one constant summand,
contradicting matching-count irreducibility.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [DecidableEq r]
  [Fintype l] [DecidableEq l]

/-- All nonzero base-field row functionals are detected by the generic
paired kernel of a matching-count-irreducible representation. -/
theorem paired_kernelRowNondegenerate_of_irreducible (A : Matrix r (l ⊕ l) F)
    (hirr : ∀ B C : Matrix r (l ⊕ l) F, A = B+C →
      pairedMatchingCount A = B.rank + pairedMatchingCount C → B.rank = 0) :
    kernelRowNondegenerate (pairedMixedMatrix A)
      ((algebraMap (MvPolynomial (EdgeVariables (pairEdgeList r l)) F)
        (FractionRing (MvPolynomial (EdgeVariables (pairEdgeList r l)) F))).comp C) := by
  classical
  let es := pairEdgeList r l
  let G := pairedMixedMatrix A
  let φ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
    (algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
  change kernelRowNondegenerate G φ
  intro b hb
  by_contra! hbad
  let z : PairVertex r l → FractionRing (MvPolynomial (EdgeVariables es) F) :=
    Sum.elim (φ ∘ b) 0
  have hz : z ≠ 0 := by
    obtain ⟨i,hi⟩ := Function.ne_iff.mp hb
    intro he
    have hz' : φ (b i) = 0 := congrFun he (Sum.inl i)
    exact hi (φ.injective (hz'.trans (map_zero φ).symm))
  have hsG : ∀ i j, G i j = -G j i :=
    mixed_fraction_matrix_skew (pairedConstant A) (pairedConstant_skew A) es
  have hdot (v : PairVertex r l → FractionRing (MvPolynomial (EdgeVariables es) F))
      (hv : v ∈ LinearMap.ker G.mulVecLin) : z ⬝ᵥ v = 0 := by
    rw [dotProduct,Fintype.sum_sum_type]
    simpa only [z,Sum.elim_inl,Sum.elim_inr,Function.comp_apply,
      Pi.zero_apply,zero_mul,sum_const_zero,add_zero] using hbad ⟨v,hv⟩
  have hmem := mem_range_of_annihilates_skew_kernel G hsG z hdot
  obtain ⟨P,B,hA,hB,hPb⟩ := exists_rank_one_row_projection A b hb φ
  let D : Matrix (PairVertex r l) (PairVertex r l)
      (FractionRing (MvPolynomial (EdgeVariables es) F)) :=
    Matrix.fromBlocks (P.map φ) 0 0 1
  have hzD : D *ᵥ z = 0 := rowBlockProjection_kills_lift
    (P.map φ) (φ ∘ b) hPb (c := l ⊕ l)
  have hstrict := rank_mul_strict_of_kills_nonzero_range D G z hz hmem hzD
  have hcong : pairedMixedMatrix (P*A) = D * G * Dᵀ := by
    apply mixed_rectangularAlternating_row_congruence A P es
    intro p hp _
    obtain ⟨i,rfl⟩ := (mem_pairEdgeList_iff p).mp hp
    exact ⟨Sum.inl i,Sum.inr i,rfl⟩
  have hdrop : (pairedMixedMatrix (P*A)).rank < (pairedMixedMatrix A).rank := by
    rw [hcong]
    exact (rank_mul_le_left _ _).trans_lt hstrict
  rw [paired_mixed_rank_eq_matchingCount (P*A),paired_mixed_rank_eq_matchingCount A] at hdrop
  have hle := pairedMatchingCount_add_le B (P*A)
  rw [← hA] at hle
  have heq : pairedMatchingCount A = B.rank + pairedMatchingCount (P*A) := by omega
  have hzer := hirr B (P*A) hA heq
  omega

/-- Matching-count irreducibility and nonzero base columns imply the
no-coloop condition for the original paired mixed matrix. -/
theorem paired_no_coloop_of_irreducible_nonzero_columns (A : Matrix r (l ⊕ l) F)
    (hirr : ∀ B C : Matrix r (l ⊕ l) F, A = B+C →
      pairedMatchingCount A = B.rank + pairedMatchingCount C → B.rank = 0)
    (hcol : ∀ j : l ⊕ l, A.col j ≠ 0) :
    ∀ a : PairVertex r l, kernelCoordinate (pairedMixedMatrix A) a ≠ 0 := by
  apply paired_no_coloop_of_kernelRowNondegenerate A (pairEdgeList r l) _ hcol
    (paired_kernelRowNondegenerate_of_irreducible A hirr)
  intro p hp _
  obtain ⟨i,hi⟩ := (mem_pairEdgeList_iff p).mp hp
  exact ⟨i,hi.symm⟩

end MatchingRank
