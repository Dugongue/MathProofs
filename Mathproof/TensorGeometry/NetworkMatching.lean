import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Pairing an arbitrary even number of terminals

Each pair and its private relay share one bit. A wire joins each relay
to a common center, where all labels are identified. We use the wire
length and triangle half-perimeter rules from OpenAI, *Euclidean geometry
in the asymptotic spectrum of tensors*, Introduction.

The resulting metric optimization makes sense even outside Hilbert space.
There the formulas below define the cost without asserting the existence
of a spectral point.

A permutation of two copies of a finite type describes an arbitrary perfect
matching, with repeated descriptions harmless. The terminal labels are
distinct even when their locations coincide.
-/

namespace TensorGeometry.Matching

open Finset

section
variable {I X : Type} [Fintype I] [PseudoMetricSpace X]

noncomputable def pairs (p : I ⊕ I → X) (σ : Equiv.Perm (I ⊕ I)) : ℝ :=
  ∑ i, dist (p (σ (.inl i))) (p (σ (.inr i)))

noncomputable def radial (p : I ⊕ I → X) (z : X) : ℝ :=
  ∑ j, dist (p j) z

noncomputable def cost (p : I ⊕ I → X) (σ : Equiv.Perm (I ⊕ I))
    (z : X) (u : I → X) : ℝ :=
  ∑ i, ((dist (p (σ (.inl i))) (p (σ (.inr i))) +
    dist (p (σ (.inl i))) (u i) + dist (p (σ (.inr i))) (u i)) / 2 + dist (u i) z)

/-- All matched intervals contain the same point. -/
def concurrent (p : I ⊕ I → X) (τ : Equiv.Perm (I ⊕ I)) (z : X) : Prop :=
  ∀ i, dist (p (τ (.inl i))) (p (τ (.inr i))) =
    dist (p (τ (.inl i))) z + dist (p (τ (.inr i))) z

end

section
variable {I X : Type} [Fintype I] [PseudoMetricSpace X]
  (p : I ⊕ I → X) (σ : Equiv.Perm (I ⊕ I)) (z : X)

private lemma splitRadial :
    radial p z = ∑ i, (dist (p (σ (.inl i))) z + dist (p (σ (.inr i))) z) := by
  unfold radial
  rw [← Equiv.sum_comp σ (fun j => dist (p j) z), Fintype.sum_sum_type, sum_add_distrib]

lemma collapse (u : I → X) : pairs p σ + radial p z ≤ 2 * cost p σ z u := by
  rw [splitRadial p σ, pairs, cost, ← sum_add_distrib, two_mul, ← sum_add_distrib]
  apply sum_le_sum
  intro i _
  linarith only [dist_triangle (p (σ (.inl i))) (u i) z, dist_triangle (p (σ (.inr i))) (u i) z]

lemma centered : 2 * cost p σ z (fun _ => z) = pairs p σ + radial p z := by
  rw [splitRadial p σ, pairs, cost, ← sum_add_distrib, two_mul, ← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  rw [dist_self]
  ring

lemma matching_le : pairs p σ ≤ radial p z := by
  rw [splitRadial p σ, pairs]
  exact sum_le_sum fun i _ => dist_triangle_right _ _ _

lemma tight : pairs p σ = radial p z ↔ concurrent p σ z := by
  rw [splitRadial p σ, pairs, sum_eq_sum_iff_of_le (fun i _ => dist_triangle_right _ _ _)]
  simp only [mem_univ, forall_const, concurrent]

end

/-- The budget test separates into minimum matching and one-median problems.
A second matching gives a sharp lower bound exactly when its matched
intervals share a point. In that case it also has maximum length. -/
theorem optimal {I X : Type} [Fintype I] [PseudoMetricSpace X] (p : I ⊕ I → X) :
    (∀ budget : ℝ, (∃ σ z u, cost p σ z u ≤ budget) ↔
      ∃ σ z, pairs p σ + radial p z ≤ 2 * budget) ∧
    ∀ σ τ, (∀ π, pairs p σ ≤ pairs p π) →
      (∀ π z u, pairs p σ + pairs p τ ≤ 2 * cost p π z u) ∧
      (∀ z, (∃ π u, 2 * cost p π z u = pairs p σ + pairs p τ) ↔
        concurrent p τ z) := by
  constructor
  · intro budget
    constructor
    · rintro ⟨σ,z,u,h⟩
      exact ⟨σ,z,by linarith only [collapse p σ z u, h]⟩
    · rintro ⟨σ,z,h⟩
      exact ⟨σ,z,fun _ => z,by linarith only [centered p σ z, h]⟩
  · intro σ τ hmin
    constructor
    · intro π z u
      linarith only [hmin π, matching_le p τ z, collapse p π z u]
    · intro z
      rw [← tight]
      constructor
      · rintro ⟨π,u,he⟩
        linarith only [hmin π, matching_le p τ z, collapse p π z u, he]
      · intro h
        exact ⟨σ,fun _ => z,by rw [centered, h]⟩

end TensorGeometry.Matching
