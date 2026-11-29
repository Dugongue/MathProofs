import PairedRankWitness
import Mathlib.LinearAlgebra.Dimension.Free

open Matrix Module

namespace MatchingRank

variable {F : Type*} [Field F]

private theorem rank_of_field_mapped_matrix_le {L r c : Type*} [Field L] [Fintype r] [Fintype c]
    (A : Matrix r c F) (f : F →+* L) : (A.map f).rank ≤ A.rank := by
  classical
  let W := Submodule.span F (Set.range A.col)
  let d := finrank F W
  let b : Basis (Fin d) F W := Module.finBasis F W
  let column (j : c) : W := ⟨A.col j, Submodule.subset_span ⟨j,rfl⟩⟩
  let P : Matrix r (Fin d) F := Matrix.of fun i k => (b k : r → F) i
  let Q : Matrix (Fin d) c F := Matrix.of fun k j => b.repr (column j) k
  have hA : P * Q = A := by
    ext i j
    have h := congrArg (fun x : W => (x : r → F) i) (b.sum_repr (column j))
    change (P * Q) i j = A.col j i
    change ((∑ k, b.repr (column j) k • b k : W) : r → F) i = A.col j i at h
    simpa only [Matrix.mul_apply,P,Q,Matrix.of_apply,Submodule.coe_sum,
      Finset.sum_apply,Submodule.coe_smul,Pi.smul_apply,smul_eq_mul,mul_comm] using h
  have hmap := congrArg (fun M : Matrix r c F => M.map f) hA
  rw [Matrix.map_mul] at hmap
  have hr := (Matrix.rank_mul_le_left (P.map f) (Q.map f)).trans
    (Matrix.rank_le_card_width (P.map f))
  change ((P.map f) * (Q.map f)) = A.map f at hmap
  rw [hmap,Fintype.card_fin] at hr
  exact hr.trans_eq (Matrix.rank_eq_finrank_span_cols A).symm

private theorem rank_add_matrix_le {r c : Type*} [Fintype r] [Fintype c]
    (A B : Matrix r c F) : (A+B).rank ≤ A.rank+B.rank := by
  have hsub : LinearMap.range (A+B).mulVecLin ≤
      LinearMap.range A.mulVecLin ⊔ LinearMap.range B.mulVecLin := by
    rintro _ ⟨v,rfl⟩
    change (A+B) *ᵥ v ∈ _
    rw [add_mulVec]
    exact Submodule.add_mem_sup (LinearMap.mem_range_self A.mulVecLin v)
      (LinearMap.mem_range_self B.mulVecLin v)
  exact (Submodule.finrank_mono hsub).trans
    (Submodule.finrank_add_le_finrank_add_finrank _ _)

private theorem mixedEdgeMatrix_add_constant {x : Type*} [DecidableEq x]
    (A B : Matrix x x F) (es : List (x × x)) :
    mixedEdgeMatrix (A+B) es = A.map MvPolynomial.C + mixedEdgeMatrix B es := by
  induction es with
  | nil => ext i j; simp [mixedEdgeMatrix]
  | cons e es ih =>
    obtain ⟨a,b⟩ := e
    simp only [mixedEdgeMatrix,ih]
    ext i j
    simp only [Matrix.add_apply,Matrix.map_apply,map_add,MvPolynomial.rename_C]
    ring

/-- Removing a rank-r constant summand can lose at most r in the maximum
number of independent column pairs. The statement uses the generic mixed ranks. -/
theorem paired_rank_subadditive_of_constant_summand {r l : Type*}
    [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l]
    (A B : Matrix r (l ⊕ l) F) :
    (pairedMixedMatrix (A+B)).rank ≤ 2*A.rank+(pairedMixedMatrix B).rank := by
  have hc : pairedConstant (A+B) = pairedConstant A + pairedConstant B := by
    ext i j
    rcases i with i | i <;> rcases j with j | j <;> simp [pairedConstant,add_comm]
  let f : F →+* FractionRing (MvPolynomial (EdgeVariables (pairEdgeList r l)) F) :=
    (algebraMap (MvPolynomial (EdgeVariables (pairEdgeList r l)) F) _).comp MvPolynomial.C
  let C := (pairedConstant A).map f
  have hm : pairedMixedMatrix (A+B) = C + pairedMixedMatrix B := by
    unfold pairedMixedMatrix mixedFractionMatrix
    rw [hc,mixedEdgeMatrix_add_constant]
    ext i j
    simp [C,f]
  have hC : C.rank ≤ 2*A.rank := by
    have h := rank_of_field_mapped_matrix_le (pairedConstant A) f
    rw [pairedConstant,rank_bipartite_alternating] at h
    exact h
  rw [hm]
  exact (rank_add_matrix_le _ _).trans (Nat.add_le_add_right hC _)

end MatchingRank
