import DiagonalCertificate

/-!
# Paired columns and complementary cuts

The pairs consist of a coordinate basis vector and the corresponding matrix column.
Independent pairs give full column rank in the complementary cut.
-/

open Finset Function Matrix Module

namespace DiagonalRank

variable {F : Type*} [Field F] {N : ℕ}

/-- Restrict the standard paired columns of the matrix [I | A] to a choice of pairs J. -/
def pairedColumns (A : Matrix (Fin N) (Fin N) F) (J : Finset (Fin N)) :
    ({i // i ∈ J} ⊕ {i // i ∈ J}) → (Fin N → F) :=
  Sum.elim (fun i => Pi.single i.val 1) (fun i => A.col i.val)

private theorem coordinate_sum_eval (J : Finset (Fin N)) (a : {i // i ∈ J} → F)
    (i : Fin N) :
    (∑ j : {i // i ∈ J}, a j • Pi.single j.val (1 : F)) i =
      if hi : i ∈ J then a ⟨i, hi⟩ else 0 := by
  classical
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  split
  · rename_i hi
    rw [Finset.sum_eq_single (⟨i, hi⟩ : {x // x ∈ J})]
    · simp
    · intro j _ hj
      have hne : i ≠ j.val := fun h => hj (Subtype.ext h.symm)
      simp [hne]
    · simp
  · rename_i hi
    apply Finset.sum_eq_zero
    intro j _
    have hne : i ≠ j.val := fun h => hi (h.symm ▸ j.property)
    simp [hne]

/-- The pair selection J is independent exactly when the cut from Jᶜ to J has independent
columns. This is the elementary identification behind the matroid matching reduction. -/
theorem paired_columns_independent_iff (A : Matrix (Fin N) (Fin N) F)
    (J : Finset (Fin N)) :
    LinearIndependent F (pairedColumns A J) ↔
      LinearIndependent F (cut A Jᶜ J).col := by
  classical
  constructor
  · intro hl
    rw [Fintype.linearIndependent_iff] at hl ⊢
    intro a ha j
    let x : Fin N → F := ∑ k : {i // i ∈ J}, a k • A.col k.val
    let b : {i // i ∈ J} → F := fun i => -x i.val
    have hzero : (∑ i, (Sum.elim b a i) • pairedColumns A J i) = 0 := by
      rw [Fintype.sum_sum_type]
      funext i
      change (∑ k : {i // i ∈ J}, b k • Pi.single k.val (1 : F)) i + x i = 0
      rw [coordinate_sum_eval]
      by_cases hi : i ∈ J
      · simp [hi, b]
      · have hi' : i ∈ Jᶜ := mem_compl.mpr hi
        have hx : x i = 0 := by
          have h := congrArg (fun f : {i // i ∈ Jᶜ} → F => f ⟨i, hi'⟩) ha
          simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at h
          simpa [x, Matrix.col, cut, Finset.sum_apply] using h
        simp [hi, hx]
    exact hl _ hzero (Sum.inr j)
  · intro hl
    rw [Fintype.linearIndependent_iff] at hl ⊢
    intro a ha
    let x : Fin N → F := ∑ k : {i // i ∈ J}, a (Sum.inr k) • A.col k.val
    have he (i : Fin N) :
        (if hi : i ∈ J then a (Sum.inl ⟨i, hi⟩) else 0) + x i = 0 := by
      have h := congrArg (fun f : Fin N → F => f i) ha
      rw [Fintype.sum_sum_type] at h
      change (∑ k : {i // i ∈ J}, a (Sum.inl k) • Pi.single k.val (1 : F)) i + x i = 0 at h
      rwa [coordinate_sum_eval] at h
    have hright : ∀ j : {i // i ∈ J}, a (Sum.inr j) = 0 := by
      apply hl (a ∘ Sum.inr)
      funext i
      have hi : i.val ∉ J := mem_compl.mp i.property
      have hh := he i.val
      rw [dif_neg hi, zero_add] at hh
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
      simpa [x, Matrix.col, cut, Finset.sum_apply, Function.comp_def] using hh
    intro i
    cases i with
    | inl j =>
      have h := he j.val
      rw [dif_pos j.property] at h
      have hx : x j.val = 0 := by simp [x, hright]
      simpa [hx] using h
    | inr j => exact hright j

/-- A selection of independent pairs gives disjoint-cut rank equal to its cardinality. -/
theorem cut_rank_eq_card_of_independent_pairs (A : Matrix (Fin N) (Fin N) F)
    (J : Finset (Fin N)) (hJ : LinearIndependent F (pairedColumns A J)) :
    (cut A Jᶜ J).rank = J.card := by
  have hl := (paired_columns_independent_iff A J).mp hJ
  have hr := LinearIndependent.rank_matrix (M := (cut A Jᶜ J)ᵀ) hl
  rw [Matrix.rank_transpose] at hr
  simpa only [Fintype.card_coe] using hr

/-- A matching selection and a certificate with no larger cost give the sharp upper bound for a
concrete disjoint cut. Existence of matching-size certificates belongs to the min–max theorem. -/
theorem exists_completion_rank_le_of_matching_certificate
    {K : Type*} [Fintype K] (A : Matrix (Fin N) (Fin N) F) (hN : 0 < N)
    (J : Finset (Fin N)) (hJ : LinearIndependent F (pairedColumns A J))
    (U : Submodule F (Fin N → F)) (p : Fin N → K)
    (hcost : finrank F U + (∑ j, finrank F (quotientBlockSpan A U p j) / 2) ≤ J.card) :
    ∃ d : Fin N → F, (A + Matrix.diagonal d).rank ≤
      min (N-1) (2 * (cut A Jᶜ J).rank) := by
  obtain ⟨d, hd⟩ := exists_completion_rank_le_min_certificate A hN U p
  rw [cut_rank_eq_card_of_independent_pairs A J hJ]
  exact ⟨d, hd.trans (min_le_min le_rfl (Nat.mul_le_mul_left 2 hcost))⟩

/-- The precise existence input to the diagonal-rank proof. The bound on certificate cost
follows informally from the Geelen–Iwata form of the Lovász linear matroid matching theorem. -/
def HasMatchingCertificate (A : Matrix (Fin N) (Fin N) F) : Prop :=
  ∃ (J : Finset (Fin N)) (m : ℕ) (U : Submodule F (Fin N → F)) (p : Fin N → Fin m),
    LinearIndependent F (pairedColumns A J) ∧
      finrank F U + (∑ j, finrank F (quotientBlockSpan A U p j) / 2) ≤ J.card

/-- A matching certificate suffices for the sharpened balanced-cut conclusion. -/
theorem exists_balanced_cut_of_matching_certificate (n k : ℕ)
    (A : Matrix (Fin (2*n)) (Fin (2*n)) F)
    (h : ∀ d : Fin (2*n) → F, 2*n-k ≤ (A + Matrix.diagonal d).rank)
    (hcert : HasMatchingCertificate A) :
    ∃ S : Finset (Fin (2*n)), S.card = n ∧ n-k/2 ≤ (cut A S Sᶜ).rank := by
  obtain ⟨J, m, U, p, hJ, hcost⟩ := hcert
  have hdisj : Disjoint Jᶜ J :=
    Finset.disjoint_left.mpr fun _ hi hj => (mem_compl.mp hi) hj
  exact exists_balanced_cut_of_certificate n k A h Jᶜ J hdisj U p
    (by rwa [cut_rank_eq_card_of_independent_pairs A J hJ])

end DiagonalRank
