import PairedOddSeriesSetup
import MixedCorrectionBlocks
import PairedMaskGeometry

/-!
# The corrected odd-class data in a paired normal form

An irreducible identity-column representation with full-rank pairs has
a nontrivial odd series class. Its rank-preserving constant correction
is itself the alternating representation of a rectangular matrix.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {F : Type*} [Field F] {r l : Type}
  [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]

/-- The full odd-block data with a base-field bipartite correction,
ready for specializing newly added mark variables to zero. -/
theorem exists_corrected_paired_odd_block_of_identity_columns
    (A : Matrix r (l ⊕ l) F) (f : r ↪ (l ⊕ l)) (hA : A.submatrix id f = 1)
    (hpair : ∀ i : l, (selectedPairColumns A {i}).rank = 2)
    (hpos : 0 < pairedMatchingCount A)
    (hirr : ∀ B C : Matrix r (l ⊕ l) F, A = B+C →
      pairedMatchingCount A = B.rank + pairedMatchingCount C → B.rank = 0) :
    ∃ (S : Finset (PairVertex r l × PairVertex r l))
      (X : Finset (PairVertex r l)) (B : Matrix r (l ⊕ l) F),
      (∀ e, e ∈ pairEdgeList r l → e ∈ S.toList) ∧
      (∀ a b, (a,b) ∈ S → (a ∈ X ↔ b ∈ X)) ∧
      Odd X.card ∧ 3 ≤ X.card ∧
      (∀ i j, ¬(i ∈ X ∧ j ∈ X) → pairedConstant B i j = pairedConstant A i j) ∧
      let G := mixedFractionMatrix (pairedConstant A) S.toList
      let Q := mixedCorrectionFraction (pairedConstant A) (pairedConstant B) X S.toList
      G.rank = (pairedMixedMatrix A).rank ∧
      Q.rank = (principal G Xᶜ).rank ∧
      (G-Q).rank = X.card-1 ∧ G.rank = Q.rank + (G-Q).rank := by
  classical
  obtain ⟨S,x,X,hsub,hr,hn,hmark,hX,hodd,hlarge,hborder⟩ :=
    exists_paired_odd_series_of_identity_columns A f hA hpair hpos hirr
  let L := pairedConstant A
  let es := S.toList
  let G := mixedFractionMatrix L es
  have hd : ∀ i, L i i = 0 := pairedConstant_diag A
  have hs : ∀ i j, L i j = -L j i := pairedConstant_skew A
  obtain ⟨D,hD0,hDs,hDr,hDsub⟩ :=
    exists_base_field_correction_of_odd_series_class L hd hs es x X hn hX hodd hborder
  let K := replacePrincipalBlock L X D
  have hK0 (i : PairVertex r l) : K i i = 0 := by
    by_cases hi : i ∈ X
    · simp [K,replacePrincipalBlock,hi,hD0]
    · simp [K,replacePrincipalBlock,hi,hd]
  have hKs (i j : PairVertex r l) : K i j = -K j i := by
    by_cases hi : i ∈ X <;> by_cases hj : j ∈ X
    · simpa [K,replacePrincipalBlock,hi,hj] using hDs ⟨i,hi⟩ ⟨j,hj⟩
    all_goals simp [K,replacePrincipalBlock,hi,hj,hs i j]
  have hOff (i j : PairVertex r l) (h : ¬(i ∈ X ∧ j ∈ X)) : K i j = L i j := by
    by_cases hi : i ∈ X
    · have hj : j ∉ X := fun hj => h ⟨hi,hj⟩
      simp [K,replacePrincipalBlock,hi,hj]
    · simp [K,replacePrincipalBlock,hi]
  have hD : principal K X = D := by
    apply Matrix.ext
    intro i j
    change K i.val j.val = D i j
    simp [K,replacePrincipalBlock,i.property,j.property]
  let c : PairVertex r l → Bool := Sum.elim (fun _ => false) (fun _ => true)
  have hc (i j : PairVertex r l) (h : c i = c j) : L i j = 0 := by
    rcases i with (i | i) <;> rcases j with (j | j)
    · rfl
    · cases h
    · cases h
    · rfl
  have hcK := corrected_rank_preserves_bipartition L K hd hs hK0 hKs es X hOff
      (by rw [hD]; exact hDr) c hc
  obtain ⟨B,hK⟩ := exists_constant_of_bipartite_blocks K hKs
    (fun i j => hcK (Sum.inl i) (Sum.inl j) rfl)
    (fun i j => hcK (Sum.inr i) (Sum.inr j) rfl)
  have hsplit (a b : PairVertex r l) (hab : (a,b) ∈ S) : a ∈ X ↔ b ∈ X := by
    by_cases he : a = b
    · subst b
      rfl
    · rw [hX a,hX b,(hmark a b he).mp hab]
  have hE (e) (he : e ∈ pairEdgeList r l) : e ∈ S.toList :=
    Finset.mem_toList.mpr (hsub (Finset.mem_toList.mp
      ((mem_pairedMarkSet_toList_iff e).mpr he)))
  have hrs := rank_eq_exterior_add_series_card_sub_one G x (hn x) X hX hborder
  have hR := mixedCorrectionFraction_rank_blocks L K X es
  let Q := mixedCorrectionFraction L (pairedConstant B) X es
  have hQ : Q.rank = (principal G Xᶜ).rank := by
    change (mixedCorrectionFraction L (pairedConstant B) X es).rank = _
    rw [← hK]
    exact hR.1.trans (by rw [hD]; exact hDr)
  have hGQ : (G-Q).rank = X.card-1 := by
    change (G-mixedCorrectionFraction L (pairedConstant B) X es).rank = _
    rw [← hK]
    exact hR.2.trans (by rw [hD]; exact hDsub)
  refine ⟨S,X,B,hE,hsplit,hodd,hlarge,?_,hr,hQ,hGQ,?_⟩
  · simpa only [← hK] using hOff
  · change G.rank = Q.rank + (G-Q).rank
    rw [hQ,hGQ]
    exact hrs
end MatchingRank
