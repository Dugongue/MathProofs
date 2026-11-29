import PairedDeficientCostLift

/-!
# Adding a single block to a certificate on the complementary pairs

A recursive certificate can be extended by taking the next pair block as
one additional partition class, at the charge of its half-rank.
-/

open Finset Matrix

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [DecidableEq r]
  [Fintype l] [DecidableEq l]

/-- If one block's half-rank plus the complementary matching count fits
the original count, a cost certificate on the complementary block lifts. -/
theorem pairedCostWitness_of_complement_block
    (A : Matrix r (l ⊕ l) F) (X : Finset l)
    (hcost : pairedMatchingCount (selectedPairColumns A Xᶜ) +
      (selectedPairColumns A X).rank / 2 ≤ pairedMatchingCount A)
    (h : PairedCostWitness (selectedPairColumns A Xᶜ)) :
    PairedCostWitness A := by
  classical
  obtain ⟨B,C,m,p,hBC,hbudget⟩ := h
  let S := Xᶜ
  let f₀ : ↥S ↪ l := ⟨Subtype.val,Subtype.val_injective⟩
  let f := f₀.sumMap f₀
  let P := B * zeroExtensionMatrix f
  let D := A - P
  let q (j : l) : Fin m ⊕ Unit :=
    if hj : j ∈ S then Sum.inl (p ⟨j,hj⟩) else Sum.inr ()
  have hP : P.rank ≤ B.rank := Matrix.rank_mul_le_left _ _
  have hD : selectedPairColumns D S = C := by
    apply Matrix.ext
    intro i j
    change A i (f j) - P i (f j) = C i j
    rw [show P i (f j) = B i j from mul_zeroExtensionMatrix_apply_image B f i j]
    have he := congrFun (congrFun hBC i) j
    change A i (f j) = B i j + C i j at he
    rw [he,add_sub_cancel_left]
  have hinl (k : Fin m) :
      (selectedPairColumns D (Finset.univ.filter fun j : l => q j = Sum.inl k)).rank =
      (selectedPairColumns C (Finset.univ.filter fun j : ↥S => p j = k)).rank := by
    let L := (Finset.univ : Finset l).filter fun j => q j = Sum.inl k
    let V := (Finset.univ : Finset ↥S).filter fun j => p j = k
    have hL (j : l) : j ∈ L ↔ ∃ hj : j ∈ S, p ⟨j,hj⟩ = k := by
      by_cases hj : j ∈ S <;> simp [L,q,hj]
    let e₀ : ↥V ≃ ↥L :=
      { toFun := fun j => ⟨j.val.val,(hL _).mpr ⟨j.val.property,
          (Finset.mem_filter.mp j.property).2⟩⟩
        invFun := fun j =>
          ⟨⟨j.val,((hL _).mp j.property).choose⟩,Finset.mem_filter.mpr
            ⟨Finset.mem_univ _,((hL _).mp j.property).choose_spec⟩⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    let e := Equiv.sumCongr e₀ e₀
    have hmat : (selectedPairColumns D L).submatrix id e = selectedPairColumns C V := by
      apply Matrix.ext
      rintro i (j | j)
      · exact congrFun (congrFun hD i) (Sum.inl j.val)
      · exact congrFun (congrFun hD i) (Sum.inr j.val)
    have hr := Matrix.rank_submatrix (selectedPairColumns D L) (Equiv.refl r) e
    change ((selectedPairColumns D L).submatrix id e).rank =
      (selectedPairColumns D L).rank at hr
    rw [hmat] at hr
    exact hr.symm
  have hout : selectedPairColumns D X = selectedPairColumns A X := by
    apply Matrix.ext
    rintro i (a | a)
    · change A i (Sum.inl a.val) - P i (Sum.inl a.val) = A i (Sum.inl a.val)
      have ho (u : ↥S ⊕ ↥S) : f u ≠ Sum.inl a.val := by
        rcases u with (u | u)
        · intro he
          have hu : u.val = a.val := Sum.inl.inj he
          exact (Finset.mem_compl.mp u.property) (hu.symm ▸ a.property)
        · exact Sum.inr_ne_inl
      have hz : P i (Sum.inl a.val) = 0 := mul_zeroExtensionMatrix_apply_off_image B f i _ ho
      rw [hz,sub_zero]
    · change A i (Sum.inr a.val) - P i (Sum.inr a.val) = A i (Sum.inr a.val)
      have ho (u : ↥S ⊕ ↥S) : f u ≠ Sum.inr a.val := by
        rcases u with (u | u)
        · exact Sum.inl_ne_inr
        · intro he
          have hu : u.val = a.val := Sum.inr.inj he
          exact (Finset.mem_compl.mp u.property) (hu.symm ▸ a.property)
      have hz : P i (Sum.inr a.val) = 0 := mul_zeroExtensionMatrix_apply_off_image B f i _ ho
      rw [hz,sub_zero]
  have hfilter : (Finset.univ.filter fun i : l => q i = Sum.inr ()) = X := by
    ext i
    by_cases hi : i ∈ X <;> simp [q,S,hi]
  have hsum : pairedPartitionCost D q =
      pairedPartitionCost C p + (selectedPairColumns A X).rank / 2 := by
    unfold pairedPartitionCost
    rw [Fintype.sum_sum_type]
    have hright : (∑ j : Unit,
        (selectedPairColumns D (Finset.univ.filter fun i : l => q i = Sum.inr j)).rank / 2) =
        (selectedPairColumns D (Finset.univ.filter fun i : l => q i = Sum.inr ())).rank / 2 := by
      rw [Finset.sum_eq_single ()]
      · intro j _ hj
        exact (hj (Subsingleton.elim _ _)).elim
      · simp
    rw [hright,hfilter,hout]
    apply congrArg (fun t : ℕ => t + (selectedPairColumns A X).rank / 2)
    apply Finset.sum_congr rfl
    intro j _
    exact congrArg (fun t : ℕ => t / 2) (hinl j)
  refine pairedCostWitness_of_partition A P D q ?_ ?_
  · change A = P + (A-P)
    rw [add_sub_cancel]
  · rw [hsum]
    omega

end MatchingRank
