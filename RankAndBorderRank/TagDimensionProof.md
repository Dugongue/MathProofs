# Dimension of a tag algebra

Lean proves the dimension bound from diagonal pairings, including the specialization to complementary subsets.

~~~lean
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

namespace PermanentParity

theorem dimension_of_tag_pairing {K A ι : Type*} [Field K] [CommRing A]
    [Algebra K A] [Module.Finite K A] [Fintype ι]
    (evaluate : A →ₗ[K] K) (left right : ι → A)
    (diagonal : ∀ i, evaluate (left i * right i) = 1)
    (offDiagonal : ∀ ⦃i j⦄, i ≠ j → evaluate (left i * right j) = 0) :
    Fintype.card ι ≤ Module.finrank K A := by
  let readout (i : ι) : A →ₗ[K] K := evaluate.comp (LinearMap.mulLeft K (left i))
  have independent : LinearIndependent K right :=
    LinearIndependent.of_pairwise_dual_eq_zero_one right readout
      (fun _ _ h ↦ offDiagonal h) diagonal
  exact independent.fintype_card_le_finrank

theorem choose_le_dimension_of_tag_pairing {K A : Type*} [Field K] [CommRing A]
    [Algebra K A] [Module.Finite K A] (labels take : ℕ)
    (evaluate : A →ₗ[K] K)
    (left right : (Finset.univ : Finset (Fin labels)).powersetCard take → A)
    (diagonal : ∀ i, evaluate (left i * right i) = 1)
    (offDiagonal : ∀ ⦃i j⦄, i ≠ j → evaluate (left i * right j) = 0) :
    labels.choose take ≤ Module.finrank K A := by
  simpa using dimension_of_tag_pairing evaluate left right diagonal offDiagonal

end PermanentParity
~~~
