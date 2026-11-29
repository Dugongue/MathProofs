import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Finset.Powerset

open scoped BigOperators

namespace BooleanWitnessLayer

variable {E R : Type*} [DecidableEq E] [CommRing R]

/-- The coefficient of a squarefree monomial in the Boolean interpolation polynomial. -/
def coefficient (f : Finset E → R) (S : Finset E) : R :=
  ∑ T ∈ S.powerset, (-1 : R) ^ (S.card - T.card) * f T

/-- Through the first possible acceptance layer, coefficients agree with Boolean values. -/
theorem coefficient_eq_at_first_layer (f : Finset E → R) (k : ℕ)
    (vanish : ∀ T, T.card < k → f T = 0) (S : Finset E) (hS : S.card ≤ k) :
    coefficient f S = f S := by
  unfold coefficient
  rw [Finset.sum_eq_single S]
  · simp
  · intro T hT hne
    have hsub : T ⊆ S := Finset.mem_powerset.mp hT
    have hstrict : T.card < S.card :=
      Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hne⟩)
    rw [vanish T (lt_of_lt_of_le hstrict hS), mul_zero]
  · intro h
    exact (h (Finset.mem_powerset.mpr (Finset.Subset.refl S))).elim

end BooleanWitnessLayer
