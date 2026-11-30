import Mathlib.Topology.Homotopy.Basic

namespace FixedSmoothBoundary

open ContinuousMap

variable {A X M Z : Type*}
variable [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace M] [TopologicalSpace Z]

/-- Exact extension is preserved by pair maps restricting to the same boundary data. -/
theorem exact_extension_transport (a : C(A, X)) (b : C(A, M)) (i : C(X, M))
    (p : C(M, X)) (hi : i.comp a = b) (hp : p.comp b = a) (f : C(A, Z)) :
    (∃ F : C(X, Z), F.comp a = f) ↔ (∃ F : C(M, Z), F.comp b = f) := by
  constructor
  · rintro ⟨F, hF⟩
    exact ⟨F.comp p, by rw [ContinuousMap.comp_assoc, hp, hF]⟩
  · rintro ⟨F, hF⟩
    exact ⟨F.comp i, by rw [ContinuousMap.comp_assoc, hi, hF]⟩

private theorem precomp_rel {F G : C(M, Z)} {S : Set X} {T : Set M}
    (i : C(X, M)) (hi : Set.MapsTo i S T) (h : F.HomotopicRel G T) :
    (F.comp i).HomotopicRel (G.comp i) S := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toHomotopy := Homotopy.comp H.toHomotopy (Homotopy.refl i)
    prop' := fun t x hx => H.eq_fst t (hi hx)
  }⟩

/-- A relative homotopy retract preserves and reflects relative homotopy under pullback. -/
theorem relative_homotopy_transport (i : C(X, M)) (p : C(M, X))
    (S : Set X) (T : Set M) (hi : Set.MapsTo i S T) (hp : Set.MapsTo p T S)
    (h : (p.comp i).HomotopicRel (ContinuousMap.id X) S) (F G : C(X, Z)) :
    (F.comp p).HomotopicRel (G.comp p) T ↔ F.HomotopicRel G S := by
  constructor
  · intro hFG
    have hmiddle := precomp_rel i hi hFG
    have hF := h.comp_continuousMap F
    have hG := h.comp_continuousMap G
    rw [ContinuousMap.comp_id] at hF hG
    rw [ContinuousMap.comp_assoc, ContinuousMap.comp_assoc] at hmiddle
    exact hF.symm.trans (hmiddle.trans hG)
  · exact precomp_rel p hp

end FixedSmoothBoundary

#print axioms FixedSmoothBoundary.exact_extension_transport
#print axioms FixedSmoothBoundary.relative_homotopy_transport
