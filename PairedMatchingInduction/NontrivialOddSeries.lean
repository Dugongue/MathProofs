import NonSingletonSeries

/-!
# A nontrivial odd class with exterior rank equality

A singular, no-coloop mixed graph covered by initial marks and constant
leaves has an odd saturated series class of cardinality at least three.
-/ 

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

/-- A mark-or-leaf cover rules out the singleton case of the odd-block
theorem. -/
theorem exists_nontrivial_odd_series_class_of_mark_or_leaf_cover
    (A : Matrix n n F) (hd : ∀ a, A a a = 0) (hs : ∀ a b, A a b = -A b a)
    (E : Finset (n × n))
    (havoid : ∀ a, kernelCoordinate (mixedFractionMatrix A E.toList) a ≠ 0)
    (hsing : (mixedFractionMatrix A E.toList).rank < Fintype.card n)
    (hcover : ∀ a : n, ∃ b : n, a ≠ b ∧
      ((a,b) ∈ E ∨ (b,a) ∈ E ∨ (A a b ≠ 0 ∧ ∀ z : n, z ≠ a → A b z = 0))) :
    ∃ (S : Finset (n × n)) (x : n) (X : Finset n),
      E ⊆ S ∧
      (mixedFractionMatrix A S.toList).rank = (mixedFractionMatrix A E.toList).rank ∧
      (∀ a, kernelCoordinate (mixedFractionMatrix A S.toList) a ≠ 0) ∧
      (∀ a b : n, a ≠ b →
        ((a,b) ∈ S ↔
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) a =
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) b)) ∧
      (∀ a, a ∈ X ↔ Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) a =
        Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) x) ∧
      Odd X.card ∧ 3 ≤ X.card ∧
      ((mixedFractionMatrix A S.toList).submatrix id (Subtype.val : ↥Xᶜ → n)).rank =
        (principal (mixedFractionMatrix A S.toList) Xᶜ).rank := by
  have hprincipal (a : n) :
      ∃ s : Finset n, a ∉ s ∧
        s.card = (mixedFractionMatrix A E.toList).rank ∧
        (principal (mixedFractionMatrix A E.toList) s).det ≠ 0 :=
    exists_avoiding_principal_of_kernelCoordinate_ne_zero (mixedFractionMatrix A E.toList)
      (mixed_fraction_matrix_skew A hs E.toList) a (havoid a)
  obtain ⟨S,x,hsub,hr,hn,hmark,X,hX,hodd,hborder⟩ :=
    exists_odd_complete_series_mark_extension A hd hs E hprincipal hsing
  have hlarge := series_class_card_ge_two_of_mark_or_leaf_cover A hd hs
    E S hsub hn hmark hcover x X hX
  refine ⟨S,x,X,hsub,hr,hn,hmark,hX,hodd,?_,hborder⟩
  obtain ⟨k,hk⟩ := hodd
  omega

end MatchingRank
