import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

namespace FixedSliceCrossovers

theorem witnessOutsideSpan {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    (s : Set V) (w : V) (evaluation : V →ₗ[k] k)
    (h : ∀ v ∈ s, evaluation v = 0) (hw : evaluation w ≠ 0) :
    w ∉ Submodule.span k s := by
  have hker : Submodule.span k s ≤ LinearMap.ker evaluation :=
    Submodule.span_le.mpr (fun v hv ↦ LinearMap.mem_ker.mpr (h v hv))
  exact fun hm ↦ hw (LinearMap.mem_ker.mp (hker hm))

theorem independentRefinement {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    {n : ℕ} (previous : Fin n → V) (w : V) (evaluation : V →ₗ[k] k)
    (hi : LinearIndependent k previous) (h : ∀ i, evaluation (previous i) = 0)
    (hw : evaluation w ≠ 0) : LinearIndependent k (Fin.cons w previous) := by
  refine linearIndependent_finCons.mpr ⟨hi, ?_⟩
  exact witnessOutsideSpan (Set.range previous) w evaluation
    (fun v ⟨i, hv⟩ ↦ hv ▸ h i) hw

end FixedSliceCrossovers
