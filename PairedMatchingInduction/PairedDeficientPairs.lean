import PairedIrreducibility

/-!
# Excluding rank-deficient pairs

Every pair in an independent family has rank two. Restricting to the set
of pairs of rank two therefore preserves the maximum matching count.
-/

open Finset Matrix

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [DecidableEq r]
  [Fintype l] [DecidableEq l]

omit [DecidableEq r] [Fintype l] [DecidableEq l] in
/-- An independent paired family has full rank on each singleton pair
contained in the family. -/
theorem rank_singleton_pair_eq_two_of_mem_independent
    (A : Matrix r (l ⊕ l) F) (J : Finset l)
    (hJ : LinearIndependent F (selectedPairColumns A J).col)
    (i : l) (hi : i ∈ J) : (selectedPairColumns A {i}).rank = 2 := by
  let e₀ : ↥({i} : Finset l) ↪ ↥J :=
    ⟨fun a => ⟨a.val,by simpa only [Finset.mem_singleton.mp a.property] using hi⟩,
      fun a b h => Subtype.ext (congrArg (fun x : ↥J => x.val) h)⟩
  let e := e₀.sumMap e₀
  have h : LinearIndependent F (selectedPairColumns A {i}).col := by
    convert hJ.comp e e.injective using 1
    funext j a
    cases j <;> rfl
  have hr := (full_column_rank_iff_independent _).mpr h
  rwa [Fintype.card_sum,Fintype.card_coe,Finset.card_singleton] at hr

/-- There are no independent pairs exactly when each individual pair
has rank at most one. -/
theorem pairedMatchingCount_eq_zero_iff_singleton_rank_le_one
    (A : Matrix r (l ⊕ l) F) :
    pairedMatchingCount A = 0 ↔ ∀ i : l, (selectedPairColumns A {i}).rank ≤ 1 := by
  constructor
  · intro h i
    have hle := Matrix.rank_le_card_width (selectedPairColumns A {i})
    rw [Fintype.card_sum,Fintype.card_coe,Finset.card_singleton] at hle
    by_contra! hgt
    have he : (selectedPairColumns A {i}).rank = 2*({i} : Finset l).card := by
      rw [Finset.card_singleton]
      omega
    have hh := paired_mixed_rank_ge_of_full_pair_columns A {i} he
    rw [paired_mixed_rank_eq_matchingCount A,h,Finset.card_singleton] at hh
    omega
  · intro h
    obtain ⟨J,hJ,hr,_⟩ := paired_mixed_rank_of_maximum_independent_pairs A
    have hc : J.card = pairedMatchingCount A := by
      rw [paired_mixed_rank_eq_matchingCount A] at hr
      omega
    apply Nat.eq_zero_of_not_pos
    intro hp
    obtain ⟨i,hi⟩ := Finset.card_pos.mp (hc.symm ▸ hp)
    have hrk := rank_singleton_pair_eq_two_of_mem_independent A J hJ i hi
    have hle := h i
    omega

/-- Removing pairs of rank at most one preserves the exact maximum
independent matching count. -/
theorem pairedMatchingCount_selectedPairColumns_eq_of_rank_bad_outside
    (A : Matrix r (l ⊕ l) F) (S : Finset l)
    (hbad : ∀ i : l, i ∉ S → (selectedPairColumns A {i}).rank ≤ 1) :
    pairedMatchingCount (selectedPairColumns A S) = pairedMatchingCount A := by
  classical
  let B := selectedPairColumns A S
  obtain ⟨J,hJ,hAmax,hAle⟩ := paired_mixed_rank_of_maximum_independent_pairs A
  obtain ⟨T,hT,hBmax,hBle⟩ := paired_mixed_rank_of_maximum_independent_pairs B
  have hJA : J.card = pairedMatchingCount A := by
    rw [paired_mixed_rank_eq_matchingCount A] at hAmax
    omega
  have hTB : T.card = pairedMatchingCount B := by
    rw [paired_mixed_rank_eq_matchingCount B] at hBmax
    omega
  have hJS : J ⊆ S := by
    intro i hi
    by_contra hx
    have h₂ := rank_singleton_pair_eq_two_of_mem_independent A J hJ i hi
    have h₁ := hbad i hx
    omega
  let J' : Finset ↥S := Finset.univ.filter (fun i : ↥S => i.val ∈ J)
  let ej : ↥J ≃ ↥J' :=
    { toFun := fun i => ⟨⟨i.val,hJS i.property⟩,
        Finset.mem_filter.mpr ⟨Finset.mem_univ _,i.property⟩⟩
      invFun := fun i => ⟨i.val.val,(Finset.mem_filter.mp i.property).2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have hJ' : LinearIndependent F (selectedPairColumns B J').col := by
    let e := Equiv.sumCongr ej.symm ej.symm
    convert hJ.comp e e.injective using 1
    funext j a
    cases j <;> rfl
  have hjc := Fintype.card_congr ej
  rw [Fintype.card_coe,Fintype.card_coe] at hjc
  let f : ↥S ↪ l := ⟨Subtype.val,Subtype.val_injective⟩
  let T' := T.map f
  let et : ↥T ≃ ↥T' := Finset.equivMap f T
  have hT' : LinearIndependent F (selectedPairColumns A T').col := by
    let e := Equiv.sumCongr et.symm et.symm
    convert hT.comp e e.injective using 1
    funext x a
    rcases x with (x | x)
    · have hx : (et.symm x).val.val = x.val :=
        congrArg Subtype.val (et.apply_symm_apply x)
      change A a (Sum.inl x.val) = A a (Sum.inl (et.symm x).val.val)
      rw [hx]
    · have hx : (et.symm x).val.val = x.val :=
        congrArg Subtype.val (et.apply_symm_apply x)
      change A a (Sum.inr x.val) = A a (Sum.inr (et.symm x).val.val)
      rw [hx]
  have hJ'le := hBle J' hJ'
  have hT'le := hAle T' hT'
  have ht'c : T'.card = T.card := Finset.card_map f
  change pairedMatchingCount B = pairedMatchingCount A
  omega

end MatchingRank
