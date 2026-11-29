import PairedCostWitness

/-!
# Lifting a cost witness across deleted rank-deficient pairs

A zero extension lifts the first summand, and each omitted rank-at-most-one
pair is restored as its own zero-cost block.
-/

open Finset Matrix

namespace MatchingRank

variable {F r l : Type*} [Field F] [Fintype r] [DecidableEq r]
  [Fintype l] [DecidableEq l]

def zeroExtensionMatrix {u v : Type*} [DecidableEq v] (f : u ↪ v) :
    Matrix u v F :=
  Matrix.of fun i j => if f i = j then 1 else 0

omit [Fintype r] [DecidableEq r] in
theorem mul_zeroExtensionMatrix_apply_image {u v : Type*} [Fintype u] [DecidableEq v]
    (B : Matrix r u F) (f : u ↪ v) (i : r) (j : u) :
    (B * zeroExtensionMatrix (F := F) f) i (f j) = B i j := by
  classical
  rw [Matrix.mul_apply,Finset.sum_eq_single j]
  · simp [zeroExtensionMatrix]
  · intro k _ hk
    have he : f k ≠ f j := fun h => hk (f.injective h)
    simp [zeroExtensionMatrix,he]
  · simp

omit [Fintype r] [DecidableEq r] in
theorem mul_zeroExtensionMatrix_apply_off_image {u v : Type*} [Fintype u] [DecidableEq v]
    (B : Matrix r u F) (f : u ↪ v) (i : r) (j : v) (h : ∀ k, f k ≠ j) :
    (B * zeroExtensionMatrix (F := F) f) i j = 0 := by
  rw [Matrix.mul_apply]
  apply Finset.sum_eq_zero
  intro k _
  simp [zeroExtensionMatrix,h k]

/-- A cost witness on the retained pairs lifts when all omitted pairs
have singleton rank at most one. -/
theorem pairedCostWitness_of_delete_rank_bad_pairs
    (A : Matrix r (l ⊕ l) F) (S : Finset l)
    (hbad : ∀ j : l, j ∉ S → (selectedPairColumns A {j}).rank ≤ 1)
    (h : PairedCostWitness (selectedPairColumns A S)) : PairedCostWitness A := by
  classical
  obtain ⟨B,C,m,p,hBC,hbudget⟩ := h
  let f₀ : ↥S ↪ l := ⟨Subtype.val,Subtype.val_injective⟩
  let f := f₀.sumMap f₀
  let P := B * zeroExtensionMatrix f
  let D := A - P
  let q (j : l) : Fin m ⊕ l :=
    if hj : j ∈ S then Sum.inl (p ⟨j,hj⟩) else Sum.inr j
  have hcount := pairedMatchingCount_selectedPairColumns_eq_of_rank_bad_outside A S hbad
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
  have hinr (j : l) :
      (selectedPairColumns D (Finset.univ.filter fun i : l => q i = Sum.inr j)).rank / 2 = 0 := by
    let R := (Finset.univ : Finset l).filter fun i => q i = Sum.inr j
    have hR (i : l) : i ∈ R ↔ i = j ∧ i ∉ S := by
      by_cases hi : i ∈ S <;> simp [R,q,hi]
    change (selectedPairColumns D R).rank / 2 = 0
    by_cases hj : j ∈ S
    · have hempty : R = ∅ := by
        apply Finset.eq_empty_iff_forall_notMem.mpr
        intro i hi
        obtain ⟨he,hn⟩ := (hR i).mp hi
        exact hn (he.symm ▸ hj)
      rw [hempty]
      have hle := Matrix.rank_le_card_width (selectedPairColumns D (∅ : Finset l))
      rw [Fintype.card_sum,Fintype.card_coe,Finset.card_empty] at hle
      omega
    · have hsingle : R = {j} := by
        ext i
        rw [hR,Finset.mem_singleton]
        exact ⟨And.left,fun hi => ⟨hi,hi.symm ▸ hj⟩⟩
      rw [hsingle]
      have hpadL (u : ↥S ⊕ ↥S) : f u ≠ Sum.inl j := by
        rcases u with (u | u)
        · intro he
          have hu : u.val = j := Sum.inl.inj he
          exact hj (hu ▸ u.property)
        · exact Sum.inr_ne_inl
      have hpadR (u : ↥S ⊕ ↥S) : f u ≠ Sum.inr j := by
        rcases u with (u | u)
        · exact Sum.inl_ne_inr
        · intro he
          have hu : u.val = j := Sum.inr.inj he
          exact hj (hu ▸ u.property)
      have hm : selectedPairColumns D {j} = selectedPairColumns A {j} := by
        apply Matrix.ext
        rintro i (a | a)
        · have ha : a.val = j := Finset.mem_singleton.mp a.property
          change A i (Sum.inl a.val) - P i (Sum.inl a.val) = A i (Sum.inl a.val)
          have hz : P i (Sum.inl j) = 0 := mul_zeroExtensionMatrix_apply_off_image B f i _ hpadL
          rw [ha,hz,sub_zero]
        · have ha : a.val = j := Finset.mem_singleton.mp a.property
          change A i (Sum.inr a.val) - P i (Sum.inr a.val) = A i (Sum.inr a.val)
          have hz : P i (Sum.inr j) = 0 := mul_zeroExtensionMatrix_apply_off_image B f i _ hpadR
          rw [ha,hz,sub_zero]
      rw [hm]
      have hb := hbad j hj
      omega
  have hc : pairedPartitionCost D q = pairedPartitionCost C p := by
    unfold pairedPartitionCost
    rw [Fintype.sum_sum_type]
    simp only [hinl,hinr,Finset.sum_const_zero,add_zero]
  refine pairedCostWitness_of_partition A P D q ?_ ?_
  · change A = P + (A-P)
    rw [add_sub_cancel]
  · rw [hc,← hcount]
    exact (Nat.add_le_add_right hP _).trans hbudget

end MatchingRank
