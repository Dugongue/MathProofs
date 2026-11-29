import PairedIdentityColumns

/-!
# Paired kernel equations over the base field

A vanished mate coordinate in a generic kernel vector leaves only the
constant column functional in the opposite column-vertex equation.
-/ 

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

/-- A mixed entry equals its base coefficient if no nonloop mark joins
its two indices. -/
theorem mixedEdgeMatrix_entry_eq_C_of_no_live_mark
    (A : Matrix n n F) (es : List (n × n)) (i j : n)
    (h : ∀ p ∈ es, p.1 ≠ p.2 → (i,j) ≠ p ∧ (j,i) ≠ p) :
    mixedEdgeMatrix A es i j = C (A i j) := by
  induction es with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    let R := MvPolynomial (Option (EdgeVariables ps)) F
    have he : markedEdge R a b i j = 0 := by
      by_cases hab : a = b
      · subst b
        simp [markedEdge]
      · have hp := h (a,b) List.mem_cons_self hab
        have h₁ : ¬(i = a ∧ j = b) := fun q => hp.1 (Prod.ext q.1 q.2)
        have h₂ : ¬(i = b ∧ j = a) := fun q => hp.2 (Prod.ext q.2 q.1)
        simp [markedEdge,h₁,h₂]
    change MvPolynomial.rename (Option.some : EdgeVariables ps → Option (EdgeVariables ps))
      (mixedEdgeMatrix A ps i j) + MvPolynomial.X none * markedEdge R a b i j = _
    rw [ih (fun p hp => h p (List.mem_cons_of_mem _ hp)),MvPolynomial.rename_C,he,mul_zero,add_zero]

variable {r l : Type*} [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l]

/-- The other occurrence of a pair label. -/
def pairMate : l ⊕ l → l ⊕ l
  | Sum.inl i => Sum.inr i
  | Sum.inr i => Sum.inl i

omit [Fintype l] [DecidableEq l] in
@[simp] theorem pairMate_pairMate (i : l ⊕ l) : pairMate (pairMate i) = i := by
  cases i <;> rfl

omit [Fintype r] [DecidableEq r] [Fintype l] [DecidableEq l] in
private theorem pair_mates_of_incidence (i j : l ⊕ l) (a : l)
    (h : (Sum.inr i,Sum.inr j) = pairEdge r a ∨
      (Sum.inr j,Sum.inr i) = pairEdge r a) :
    j = pairMate i := by
  rcases i with i | i <;> rcases j with j | j
  all_goals simp [pairEdge,pairMate] at h ⊢
  · exact h.2.trans h.1.symm
  · exact h.1.trans h.2.symm

/-- A vanishing mate term reduces the generic column-vertex
equation to the ground-field column functional on row coordinates. -/
theorem paired_column_functional_eq_zero_of_mate_term_zero
    (A : Matrix r (l ⊕ l) F) (es : List (PairVertex r l × PairVertex r l))
    (hmarks : ∀ p ∈ es, p.1 ≠ p.2 → ∃ a : l, p = pairEdge r a)
    (i : l ⊕ l)
    (v : LinearMap.ker (mixedFractionMatrix (pairedConstant A) es).mulVecLin)
    (hv : mixedFractionMatrix (pairedConstant A) es (Sum.inr i) (Sum.inr (pairMate i)) *
      v.val (Sum.inr (pairMate i)) = 0) :
    (∑ a : r, algebraMap (MvPolynomial (EdgeVariables es) F)
        (FractionRing (MvPolynomial (EdgeVariables es) F)) (C (A a i)) *
        v.val (Sum.inl a)) = 0 := by
  let G := mixedFractionMatrix (pairedConstant A) es
  let θ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
    (algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
  have hrow (a : r) : G (Sum.inr i) (Sum.inl a) = -θ (A a i) := by
    change algebraMap _ _ (mixedEdgeMatrix (pairedConstant A) es
      (Sum.inr i) (Sum.inl a)) = _
    rw [mixedEdgeMatrix_entry_eq_C_of_no_live_mark]
    · change θ (-A a i) = -θ (A a i)
      rw [map_neg]
    · intro p hp hne
      obtain ⟨b,rfl⟩ := hmarks p hp hne
      constructor
      · exact fun he => Sum.inl_ne_inr (congrArg Prod.snd he)
      · exact fun he => Sum.inl_ne_inr (congrArg Prod.fst he)
  have hcol (j : l ⊕ l) (hj : j ≠ pairMate i) :
      G (Sum.inr i) (Sum.inr j) = 0 := by
    change algebraMap _ _ (mixedEdgeMatrix (pairedConstant A) es
      (Sum.inr i) (Sum.inr j)) = _
    rw [mixedEdgeMatrix_entry_eq_C_of_no_live_mark]
    · change θ 0 = 0
      exact map_zero θ
    · intro p hp hne
      obtain ⟨b,rfl⟩ := hmarks p hp hne
      exact ⟨fun he => hj (pair_mates_of_incidence i j b (Or.inl he)),
        fun he => hj (pair_mates_of_incidence i j b (Or.inr he))⟩
  have hright : (∑ j : l ⊕ l, G (Sum.inr i) (Sum.inr j) * v.val (Sum.inr j)) = 0 := by
    apply Finset.sum_eq_zero
    intro j _
    by_cases hj : j = pairMate i
    · subst j
      exact hv
    · rw [hcol j hj,zero_mul]
  have h := congrFun (LinearMap.mem_ker.mp v.property) (Sum.inr i)
  change (∑ a : PairVertex r l, G (Sum.inr i) a * v.val a) = 0 at h
  rw [Fintype.sum_sum_type,hright,add_zero] at h
  simp_rw [hrow,neg_mul,Finset.sum_neg_distrib,neg_eq_zero] at h
  exact h

/-- Zero at the mate coordinate makes the column-vertex equation
equal to the original column functional on row coordinates. -/
theorem paired_column_functional_eq_zero_of_mate_coordinate_zero
    (A : Matrix r (l ⊕ l) F) (es : List (PairVertex r l × PairVertex r l))
    (hmarks : ∀ p ∈ es, p.1 ≠ p.2 → ∃ a : l, p = pairEdge r a)
    (i : l ⊕ l)
    (v : LinearMap.ker (mixedFractionMatrix (pairedConstant A) es).mulVecLin)
    (hv : v.val (Sum.inr (pairMate i)) = 0) :
    (∑ a : r, algebraMap (MvPolynomial (EdgeVariables es) F)
        (FractionRing (MvPolynomial (EdgeVariables es) F)) (C (A a i)) *
        v.val (Sum.inl a)) = 0 := by
  apply paired_column_functional_eq_zero_of_mate_term_zero A es hmarks i v
  rw [hv,mul_zero]

end MatchingRank
