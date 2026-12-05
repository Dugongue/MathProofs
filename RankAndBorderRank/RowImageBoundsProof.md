# Image ranks and prefix loss

~~~lean
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace PermanentRowDeterminants

theorem image_rank_add_le_of_ranges {K V W : Type*} [Field K]
    [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    [FiniteDimensional K W] (f g : V →ₗ[K] W) (S T : Submodule K W)
    (hf : LinearMap.range f ≤ S) (hg : LinearMap.range g ≤ T) :
    Module.finrank K (LinearMap.range (f + g)) ≤
      Module.finrank K S + Module.finrank K T := by
  have h : LinearMap.range (f + g) ≤ S ⊔ T :=
    (LinearMap.range_add_le f g).trans (sup_le_sup hf hg)
  exact (Submodule.finrank_mono h).trans (Submodule.finrank_add_le_finrank_add_finrank S T)

theorem iterate_normalized_prefix_loss (x loss : ℕ → ℝ)
    (step : ∀ i, x (i + 1) ≥ x i - loss i) (k : ℕ) :
    x k ≥ x 0 - ∑ i ∈ Finset.range k, loss i := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ]
    linarith [step k]

end PermanentRowDeterminants
~~~
