import ConstantOddBlockSplit

/-!
# Base-field split of a singular no-coloop mixed graph

Rank-preserving saturation gives an odd series block. Its correction is
constant, and the residual top and exterior ranks add to the input rank.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

/-- A singular mixed alternating graph without coordinate coloops admits
a rank-preserving marked extension and a base-field correction on an odd
series class. The corrected and residual rank values add to the input rank. -/
theorem exists_base_field_split_of_singular_mixed_graph
    (A : Matrix n n F) (hd : ∀ a, A a a = 0) (hs : ∀ a b, A a b = -A b a)
    (E : Finset (n × n))
    (havoid : ∀ a, kernelCoordinate (mixedFractionMatrix A E.toList) a ≠ 0)
    (hsing : (mixedFractionMatrix A E.toList).rank < Fintype.card n) :
    ∃ (S : Finset (n × n)) (X : Finset n) (D : Matrix ↥X ↥X F),
      E ⊆ S ∧ Odd X.card ∧
      let G := mixedFractionMatrix A S.toList
      let θ : F →+* FractionRing (MvPolynomial (EdgeVariables S.toList) F) :=
        (algebraMap (MvPolynomial (EdgeVariables S.toList) F)
          (FractionRing (MvPolynomial (EdgeVariables S.toList) F))).comp MvPolynomial.C
      G.rank = (mixedFractionMatrix A E.toList).rank ∧
      G.rank = (principal G Xᶜ).rank + (X.card - 1) ∧
      (∀ i, D i i = 0) ∧ (∀ i j, D i j = -D j i) ∧
      (Matrix.fromBlocks (D.map θ)
        (G.submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n))
        (G.submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n))
        (principal G Xᶜ)).rank = (principal G Xᶜ).rank ∧
      (principal G X - D.map θ).rank = X.card - 1 := by
  have hprincipal (a : n) :
      ∃ s : Finset n, a ∉ s ∧
        s.card = (mixedFractionMatrix A E.toList).rank ∧
        (principal (mixedFractionMatrix A E.toList) s).det ≠ 0 :=
    exists_avoiding_principal_of_kernelCoordinate_ne_zero (mixedFractionMatrix A E.toList)
      (mixed_fraction_matrix_skew A hs E.toList) a (havoid a)
  obtain ⟨S,x,hsub,hr,hn,_,X,hX,hodd,hborder⟩ :=
    exists_odd_complete_series_mark_extension A hd hs E hprincipal hsing
  obtain ⟨D,hd0,hds,hrD,hrsub⟩ :=
    exists_base_field_correction_of_odd_series_class A hd hs S.toList x X hn hX hodd hborder
  exact ⟨S,X,D,hsub,hodd,hr,
    rank_eq_exterior_add_series_card_sub_one (mixedFractionMatrix A S.toList) x
      (hn x) X hX hborder,hd0,hds,hrD,hrsub⟩

end MatchingRank
