import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic

/-!
# Kernels in a rank-splitting decomposition

Equality in rank subadditivity forces the two ranges to be disjoint.
The kernel of the sum is their kernel intersection, as used in the
rank-splitting argument for paired matrices.
-/

open Module Function

namespace MatchingRank

/-- Equality in rank subadditivity makes the two ranges disjoint. -/
theorem range_inf_eq_bot_of_rank_split {F V W : Type*} [Field F]
    [AddCommGroup V] [Module F V] [AddCommGroup W] [Module F W]
    [FiniteDimensional F W] (f g : V →ₗ[F] W)
    (hr : finrank F (LinearMap.range (f+g)) =
      finrank F (LinearMap.range f) + finrank F (LinearMap.range g)) :
    LinearMap.range f ⊓ LinearMap.range g = ⊥ := by
  have hsub : LinearMap.range (f+g) ≤ LinearMap.range f ⊔ LinearMap.range g := by
    rintro _ ⟨x,rfl⟩
    change f x + g x ∈ LinearMap.range f ⊔ LinearMap.range g
    exact Submodule.add_mem_sup (LinearMap.mem_range_self f x) (LinearMap.mem_range_self g x)
  have hle := Submodule.finrank_mono hsub
  have hsum := Submodule.finrank_sup_add_finrank_inf_eq (LinearMap.range f) (LinearMap.range g)
  exact Submodule.finrank_eq_zero.mp (by omega)

/-- A rank-splitting sum has kernel equal to the intersection of the summand kernels. -/
theorem ker_add_eq_inf_of_rank_split {F V W : Type*} [Field F]
    [AddCommGroup V] [Module F V] [AddCommGroup W] [Module F W]
    [FiniteDimensional F W] (f g : V →ₗ[F] W)
    (hr : finrank F (LinearMap.range (f+g)) =
      finrank F (LinearMap.range f) + finrank F (LinearMap.range g)) :
    LinearMap.ker (f+g) = LinearMap.ker f ⊓ LinearMap.ker g := by
  have hb := range_inf_eq_bot_of_rank_split f g hr
  ext x
  change f x + g x = 0 ↔ f x = 0 ∧ g x = 0
  constructor
  · intro hx
    have he : f x = -g x := eq_neg_of_add_eq_zero_left hx
    have hf : f x ∈ LinearMap.range f ⊓ LinearMap.range g :=
      ⟨LinearMap.mem_range_self f x, he ▸ (LinearMap.range g).neg_mem (LinearMap.mem_range_self g x)⟩
    rw [hb] at hf
    have hzero : f x = 0 := hf
    exact ⟨hzero,by simpa [hzero] using hx⟩
  · rintro ⟨hf,hg⟩
    rw [hf,hg,add_zero]

end MatchingRank
