import SkewPrincipal
import Mathlib.Data.Matrix.ColumnRowPartitioned

/-!
# Alternating Schur completion of an odd block

The base-field construction is the linear-algebraic part of the splitting step in
Geelen–Iwata, Proposition 3.1. It applies to a singular bottom block as well.
-/

open Finset Function Matrix Module

namespace MatchingRank

variable {F : Type*} [Field F] {m n : Type*} [Fintype m] [Fintype n]

private theorem rank_add_le_sum (A B : Matrix m n F) : (A + B).rank ≤ A.rank + B.rank := by
  let U := Submodule.span F (Set.range A.col)
  let V := Submodule.span F (Set.range B.col)
  have hspan : Submodule.span F (Set.range (A + B).col) ≤ U ⊔ V := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    change A.col i + B.col i ∈ U ⊔ V
    exact (U ⊔ V).add_mem (Submodule.mem_sup_left (Submodule.subset_span ⟨i, rfl⟩))
      (Submodule.mem_sup_right (Submodule.subset_span ⟨i, rfl⟩))
  rw [Matrix.rank_eq_finrank_span_cols, Matrix.rank_eq_finrank_span_cols A,
    Matrix.rank_eq_finrank_span_cols B]
  exact (Submodule.finrank_mono hspan).trans (Submodule.finrank_add_le_finrank_add_finrank U V)

private theorem exists_row_factor_of_rank {k : Type*} [Fintype k]
    (B : Matrix m n F) (C : Matrix k n F)
    (hr : (Matrix.fromRows B C).rank = C.rank) :
    ∃ H : Matrix m k F, H * C = B := by
  classical
  let U := Submodule.span F (Set.range C.row)
  let V := Submodule.span F (Set.range (Matrix.fromRows B C).row)
  have hle : U ≤ V := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    exact Submodule.subset_span ⟨Sum.inr i, rfl⟩
  have hUV : U = V := Submodule.eq_of_le_of_finrank_eq hle (by
    simpa only [U, V, Matrix.rank_eq_finrank_span_row] using hr.symm)
  have hrow (i : m) : B.row i ∈ LinearMap.range C.vecMulLinear := by
    rw [range_vecMulLinear, show Submodule.span F (Set.range C.row) = V from hUV]
    exact Submodule.subset_span ⟨Sum.inl i, rfl⟩
  choose r hr using hrow
  refine ⟨Matrix.of r, ?_⟩
  ext i j
  exact congrFun (hr i) j

omit [Fintype m] in
private theorem sandwich_diag (H : Matrix m n F) (C : Matrix n n F)
    (hdiag : ∀ i, C i i = 0) (hs : ∀ i j, C i j = -C j i) (i : m) :
    (H * C * Hᵀ) i i = 0 := by
  simp only [Matrix.mul_apply, Finset.sum_mul, Matrix.transpose_apply]
  rw [← Fintype.sum_prod_type' (fun a b : n => H i b * C b a * H i a)]
  apply Finset.sum_ninvolution Prod.swap
  · rintro ⟨a, b⟩
    change H i b * C b a * H i a + H i a * C a b * H i b = 0
    rw [hs b a]
    ring
  · rintro ⟨a, b⟩ hn he
    have h : b = a := congrArg Prod.fst he
    subst b
    apply hn
    simp [hdiag]
  · intro x
    exact mem_univ _
  · intro x
    exact Prod.swap_swap x

private theorem fromBlocks_supported_rank_le (B : Matrix m m F) :
    (Matrix.fromBlocks B (0 : Matrix m n F) (0 : Matrix n m F) (0 : Matrix n n F)).rank ≤
      B.rank := by
  classical
  let L : Matrix (m ⊕ n) m F := Matrix.fromRows 1 0
  let R : Matrix m (m ⊕ n) F := Matrix.fromCols 1 0
  have heq : L * B * R =
      Matrix.fromBlocks B (0 : Matrix m n F) (0 : Matrix n m F) (0 : Matrix n n F) := by
    simp [L, R]
    apply Matrix.ext
    rintro (i | i) (j | j) <;> rfl
  rw [← heq]
  exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)

