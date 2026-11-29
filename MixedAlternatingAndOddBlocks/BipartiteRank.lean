import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic

/-!
# Ranks of alternating bipartite blocks

A bipartite alternating block has twice the rank of the rectangular
off-diagonal matrix. In particular a nonsingular such block has equally
many vertices on each side and a full-rank off-diagonal matrix.
-/

open Matrix Module

namespace MatchingRank

variable {F : Type*} [Field F] {a b c d : Type*}
  [Fintype a] [Fintype b] [Fintype c] [Fintype d]

omit [Fintype a] [Fintype c] in
/-- A rectangular block diagonal has the sum of the two ranks. -/
theorem rank_fromBlocks_rect_diagonal (A : Matrix a b F) (B : Matrix c d F) :
    (Matrix.fromBlocks A (0 : Matrix a d F) (0 : Matrix c b F) B).rank = A.rank + B.rank := by
  let G := Matrix.fromBlocks A (0 : Matrix a d F) (0 : Matrix c b F) B
  have happ (v : b ⊕ d → F) :
      G.mulVecLin v = Sum.elim (A.mulVecLin (v ∘ Sum.inl)) (B.mulVecLin (v ∘ Sum.inr)) := by
    change (Matrix.fromBlocks A (0 : Matrix a d F) (0 : Matrix c b F) B) *ᵥ v = _
    rw [Matrix.fromBlocks_mulVec]
    simp
  let e : LinearMap.ker G.mulVecLin ≃ₗ[F]
      (LinearMap.ker A.mulVecLin) × (LinearMap.ker B.mulVecLin) :=
    { toFun := fun v =>
        (⟨v.val ∘ Sum.inl, by
          have hv : G.mulVecLin v.val = 0 := v.property
          rw [happ] at hv
          exact funext fun i => congrFun hv (Sum.inl i)⟩,
        ⟨v.val ∘ Sum.inr, by
          have hv : G.mulVecLin v.val = 0 := v.property
          rw [happ] at hv
          exact funext fun i => congrFun hv (Sum.inr i)⟩)
      invFun := fun p => ⟨Sum.elim p.1.val p.2.val, by
        rw [LinearMap.mem_ker, happ]
        have h₁ : A.mulVecLin p.1.val = 0 := p.1.property
        have h₂ : B.mulVecLin p.2.val = 0 := p.2.property
        change Sum.elim (A.mulVecLin p.1.val) (B.mulVecLin p.2.val) = 0
        rw [h₁,h₂]
        funext i
        cases i <;> rfl⟩
      left_inv := fun v => Subtype.ext (funext (fun i => by cases i <;> rfl))
      right_inv := fun _ => rfl
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have he := e.finrank_eq
  rw [Module.finrank_prod] at he
  have ha := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  have hb := LinearMap.finrank_range_add_finrank_ker B.mulVecLin
  have hG := LinearMap.finrank_range_add_finrank_ker G.mulVecLin
  change A.rank + finrank F (LinearMap.ker A.mulVecLin) = finrank F (b → F) at ha
  change B.rank + finrank F (LinearMap.ker B.mulVecLin) = finrank F (d → F) at hb
  change G.rank + finrank F (LinearMap.ker G.mulVecLin) = finrank F (b ⊕ d → F) at hG
  rw [Module.finrank_pi] at ha hb
  rw [Module.finrank_pi, Fintype.card_sum] at hG
  change G.rank = A.rank + B.rank
  omega

/-- The alternating matrix of a rectangular bipartite block has twice its rank. -/
theorem rank_bipartite_alternating (A : Matrix a b F) :
    (Matrix.fromBlocks (0 : Matrix a a F) A (-Aᵀ) (0 : Matrix b b F)).rank =
      2*A.rank := by
  let B := Matrix.fromBlocks (0 : Matrix a a F) A (-Aᵀ) (0 : Matrix b b F)
  let e : b ⊕ a ≃ a ⊕ b := Equiv.sumComm _ _
  have h := Matrix.rank_submatrix B (Equiv.refl (a ⊕ b)) e
  have hb : B.submatrix (Equiv.refl (a ⊕ b)) e =
      Matrix.fromBlocks A (0 : Matrix a a F) (0 : Matrix b b F) (-Aᵀ) := by
    apply Matrix.ext
    rintro (i | i) (j | j) <;> rfl
  rw [hb, rank_fromBlocks_rect_diagonal] at h
  have hneg : -Aᵀ = (-1 : F) • Aᵀ := by ext i j; simp [Matrix.smul_apply]
  rw [hneg, Matrix.rank_smul_of_mem_nonZeroDivisors _
    (mem_nonZeroDivisors_of_ne_zero (neg_ne_zero.mpr (one_ne_zero : (1:F) ≠ 0))),
    Matrix.rank_transpose] at h
  change B.rank = 2*A.rank
  omega

/-- A nonsingular alternating bipartite block forces both sides to have the
same number of vertices and the off-diagonal block to have full column rank. -/
theorem bipartite_alternating_full_rank_of_det_ne_zero
    [DecidableEq a] [DecidableEq b] (A : Matrix a b F)
    (h : (Matrix.fromBlocks (0 : Matrix a a F) A (-Aᵀ) (0 : Matrix b b F)).det ≠ 0) :
    Fintype.card a = Fintype.card b ∧ A.rank = Fintype.card b := by
  have hr := Matrix.rank_of_det_ne_zero h
  rw [rank_bipartite_alternating, Fintype.card_sum] at hr
  have h₁ := Matrix.rank_le_card_width A
  have h₂ := Matrix.rank_le_card_height A
  omega

end MatchingRank
