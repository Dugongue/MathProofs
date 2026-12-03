import Mathlib.Algebra.BigOperators.Ring.Finset

open scoped BigOperators

namespace TISLCharacterObservations

/-- A product of one plus local corrections can be read on small subsets when
products of sufficiently many corrections vanish. -/
theorem product_truncated_by_support {I R : Type*} [CommSemiring R]
    (s : Finset I) (x : I → R) (m : Nat)
    (vanishes : ∀ t ∈ s.powerset, m ≤ t.card → (∏ i ∈ t, x i) = 0) :
    (∏ i ∈ s, (1 + x i)) =
      ∑ t ∈ s.powerset.filter (fun t => t.card < m), ∏ i ∈ t, x i := by
  rw [Finset.prod_one_add, Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro t ht
  by_cases h : t.card < m
  · simp [h]
  · simp [h, vanishes t ht (Nat.le_of_not_gt h)]

/-- The total scalar multiplier is multiplicative when composing actions that
permute local sites. -/
theorem multiplier_product {I R : Type*} [Fintype I] [CommMonoid R]
    (e : I ≃ I) (a b : I → R) :
    (∏ i, a (e i) * b i) = (∏ i, a i) * ∏ i, b i := by
  rw [Finset.prod_mul_distrib, e.prod_comp]

end TISLCharacterObservations