/-- Complete the odd block preserving the bottom rank, and split off the residual
supported on the odd block. The rank equality is the series-class rank input. -/
theorem odd_alternating_rank_split (A : Matrix m m F) (B : Matrix m n F)
    (C : Matrix n n F)
    (hA0 : ∀ i, A i i = 0) (hAs : ∀ i j, A i j = -A j i)
    (hC0 : ∀ i, C i i = 0) (hCs : ∀ i j, C i j = -C j i)
    (hodd : Odd (Fintype.card m))
    (hborder : (Matrix.fromRows B C).rank = C.rank)
    (hr : (Matrix.fromBlocks A B (-Bᵀ) C).rank = C.rank + (Fintype.card m - 1)) :
    ∃ D : Matrix m m F,
      (∀ i, D i i = 0) ∧ (∀ i j, D i j = -D j i) ∧
      (Matrix.fromBlocks D B (-Bᵀ) C).rank = C.rank ∧ (A-D).rank = Fintype.card m-1 := by
  classical
  obtain ⟨H, hH⟩ := exists_row_factor_of_rank B C hborder
  let D := H * C * Hᵀ
  have hCT : Cᵀ = -C := by
    apply Matrix.ext
    intro i j
    exact hCs j i
  have hDT : Dᵀ = -D := by
    simp [D, Matrix.transpose_mul, hCT, Matrix.mul_assoc]
  have hD0 (i : m) : D i i = 0 := sandwich_diag H C hC0 hCs i
  have hDs (i j : m) : D i j = -D j i := congrFun (congrFun hDT j) i
  have hCH : C * Hᵀ = -Bᵀ := by
    rw [← hH, Matrix.transpose_mul, hCT, Matrix.neg_mul, neg_neg]
  let L : Matrix (m ⊕ n) n F := Matrix.fromRows H 1
  let R : Matrix n (m ⊕ n) F := Matrix.fromCols Hᵀ 1
  let Q := Matrix.fromBlocks D B (-Bᵀ) C
  have hQ : L * C * R = Q := by
    rw [show L = Matrix.fromRows H 1 from rfl, Matrix.fromRows_mul,
      show R = Matrix.fromCols Hᵀ 1 from rfl, Matrix.fromRows_mul_fromCols]
    simp [Q, D, hH, hCH]
  have hQr : Q.rank = C.rank := by
    apply le_antisymm
    · rw [← hQ]
      exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
    · exact Matrix.rank_submatrix_le Q Sum.inr Sum.inr
  let E : Matrix (m ⊕ n) (m ⊕ n) F :=
    Matrix.fromBlocks (A-D) 0 0 0
  have hsum : Q + E = Matrix.fromBlocks A B (-Bᵀ) C := by
    rw [show Q = Matrix.fromBlocks D B (-Bᵀ) C from rfl,
      show E = Matrix.fromBlocks (A-D) 0 0 0 from rfl, Matrix.fromBlocks_add]
    have ht : D + (A-D) = A := by abel
    simp [ht]
  have hE : E.rank ≤ (A-D).rank := fromBlocks_supported_rank_le _
  have hM := rank_add_le_sum Q E
  rw [hsum, hQr, hr] at hM
  have hlow : Fintype.card m-1 ≤ (A-D).rank := by omega
  have hdim : (A-D).rank ≤ Fintype.card m := Matrix.rank_le_card_width _
  have heven := even_rank_of_alternating (A-D)
    (fun i => by simp only [Matrix.sub_apply, hA0, hD0, sub_zero])
    (fun i j => by simp only [Matrix.sub_apply, hAs i j, hDs i j, neg_sub_neg, neg_sub])
  obtain ⟨k, hk⟩ := hodd
  obtain ⟨l, hl⟩ := heven
  exact ⟨D, hD0, hDs, hQr, by omega⟩

/-- The bottom-preserving completion is unique. This makes it independent of the
principal submatrix used to compute it. -/
theorem top_eq_sandwich_of_rank (D : Matrix m m F) (B : Matrix m n F)
    (C : Matrix n n F) (H : Matrix m n F) (hH : H * C = B)
    (hskew : Cᵀ = -C) (hr : (Matrix.fromBlocks D B (-Bᵀ) C).rank = C.rank) :
    D = H * C * Hᵀ := by
  let P := Matrix.fromCols D B
  let Q := Matrix.fromCols (-Bᵀ) C
  have hQP : (Matrix.fromRows P Q).rank = C.rank := hr
  have hQ₁ : Q.rank ≤ C.rank := by
    rw [← hQP]
    exact Matrix.rank_submatrix_le (Matrix.fromRows P Q) Sum.inr id
  have hQ₂ : C.rank ≤ Q.rank := Matrix.rank_submatrix_le Q id Sum.inr
  obtain ⟨G, hG⟩ := exists_row_factor_of_rank P Q (hQP.trans (le_antisymm hQ₁ hQ₂).symm)
  rw [show Q = Matrix.fromCols (-Bᵀ) C from rfl, Matrix.mul_fromCols] at hG
  have h₁ : G * (-Bᵀ) = D :=
    congrArg (fun X : Matrix m (m ⊕ n) F => X.submatrix id Sum.inl) hG
  have h₂ : G * C = B :=
    congrArg (fun X : Matrix m (m ⊕ n) F => X.submatrix id Sum.inr) hG
  have hCH : C * Hᵀ = -Bᵀ := by
    rw [← hH, Matrix.transpose_mul, hskew, Matrix.neg_mul, neg_neg]
  rw [← h₁, ← hCH, ← Matrix.mul_assoc, h₂, hH]

end MatchingRank
