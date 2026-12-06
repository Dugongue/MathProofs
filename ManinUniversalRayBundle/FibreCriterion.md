# When the fibre assignment is continuous

For any function between topological spaces, its full inverse-fibre assignment into the Vietoris powerset is continuous exactly when the function is both open and closed. Empty fibres are allowed. For continuous maps from compact spaces into Hausdorff spaces, closedness is automatic. This is the topological criterion used in the pullback theorem. [Borlido and Gehrke, Section 3](https://arxiv.org/abs/1811.12339)

The following proof was independently kernel-checked in Lean.

~~~lean
import Mathlib.Topology.Sets.VietorisTopology

open Set
attribute [local instance] TopologicalSpace.vietoris

theorem fibre_vietoris_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (q : X → Y) :
    Continuous (fun y : Y => q ⁻¹' ({y} : Set Y)) ↔ IsOpenMap q ∧ IsClosedMap q := by
  classical
  have h (s : Set X) :
      (fun y : Y => q ⁻¹' ({y} : Set Y)) ⁻¹' s.powerset = (q '' sᶜ)ᶜ := by
    ext y
    change (q ⁻¹' ({y} : Set Y) ⊆ s) ↔ y ∉ q '' sᶜ
    simp only [Set.subset_def, Set.mem_preimage, Set.mem_singleton_iff,
      Set.mem_image, Set.mem_compl_iff]
    grind
  rw [TopologicalSpace.vietoris.continuous_iff]
  constructor
  · rintro ⟨hu, hf⟩
    constructor
    · intro u uOpen
      simpa only [h, compl_compl, isClosed_compl_iff] using hf (uᶜ) uOpen.isClosed_compl
    · intro f fClosed
      simpa only [h, compl_compl, isOpen_compl_iff] using hu (fᶜ) fClosed.isOpen_compl
  · rintro ⟨qo, qc⟩
    constructor
    · intro u uOpen
      rw [h]
      exact (qc _ uOpen.isClosed_compl).isOpen_compl
    · intro f fClosed
      rw [h]
      exact (qo _ fClosed.isOpen_compl).isClosed_compl
~~~
