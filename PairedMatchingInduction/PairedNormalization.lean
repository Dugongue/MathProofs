import PairedBlockCostFinish
import PairedIrreducibleKernel

/-!
# Normalizing paired row coordinates

An invertible row transformation preserves every selected pair rank,
the exact paired matching count, irreducibility and the reduced cost
split. Thus unit-column normalization loses no mathematical data.
-/

open Finset Matrix

namespace MatchingRank

variable {F : Type*} [Field F] {r l : Type}
  [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]

omit [Fintype l] [DecidableEq l] in
/-- Invertible row multiplication preserves ordinary rank. -/
theorem rank_row_mul_eq_of_det_ne_zero {c : Type*} [Fintype c]
    (R : Matrix r r F) (A : Matrix r c F) (hR : R.det ≠ 0) :
    (R*A).rank = A.rank := by
  have hinv : R⁻¹ * (R*A) = A := by
    rw [← Matrix.mul_assoc,Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR),Matrix.one_mul]
  refine le_antisymm (Matrix.rank_mul_le_right _ _) ?_
  have h := Matrix.rank_mul_le_right R⁻¹ (R*A)
  rwa [hinv] at h

omit [Fintype l] [DecidableEq l] in
/-- Invertible row multiplication preserves any selected pair rank. -/
theorem selectedPairRank_row_mul_eq
    (R : Matrix r r F) (A : Matrix r (l ⊕ l) F) (J : Finset l)
    (hR : R.det ≠ 0) :
    (selectedPairColumns (R*A) J).rank = (selectedPairColumns A J).rank := by
  rw [selectedPairColumns_left_mul]
  exact rank_row_mul_eq_of_det_ne_zero R _ hR

/-- Invertible row multiplication preserves the matching count. -/
theorem pairedMatchingCount_row_mul_eq
    (R : Matrix r r F) (A : Matrix r (l ⊕ l) F) (hR : R.det ≠ 0) :
    pairedMatchingCount (R*A) = pairedMatchingCount A := by
  have hinv : R⁻¹ * (R*A) = A := by
    rw [← Matrix.mul_assoc,Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR),Matrix.one_mul]
  refine le_antisymm (pairedMatchingCount_left_mul_le R A) ?_
  have h := pairedMatchingCount_left_mul_le R⁻¹ (R*A)
  rwa [hinv] at h

/-- Irreducibility is preserved by invertible row multiplication. -/
theorem paired_irreducible_row_mul
    (R : Matrix r r F) (A : Matrix r (l ⊕ l) F) (hR : R.det ≠ 0)
    (hirr : ∀ B C : Matrix r (l ⊕ l) F, A = B+C →
      pairedMatchingCount A = B.rank + pairedMatchingCount C → B.rank = 0) :
    ∀ B C : Matrix r (l ⊕ l) F, R*A = B+C →
      pairedMatchingCount (R*A) = B.rank + pairedMatchingCount C → B.rank = 0 := by
  have hinv : A = R⁻¹ * (R*A) := by
    rw [← Matrix.mul_assoc,Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR),Matrix.one_mul]
  exact paired_irreducible_of_row_factor A (R*A) R⁻¹ hinv
    (pairedMatchingCount_row_mul_eq R A hR).symm hirr

/-- A reduced cost split of an invertible row transform is a cost split
of the original matrix. -/
theorem pairedCostBlockSplit_of_invertible_row_mul
    (R : Matrix r r F) (A : Matrix r (l ⊕ l) F) (hR : R.det ≠ 0)
    (h : PairedCostBlockSplit r l (R*A)) : PairedCostBlockSplit r l A := by
  obtain ⟨J,hJ,hstep⟩ := h
  refine ⟨J,hJ,?_⟩
  rw [selectedPairColumns_left_mul,
    pairedMatchingCount_row_mul_eq R _ hR,
    selectedPairRank_row_mul_eq R A J hR,
    pairedMatchingCount_row_mul_eq R A hR] at hstep
  exact hstep

omit [Fintype l] [DecidableEq l] [DecidableEq r] in
/-- If each pair has rank two, every ordinary column is nonzero. -/
theorem paired_nonzero_columns_of_full_pair_ranks
    (A : Matrix r (l ⊕ l) F) (h : ∀ i : l, (selectedPairColumns A {i}).rank = 2) :
    ∀ j : l ⊕ l, A.col j ≠ 0 := by
  classical
  have hind (j : l) : LinearIndependent F (selectedPairColumns A {j}).col := by
    apply (full_column_rank_iff_independent _).mp
    rw [h,Fintype.card_sum,Fintype.card_coe,Finset.card_singleton]
  rintro (i | i)
  · exact LinearIndependent.ne_zero (Sum.inl ⟨i,Finset.mem_singleton_self i⟩) (hind i)
  · exact LinearIndependent.ne_zero (Sum.inr ⟨i,Finset.mem_singleton_self i⟩) (hind i)

end MatchingRank
