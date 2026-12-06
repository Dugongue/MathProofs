# Exact support after deleting selector gates

Lean 4.33.0 checked these two supporting identities using propositional extensionality, classical choice and quotient soundness.

```lean
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

open scoped BigOperators

theorem gate_release {ι : Type*} [Fintype ι] (damaged : Finset ι)
    (u : ι → ℤ) :
    (∃ q : ι → ℤ, (∀ i ∉ damaged, q i = 1) ∧ (∀ i, q i * u i = 0)) ↔
      ∀ i ∉ damaged, u i = 0 := by
  classical
  constructor
  · rintro ⟨q, hq, hz⟩ i hi
    simpa [hq i hi] using hz i
  · intro h
    refine ⟨fun i => if i ∈ damaged then 0 else 1, ?_, ?_⟩
    · intro i hi
      simp [hi]
    · intro i
      by_cases hi : i ∈ damaged
      · simp [hi]
      · simp [hi, h i hi]

theorem released_sum_supported {ι : Type*} [Fintype ι] (damaged : Finset ι)
    (v u : ι → ℤ) (h : ∀ i ∉ damaged, u i = 0) :
    ∑ i, v i * u i = ∑ i ∈ damaged, v i * u i := by
  classical
  symm
  apply Finset.sum_subset (Finset.subset_univ damaged)
  intro i _ hi
  rw [h i hi, mul_zero]
```
