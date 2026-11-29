import BipartiteCorrection

/-!
# Bipartite rank split of a singular mixed graph

The odd series block of a rank-preserving saturation admits a correction
that keeps the original constant bipartition. No original or added mark
crosses between the class and its exterior.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

omit [Fintype n] in
/-- Change exactly the entries on a chosen principal block. -/
def replacePrincipalBlock (A : Matrix n n F) (X : Finset n) (D : Matrix ↥X ↥X F) :
    Matrix n n F :=
  Matrix.of fun i j => if hi : i ∈ X then if hj : j ∈ X
    then D ⟨i,hi⟩ ⟨j,hj⟩ else A i j else A i j

/-- An arbitrary-field bipartite alternating constant matrix in a singular,
no-coloop mixed graph has a rank-additive odd-block split preserving the
bipartition. Every edge of the saturated marking is confined to one side of
the split. -/
theorem exists_bipartite_split_of_singular_mixed_graph
    (A : Matrix n n F) (hd : ∀ a, A a a = 0) (hs : ∀ a b, A a b = -A b a)
    (E : Finset (n × n))
    (havoid : ∀ a, kernelCoordinate (mixedFractionMatrix A E.toList) a ≠ 0)
    (hsing : (mixedFractionMatrix A E.toList).rank < Fintype.card n)
    (c : n → Bool) (hc : ∀ a b, c a = c b → A a b = 0) :
    ∃ (S : Finset (n × n)) (X : Finset n) (K : Matrix n n F),
      E ⊆ S ∧ Odd X.card ∧
      (∀ a b : n, (a,b) ∈ S → (a ∈ X ↔ b ∈ X)) ∧
      (∀ i j, ¬(i ∈ X ∧ j ∈ X) → K i j = A i j) ∧
      (∀ i, K i i = 0) ∧ (∀ i j, K i j = -K j i) ∧
      (∀ a b, c a = c b → K a b = 0) ∧
      let G := mixedFractionMatrix A S.toList
      let θ : F →+* FractionRing (MvPolynomial (EdgeVariables S.toList) F) :=
        (algebraMap (MvPolynomial (EdgeVariables S.toList) F)
          (FractionRing (MvPolynomial (EdgeVariables S.toList) F))).comp C
      G.rank = (mixedFractionMatrix A E.toList).rank ∧
      G.rank = (principal G Xᶜ).rank + (X.card - 1) ∧
      (Matrix.fromBlocks ((principal K X).map θ)
        (G.submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n))
        (G.submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n))
        (principal G Xᶜ)).rank = (principal G Xᶜ).rank ∧
      (principal G X - (principal K X).map θ).rank = X.card - 1 := by
  classical
  have hprincipal (a : n) :
      ∃ s : Finset n, a ∉ s ∧
        s.card = (mixedFractionMatrix A E.toList).rank ∧
        (principal (mixedFractionMatrix A E.toList) s).det ≠ 0 :=
    exists_avoiding_principal_of_kernelCoordinate_ne_zero (mixedFractionMatrix A E.toList)
      (mixed_fraction_matrix_skew A hs E.toList) a (havoid a)
  obtain ⟨S,x,hsub,hr,hn,hmark,X,hX,hodd,hborder⟩ :=
    exists_odd_complete_series_mark_extension A hd hs E hprincipal hsing
  obtain ⟨D,hD0,hDs,hDr,hDsub⟩ :=
    exists_base_field_correction_of_odd_series_class A hd hs S.toList x X hn hX hodd hborder
  let K := replacePrincipalBlock A X D
  have hK0 (i : n) : K i i = 0 := by
    by_cases hi : i ∈ X
    · simp [K,replacePrincipalBlock,hi,hD0]
    · simp [K,replacePrincipalBlock,hi,hd]
  have hKs (i j : n) : K i j = -K j i := by
    by_cases hi : i ∈ X <;> by_cases hj : j ∈ X
    · simpa [K,replacePrincipalBlock,hi,hj] using hDs ⟨i,hi⟩ ⟨j,hj⟩
    all_goals simp [K,replacePrincipalBlock,hi,hj,hs i j]
  have hOff (i j : n) (h : ¬(i ∈ X ∧ j ∈ X)) : K i j = A i j := by
    by_cases hi : i ∈ X
    · have hj : j ∉ X := fun hj => h ⟨hi,hj⟩
      simp [K,replacePrincipalBlock,hi,hj]
    · simp [K,replacePrincipalBlock,hi]
  have hQ : principal K X = D := by
    apply Matrix.ext
    intro i j
    change K i.val j.val = D i j
    simp [K,replacePrincipalBlock,i.property,j.property]
  have hsplit (a b : n) (hab : (a,b) ∈ S) : a ∈ X ↔ b ∈ X := by
    by_cases he : a = b
    · subst b
      rfl
    · rw [hX a,hX b,(hmark a b he).mp hab]
  refine ⟨S,X,K,hsub,hodd,hsplit,hOff,hK0,hKs,?_,hr,?_,?_,?_⟩
  · exact corrected_rank_preserves_bipartition A K hd hs hK0 hKs S.toList X hOff
      (by rw [hQ]; exact hDr) c hc
  · exact rank_eq_exterior_add_series_card_sub_one (mixedFractionMatrix A S.toList) x
      (hn x) X hX hborder
  · rwa [hQ]
  · rwa [hQ]

end MatchingRank
