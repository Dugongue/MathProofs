import PairedDeficientPairs

/-!
# Compressing a paired representation to basis rows

Selecting independent spanning rows preserves every paired column rank.
Decompositions and half-rank cost bounds lift back through the row
factor, which can only lower the summand and block ranks.
-/

open Finset Matrix Module

namespace MatchingRank

variable {F a r l c : Type*} [Field F] [Fintype a] [Fintype r]
  [Fintype l] [Fintype c] [DecidableEq a] [DecidableEq r] [DecidableEq l]

omit [Fintype a] [Fintype l] [DecidableEq a] [DecidableEq r] [DecidableEq l] in
/-- Selecting a basis among the rows gives a full-row-rank matrix and
a row factor that reconstructs every original row. -/
theorem exists_full_row_rank_basis_factor (A : Matrix r c F) :
    ∃ (k : ℕ) (g : Fin k ↪ r) (L : Matrix r (Fin k) F),
      (A.submatrix g id).rank = k ∧ A = L * (A.submatrix g id) := by
  classical
  obtain ⟨s,p,hp,hspan,hlin⟩ := exists_linearIndependent' F A.row
  let : Fintype s := Fintype.ofInjective p hp
  let k := Fintype.card s
  let e : Fin k ≃ s := (Fintype.equivFin s).symm
  let g : Fin k ↪ r := e.toEmbedding.trans ⟨p,hp⟩
  let C := A.submatrix g id
  have hC : LinearIndependent F C.row := hlin.comp e e.injective
  let b := Basis.span hC
  have hrange : Set.range C.row = Set.range (A.row ∘ p) := by
    ext v
    constructor
    · rintro ⟨i,rfl⟩
      exact ⟨e i,rfl⟩
    · rintro ⟨i,rfl⟩
      refine ⟨e.symm i,?_⟩
      change A.row (p (e (e.symm i))) = A.row (p i)
      rw [e.apply_symm_apply]
  let OrigRow (i : r) : Submodule.span F (Set.range C.row) :=
    ⟨A.row i,by rw [hrange,hspan]; exact Submodule.subset_span ⟨i,rfl⟩⟩
  let L : Matrix r (Fin k) F := Matrix.of (fun i j => b.repr (OrigRow i) j)
  refine ⟨k,g,L,?_ ,?_⟩
  · simpa only [Fintype.card_fin] using hC.rank_matrix
  · apply Matrix.ext
    intro i j
    have h := congrArg (Submodule.subtype (Submodule.span F (Set.range C.row)))
      (b.sum_repr (OrigRow i))
    have hbi (t : Fin k) : (b t : c → F) = C.row t := Basis.coe_span_apply hC t
    simp only [map_sum,map_smul,Submodule.subtype_apply,hbi] at h
    have hj := congrFun h j
    change A.row i j = (L*C) i j
    symm
    simpa only [Matrix.mul_apply,L,Matrix.of_apply,Finset.sum_apply,
      Pi.smul_apply,smul_eq_mul,Matrix.row,OrigRow] using hj

omit [Fintype r] [Fintype l] [Fintype c] [DecidableEq a] [DecidableEq r] [DecidableEq l] in
/-- Multiplying rows commutes with restricting to a fixed collection of pairs. -/
theorem selectedPairColumns_left_mul
    (L : Matrix r a F) (A : Matrix a (l ⊕ l) F) (J : Finset l) :
    selectedPairColumns (L*A) J = L * selectedPairColumns A J := by
  ext i j
  rfl

