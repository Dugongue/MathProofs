import MixedLoopMarks
import PairedKernelNondegenerate
import PairedKernelEquation

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {r l F L : Type*} [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]
  [Field F] [Field L]

/-- In a rank-splitting decomposition, an unmarked pair on one side has
zero constant columns on that side if the full kernel separates base-field
row functionals. The marks on the side may include inactive loops. -/
theorem paired_constant_columns_zero_off_live_mark_block
    (B : Matrix r (l ⊕ l) F) (J : Finset l)
    (es : List (PairVertex r l × PairVertex r l))
    (hmark : ∀ p ∈ es, p.1 ≠ p.2 → ∃ j ∈ J, p = pairEdge r j)
    (ψ : MvPolynomial (EdgeVariables es) F →+* L)
    (G H : Matrix (PairVertex r l) (PairVertex r l) L)
    (hG : G = (mixedEdgeMatrix (pairedConstant B) es).map ψ + H)
    (hRank : G.rank = ((mixedEdgeMatrix (pairedConstant B) es).map ψ).rank + H.rank)
    (hKernel : kernelRowNondegenerate G (ψ.comp C))
    (i : l) (hi : i ∉ J) :
    (∀ a : r, B a (Sum.inl i) = 0) ∧ (∀ a : r, B a (Sum.inr i) = 0) := by
  let U := (mixedEdgeMatrix (pairedConstant B) es).map ψ
  have hstep (t : l ⊕ l) (ht : t = Sum.inl i ∨ t = Sum.inr i) :
      ∀ a : r, B a t = 0 := by
    have hmarkfree (p : PairVertex r l × PairVertex r l) (hp : p ∈ es) (hn : p.1 ≠ p.2) :
        Sum.inr t ≠ p.1 ∧ Sum.inr t ≠ p.2 := by
      obtain ⟨j,hj,rfl⟩ := hmark p hp hn
      have hij : i ≠ j := fun e => hi (e.symm ▸ hj)
      rcases ht with rfl | rfl <;> simp [pairEdge,hij]
    have hv (v : PairVertex r l) (p : PairVertex r l × PairVertex r l) (hp : p ∈ es)
        (hn : p.1 ≠ p.2) : (Sum.inr t,v) ≠ p ∧ (v,Sum.inr t) ≠ p :=
      ⟨fun h => (hmarkfree p hp hn).1 (congrArg Prod.fst h),
        fun h => (hmarkfree p hp hn).2 (congrArg Prod.snd h)⟩
    have hrow (a : r) : U (Sum.inr t) (Sum.inl a) = (ψ.comp C) (-B a t) := by
      change ψ (mixedEdgeMatrix (pairedConstant B) es (Sum.inr t) (Sum.inl a)) = _
      rw [mixedEdgeMatrix_entry_eq_C_of_no_live_mark _ _ _ _ (hv _)]
      rfl
    have hcol (j : l ⊕ l) : U (Sum.inr t) (Sum.inr j) = 0 := by
      change ψ (mixedEdgeMatrix (pairedConstant B) es (Sum.inr t) (Sum.inr j)) = _
      rw [mixedEdgeMatrix_entry_eq_C_of_no_live_mark _ _ _ _ (hv _)]
      change ψ (C 0) = 0
      exact map_zero (ψ.comp C)
    have hz := constant_column_eq_zero_of_rank_split G U H (ψ.comp C) hG hRank
      hKernel t (fun a => -B a t) hrow hcol
    intro a
    exact neg_eq_zero.mp (congrFun hz a)
  exact ⟨hstep _ (Or.inl rfl), hstep _ (Or.inr rfl)⟩

end MatchingRank

