import MixedRowCongruence

/-!
# Rank-one row deletion along a base-field vector

An explicitly chosen coordinate normalization gives a projection which
kills the chosen row vector after any scalar extension. Its removed
constant summand has rank at most one.
-/

open Finset Matrix

namespace MatchingRank

variable {F K r c : Type*} [Field F] [Field K]
  [Fintype r] [DecidableEq r] [Fintype c]

/-- A projection killing a nonzero vector deletes a rank-at-most-one
constant summand from any rectangular matrix, and kills the same vector
in every field extension. -/
theorem exists_rank_one_row_projection
    (A : Matrix r c F) (b : r → F) (hb : b ≠ 0) (φ : F →+* K) :
    ∃ (P : Matrix r r F) (B : Matrix r c F),
      A = B + P*A ∧ B.rank ≤ 1 ∧ (P.map φ) *ᵥ (φ ∘ b) = 0 := by
  obtain ⟨i,hi⟩ := Function.ne_iff.mp hb
  have hbi : b i ≠ 0 := hi
  let w : r → F := Pi.single i (b i)⁻¹
  have hw : w ⬝ᵥ b = 1 := by
    change Pi.single i (b i)⁻¹ ⬝ᵥ b = 1
    rw [dotProduct_comm,dotProduct_single,mul_inv_cancel₀ hbi]
  let U := Matrix.vecMulVec b w
  let P := 1 - U
  let B := U*A
  have hp : P *ᵥ b = 0 := by
    change (1 - Matrix.vecMulVec b w) *ᵥ b = 0
    rw [Matrix.sub_mulVec,Matrix.one_mulVec,Matrix.vecMulVec_mulVec,hw]
    simp
  refine ⟨P,B,?_,?_,?_⟩
  · change A = U*A + (1-U)*A
    rw [Matrix.sub_mul,Matrix.one_mul,add_sub_cancel]
  · exact (Matrix.rank_mul_le_left U A).trans (Matrix.rank_vecMulVec_le b w)
  · funext j
    rw [← RingHom.map_mulVec, hp]
    exact map_zero φ

omit [DecidableEq r] in
/-- The block projection which acts on row vertices kills the lifted
vector supported on those vertices. -/
theorem rowBlockProjection_kills_lift [DecidableEq c]
    (M : Matrix r r K) (v : r → K) (h : M *ᵥ v = 0) :
    let D : Matrix (r ⊕ c) (r ⊕ c) K := Matrix.fromBlocks M 0 0 1
    D.mulVecLin (Sum.elim v (0 : c → K)) = 0 := by
  change (Matrix.fromBlocks M 0 0 1 : Matrix (r ⊕ c) (r ⊕ c) K) *ᵥ
    Sum.elim v (0 : c → K) = 0
  rw [Matrix.fromBlocks_mulVec]
  funext i
  rcases i with (i | i)
  · change (M *ᵥ v + (0 : Matrix r c K) *ᵥ (0 : c → K)) i = 0
    simp [h]
  · change ((0 : Matrix c r K) *ᵥ v + (1 : Matrix c c K) *ᵥ (0 : c → K)) i = 0
    simp

end MatchingRank
