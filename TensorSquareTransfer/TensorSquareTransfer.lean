import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.TensorProduct.Map

open scoped BigOperators TensorProduct

namespace TensorSquareTransfer

variable {ι K V W : Type*} [Fintype ι] [Field K] [LinearOrder K] [IsStrictOrderedRing K]
  [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- A finite sum of tensor squares over an ordered field detects every summand. -/
theorem tensor_square_sum_eq_zero_iff (v : ι → V) :
    (∑ i, v i ⊗ₜ[K] v i) = 0 ↔ ∀ i, v i = 0 := by
  classical
  constructor
  · intro h i
    by_contra hi
    obtain ⟨φ, hφ⟩ := Module.Projective.exists_dual_ne_zero K hi
    let contract : V ⊗[K] V →ₗ[K] K :=
      TensorProduct.lift (LinearMap.mul K K) ∘ₗ TensorProduct.map φ φ
    have hsquares : (∑ j, (φ (v j)) ^ 2) = 0 := by
      simpa [contract, pow_two, map_sum] using congrArg contract h
    have hz := (Finset.sum_eq_zero_iff_of_nonneg
      (fun j _ => sq_nonneg (φ (v j)))).mp hsquares i (Finset.mem_univ i)
    rw [pow_two] at hz
    exact hφ ((mul_eq_zero.mp hz).elim id id)
  · intro h
    simp [h]

/-- A tensor-square transfer detects simultaneous membership in a restriction kernel. -/
theorem map_tensor_square_sum_eq_zero_iff (f : V →ₗ[K] W) (v : ι → V) :
    TensorProduct.map f f (∑ i, v i ⊗ₜ[K] v i) = 0 ↔ ∀ i, f (v i) = 0 := by
  simpa only [map_sum, TensorProduct.map_tmul] using
    (tensor_square_sum_eq_zero_iff (fun i => f (v i)))

variable {G : Type*} [Group G] [Fintype G]

/-- For an equivariant restriction, one class vanishes exactly when its square transfer does. -/
theorem orbit_square_restriction_eq_zero_iff
    (ρ : G →* V ≃ₗ[K] V) (σ : G →* W ≃ₗ[K] W) (f : V →ₗ[K] W)
    (hf : ∀ g v, f (ρ g v) = σ g (f v)) (v : V) :
    TensorProduct.map f f (∑ g : G, ρ g v ⊗ₜ[K] ρ g v) = 0 ↔ f v = 0 := by
  rw [map_tensor_square_sum_eq_zero_iff]
  constructor
  · intro h
    simpa using h 1
  · intro h g
    rw [hf, h]
    simp

end TensorSquareTransfer
