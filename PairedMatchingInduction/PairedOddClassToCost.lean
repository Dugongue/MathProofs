import PairedMaskGeometry
import PairedIrreducibleKernel

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {r l : Type} {F : Type*} [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l] [Field F]

/-- Translate a rank-additive corrected odd class back to a nonempty block
of the original pair labels. -/
theorem pairedCostBlockSplit_of_corrected_odd_class
    (A : Matrix r (l ⊕ l) F) (X : Finset (PairVertex r l))
    (C : Matrix r (l ⊕ l) F)
    (hOff : ∀ i j, ¬(i ∈ X ∧ j ∈ X) → pairedConstant C i j = pairedConstant A i j)
    (hpair : ∀ k : l, Sum.inr (Sum.inl k) ∈ X ↔ Sum.inr (Sum.inr k) ∈ X)
    (hodd : Odd X.card) (hsize : 3 ≤ X.card)
    (hirr : ∀ B D : Matrix r (l ⊕ l) F, A = B+D →
      pairedMatchingCount A = B.rank + pairedMatchingCount D → B.rank = 0)
    (hsplit :
      let G := pairedMixedMatrix A
      let Q := mixedCorrectionFraction (pairedConstant A) (pairedConstant C) X (pairEdgeList r l)
      G.rank = Q.rank + (G-Q).rank ∧ (G-Q).rank = X.card - 1) :
    PairedCostBlockSplit r l A := by
  classical
  let D := A - C
  let P := pairedConstant A
  let K := pairedConstant C
  let J := classPairedLabels X
  let R := leftPart X
  let es := pairEdgeList r l
  let eC := es.map (maskInternalMark X)
  let eD := es.map (maskInternalMark Xᶜ)
  let G := pairedMixedMatrix A
  let Q := mixedCorrectionFraction P K X es
  let W := G - Q
  have hsw : G.rank = Q.rank + W.rank ∧ W.rank = X.card - 1 := hsplit
  have hcross (a b : PairVertex r l) (he : (a,b) ∈ es) : a ∈ X ↔ b ∈ X := by
    obtain ⟨k,hk⟩ := (mem_pairEdgeList_iff (a,b)).mp he
    have ha : Sum.inr (Sum.inl k) = a := congrArg Prod.fst hk
    have hb : Sum.inr (Sum.inr k) = b := congrArg Prod.snd hk
    rw [← ha, ← hb]
    exact hpair k
  have hmarkC (p : PairVertex r l × PairVertex r l) (hp : p.1 ≠ p.2) :
      p ∈ eC ↔ ∃ i ∈ Jᶜ, p = pairEdge r i :=
    live_pairMark_mem_mask_iff X hpair p hp
  have hmarkD (p : PairVertex r l × PairVertex r l) (hp : p.1 ≠ p.2) :
      p ∈ eD ↔ ∃ i ∈ J, p = pairEdge r i := by
    have hc (i : l) : Sum.inr (Sum.inl i) ∈ Xᶜ ↔ Sum.inr (Sum.inr i) ∈ Xᶜ := by
      simp [hpair i]
    have hm := live_pairMark_mem_mask_iff Xᶜ hc p hp
    rw [classPairedLabels_compl, compl_compl] at hm
    exact hm
  let L := FractionRing (MvPolynomial (EdgeVariables es) F)
  let u : MvPolynomial (EdgeVariables es) F →+* L := algebraMap _ _
  let ψC := u.comp (rename (edgeVariablesMapEquiv (maskInternalMark X) es)).toRingHom
  let ψD := u.comp (rename (edgeVariablesMapEquiv (maskInternalMark Xᶜ) es)).toRingHom
  have hθC : ψC.comp MvPolynomial.C = u.comp MvPolynomial.C := by
    apply RingHom.ext
    intro x
    change u (rename _ (MvPolynomial.C x)) = u (MvPolynomial.C x)
    rw [rename_C]
  have hθD : ψD.comp MvPolynomial.C = u.comp MvPolynomial.C := by
    apply RingHom.ext
    intro x
    change u (rename _ (MvPolynomial.C x)) = u (MvPolynomial.C x)
    rw [rename_C]
  obtain ⟨hmC,hmD⟩ := mixedCorrectionPolynomial_eq_of_mask P K X es hcross hOff
  have hQ : Q = (mixedEdgeMatrix K eC).map ψC := by
    change (mixedCorrectionPolynomial P K X es).map u = _
    rw [hmC]
    rfl
  have hW : W = (mixedEdgeMatrix (pairedConstant D) eD).map ψD := by
    have hD : pairedConstant D = P-K := (pairedConstant_sub A C).symm
    rw [hD]
    have hmap : (mixedEdgeMatrix P es - mixedCorrectionPolynomial P K X es).map u = W := by
      apply Matrix.ext
      intro i j
      exact map_sub u _ _
    rw [← hmap, hmD]
    rfl
  have hker : kernelRowNondegenerate G (u.comp MvPolynomial.C) :=
    paired_kernelRowNondegenerate_of_irreducible A hirr
  have hzeroC (i : l) (hi : i ∉ Jᶜ) :
      (∀ a : r, C a (Sum.inl i) = 0) ∧ (∀ a : r, C a (Sum.inr i) = 0) := by
    apply paired_constant_columns_zero_off_live_mark_block C Jᶜ eC
      (fun p hp hn => (hmarkC p hn).mp hp) ψC G W _ _ _ i hi
    · rw [← hQ]
      unfold W
      abel
    · rw [← hQ]
      exact hsw.1
    · rw [hθC]
      exact hker
  have hzeroD (i : l) (hi : i ∉ J) :
      (∀ a : r, D a (Sum.inl i) = 0) ∧ (∀ a : r, D a (Sum.inr i) = 0) := by
    apply paired_constant_columns_zero_off_live_mark_block D J eD
      (fun p hp hn => (hmarkD p hn).mp hp) ψD G Q _ _ _ i hi
    · rw [← hW]
      exact (sub_add_cancel G Q).symm
    · rw [← hW,add_comm]
      exact hsw.1
    · rw [hθD]
      exact hker
  have hselD : selectedPairColumns D J = selectedPairColumns A J := by
    apply Matrix.ext
    rintro a (j | j)
    · have hz := (hzeroC j.val (fun hj => (Finset.mem_compl.mp hj) j.property)).1 a
      change A a (Sum.inl j.val) - C a (Sum.inl j.val) = _
      rw [hz,sub_zero]
      rfl
    · have hz := (hzeroC j.val (fun hj => (Finset.mem_compl.mp hj) j.property)).2 a
      change A a (Sum.inr j.val) - C a (Sum.inr j.val) = _
      rw [hz,sub_zero]
      rfl
  have hselC : selectedPairColumns C Jᶜ = selectedPairColumns A Jᶜ := by
    apply Matrix.ext
    rintro a (j | j)
    · exact (sub_eq_zero.mp ((hzeroD j.val (Finset.mem_compl.mp j.property)).1 a)).symm
    · exact (sub_eq_zero.mp ((hzeroD j.val (Finset.mem_compl.mp j.property)).2 a)).symm
  have hCzero (i : l) (hi : i ∉ Jᶜ) (a : r) :
      C a (Sum.inl i) = 0 ∧ C a (Sum.inr i) = 0 := ⟨(hzeroC i hi).1 a,(hzeroC i hi).2 a⟩
  have hDzero (i : l) (hi : i ∉ J) (a : r) :
      D a (Sum.inl i) = 0 ∧ D a (Sum.inr i) = 0 := ⟨(hzeroD i hi).1 a,(hzeroD i hi).2 a⟩
  obtain ⟨hrC,hrD⟩ := mixedCorrectionFraction_rank_masks P K X es hcross hOff
    (pairedConstant_skew A) (pairedConstant_skew C)
  have hpKD : P - K = pairedConstant D := pairedConstant_sub A C
  have hQrank : Q.rank = (pairedMixedMatrix (selectedPairColumns A Jᶜ)).rank := by
    calc
      Q.rank = (mixedFractionMatrix K eC).rank := hrC
      _ = (pairedMixedMatrix (selectedPairColumns C Jᶜ)).rank :=
        paired_rank_eq_selected_of_exact_live_pair_marks C Jᶜ eC hmarkC hCzero
      _ = _ := by rw [hselC]
  have hWrank : W.rank = (pairedMixedMatrix (selectedPairColumns A J)).rank := by
    calc
      W.rank = (mixedFractionMatrix (P-K) eD).rank := hrD
      _ = (pairedMixedMatrix (selectedPairColumns D J)).rank := by
        rw [hpKD]
        exact paired_rank_eq_selected_of_exact_live_pair_marks D J eD hmarkD hDzero
      _ = _ := by rw [hselD]
  have hrows : Function.support (selectedPairColumns A J).row ⊆ R := by
    rw [← hselD,Function.support_subset_iff']
    intro a ha
    have hna : Sum.inl a ∉ X := fun hh => ha ((mem_leftPart X a).mpr hh)
    funext t
    have hv := hOff (Sum.inl a) (Sum.inr (Sum.map Subtype.val Subtype.val t))
      (fun he => hna he.1)
    change A a _ - C a _ = 0
    exact sub_eq_zero.mpr hv.symm
  have hcard := card_of_class_paired X hpair
  change X.card = R.card + 2*J.card at hcard
  have hRodd : Odd R.card := by obtain ⟨k,hk⟩ := hodd; exact ⟨k-J.card,by omega⟩
  apply pairedCostBlockSplit_of_localized_ranks A J R hrows hRodd
  · rw [← hWrank,hsw.2]
    omega
  · rw [← hWrank,hsw.2]
    omega
  · rw [← hWrank,← hQrank,add_comm]
    exact hsw.1

end MatchingRank

