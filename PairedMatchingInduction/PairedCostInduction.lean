import PairedComplementCostLift

/-!
# Strong induction from the reduced paired splitting step

This packages the ordinary rank and partition reductions around the
geometric splitting step. The premise is the nonempty cost block for
an irreducible representation with full row rank and rank-two pairs.
-/

open Finset Matrix

namespace MatchingRank

variable {F : Type*} [Field F]

/-- The reduced geometric splitting goal for a paired representation. -/
def PairedCostBlockSplit (r l : Type) [Fintype r] [DecidableEq r]
    [Fintype l] [DecidableEq l] (A : Matrix r (l ⊕ l) F) : Prop :=
  ∃ X : Finset l, X.Nonempty ∧
    pairedMatchingCount (selectedPairColumns A Xᶜ) +
      (selectedPairColumns A X).rank / 2 ≤ pairedMatchingCount A

/-- The reduced splitting statement suffices for the general rank-cost
certificate by strong induction on the number of pair labels. -/
theorem pairedCostWitness_of_reduced_split
    (step : ∀ (r l : Type) [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]
      (A : Matrix r (l ⊕ l) F), A.rank = Fintype.card r →
      (∀ i : l, (selectedPairColumns A {i}).rank = 2) →
      0 < pairedMatchingCount A →
      (∀ B C : Matrix r (l ⊕ l) F, A = B+C →
        pairedMatchingCount A = B.rank + pairedMatchingCount C → B.rank = 0) →
      PairedCostBlockSplit r l A)
    (r l : Type) [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]
    (A : Matrix r (l ⊕ l) F) :
    PairedCostWitness A := by
  classical
  suffices h : ∀ (n : ℕ) (R L : Type) [Fintype R] [DecidableEq R]
      [Fintype L] [DecidableEq L] (B : Matrix R (L ⊕ L) F),
      Fintype.card L = n → PairedCostWitness B from h _ r l A rfl
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro R L _ _ _ _ A hcard
    obtain ⟨B,C,hA,hbudget,hirr⟩ := exists_irreducible_constant_summand A
    apply pairedCostWitness_of_exact_constant_summand A B C hA hbudget
    by_cases hz : pairedMatchingCount C = 0
    · exact pairedCostWitness_of_matchingCount_zero C hz
    let Good := (Finset.univ : Finset L).filter fun i => (selectedPairColumns C {i}).rank = 2
    by_cases hall : Good = Finset.univ
    · have htwo (i : L) : (selectedPairColumns C {i}).rank = 2 := by
        have hi : i ∈ Good := hall ▸ Finset.mem_univ i
        exact (Finset.mem_filter.mp hi).2
      obtain ⟨k,g,T,hfull,hfactor⟩ := exists_full_row_rank_basis_factor C
      let D := C.submatrix g id
      have heq := pairedMatchingCount_eq_of_basis_factor C k g T hfactor
      apply pairedCostWitness_of_row_factor C D T hfactor heq
      have hDfull : D.rank = Fintype.card (Fin k) := by
        rw [Fintype.card_fin]
        exact hfull
      have hDtwo (i : L) : (selectedPairColumns D {i}).rank = 2 :=
        (rank_selectedPairColumns_eq_of_basis_factor C k g T hfactor {i}).symm.trans (htwo i)
      have hDpos : 0 < pairedMatchingCount D := Nat.pos_of_ne_zero (fun h => hz (heq.trans h))
      have hDirr := paired_irreducible_of_row_factor C D T hfactor heq hirr
      obtain ⟨X,hX,hcost⟩ := step (Fin k) L D hDfull hDtwo hDpos hDirr
      have hXlt : Fintype.card ↥Xᶜ < n := by
        rw [Fintype.card_coe,Finset.card_compl,hcard]
        have hpos := Finset.card_pos.mpr hX
        have hle := Finset.card_le_univ X
        rw [hcard] at hle
        omega
      exact pairedCostWitness_of_complement_block D X hcost
        (ih _ hXlt (Fin k) ↥Xᶜ (selectedPairColumns D Xᶜ) rfl)
    · have hbad (i : L) (hi : i ∉ Good) : (selectedPairColumns C {i}).rank ≤ 1 := by
        have hb := Matrix.rank_le_card_width (selectedPairColumns C {i})
        rw [Fintype.card_sum,Fintype.card_coe,Finset.card_singleton] at hb
        have he : (selectedPairColumns C {i}).rank ≠ 2 :=
          fun h => hi (Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩)
        omega
      have hlt : Fintype.card ↥Good < n := by
        rw [Fintype.card_coe,← hcard,← Finset.card_univ]
        exact Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
          ⟨Finset.subset_univ _,hall⟩)
      exact pairedCostWitness_of_delete_rank_bad_pairs C Good hbad
        (ih _ hlt R ↥Good (selectedPairColumns C Good) rfl)

end MatchingRank