omit [Fintype c] in
/-- A row map cannot increase the independent pair count. -/
theorem pairedMatchingCount_left_mul_le (L : Matrix r a F) (A : Matrix a (l ⊕ l) F) :
    pairedMatchingCount (L*A) ≤ pairedMatchingCount A := by
  obtain ⟨J,hJ,hmax,_⟩ := paired_mixed_rank_of_maximum_independent_pairs (L*A)
  obtain ⟨T,_,hT,hAle⟩ := paired_mixed_rank_of_maximum_independent_pairs A
  have hr := (full_column_rank_iff_independent _).mpr hJ
  rw [selectedPairColumns_left_mul L A J] at hr
  have hle := Matrix.rank_mul_le_right L (selectedPairColumns A J)
  have hup := Matrix.rank_le_card_width (selectedPairColumns A J)
  have he : (selectedPairColumns A J).rank = Fintype.card (↥J ⊕ ↥J) := by omega
  have hcmp := hAle J ((full_column_rank_iff_independent _).mp he)
  rw [paired_mixed_rank_eq_matchingCount] at hmax hT
  omega

omit [Fintype a] [Fintype r] [Fintype l] [Fintype c] [DecidableEq a] [DecidableEq r] [DecidableEq l] in
/-- A basis-row compression preserves every rank selected by pairs. -/
theorem rank_selectedPairColumns_eq_of_basis_factor (A : Matrix r (l ⊕ l) F)
    (k : ℕ) (g : Fin k ↪ r) (L : Matrix r (Fin k) F)
    (hA : A = L * (A.submatrix g id)) (J : Finset l) :
    (selectedPairColumns A J).rank = (selectedPairColumns (A.submatrix g id) J).rank := by
  apply le_antisymm
  · conv_lhs => rw [hA]
    rw [selectedPairColumns_left_mul]
    exact Matrix.rank_mul_le_right _ _
  · exact Matrix.rank_submatrix_le (selectedPairColumns A J) g id

omit [Fintype a] [DecidableEq a] [Fintype c] in
/-- Every basis-row compression preserves the exact matching count. -/
theorem pairedMatchingCount_eq_of_basis_factor (A : Matrix r (l ⊕ l) F)
    (k : ℕ) (g : Fin k ↪ r) (L : Matrix r (Fin k) F)
    (hA : A = L * (A.submatrix g id)) :
    pairedMatchingCount A = pairedMatchingCount (A.submatrix g id) := by
  have hlo : pairedMatchingCount A ≤ pairedMatchingCount (A.submatrix g id) := by
    conv_lhs => rw [hA]
    exact pairedMatchingCount_left_mul_le L (A.submatrix g id)
  obtain ⟨J,hJ,hmax,_⟩ := paired_mixed_rank_of_maximum_independent_pairs (A.submatrix g id)
  obtain ⟨T,_,hT,hAle⟩ := paired_mixed_rank_of_maximum_independent_pairs A
  have he := (full_column_rank_iff_independent _).mpr hJ
  rw [← rank_selectedPairColumns_eq_of_basis_factor A k g L hA J] at he
  have hcmp := hAle J ((full_column_rank_iff_independent _).mp he)
  rw [paired_mixed_rank_eq_matchingCount] at hmax hT
  omega

omit [Fintype c] in
/-- Matching-count irreducibility descends along any row factor with
equal matching count. -/
theorem paired_irreducible_of_row_factor
    (A : Matrix r (l ⊕ l) F) (C : Matrix a (l ⊕ l) F) (L : Matrix r a F)
    (hA : A = L*C) (hc : pairedMatchingCount A = pairedMatchingCount C)
    (hirr : ∀ B E : Matrix r (l ⊕ l) F, A = B+E →
      pairedMatchingCount A = B.rank + pairedMatchingCount E → B.rank = 0) :
    ∀ B E : Matrix a (l ⊕ l) F, C = B+E →
      pairedMatchingCount C = B.rank + pairedMatchingCount E → B.rank = 0 := by
  intro B E hC hs
  have h := pairedMatchingCount_add_le (L*B) (L*E)
  have hsum : A = L*B + L*E := by rw [hA,hC,Matrix.mul_add]
  rw [← hsum] at h
  have hr := Matrix.rank_mul_le_right L B
  have he := pairedMatchingCount_left_mul_le L E
  have hs' : pairedMatchingCount A = (L*B).rank + pairedMatchingCount (L*E) := by omega
  have hz := hirr (L*B) (L*E) hsum hs'
  omega

end MatchingRank
