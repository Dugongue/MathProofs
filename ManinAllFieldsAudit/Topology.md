# Nonisolated points in a product

Lean verifies that a nonisolated coordinate prevents the corresponding point of a topological product from being isolated. The computation of the relative mapping-class space, including the fourth homotopy group action, is a separate written proof.

~~~lean
import Mathlib.Topology.Constructions
import Mathlib.Topology.Order.OrderClosed

theorem no_isolated_pair {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (x : X) (y : Y) (hy : ¬ IsOpen ({y} : Set Y)) :
    ¬ IsOpen ({(x, y)} : Set (X × Y)) := by
  intro h
  have hc : Continuous (fun z : Y => (x, z)) :=
    continuous_const.prodMk continuous_id
  apply hy
  have hp : (fun z : Y => (x, z)) ⁻¹' ({(x, y)} : Set (X × Y)) = {y} := by
    ext z
    simp
  rw [← hp]
  exact h.preimage hc
~~~
