namespace MatchingEvaluation

/-- A matching is evaluated after all three changes of coordinates.
    Symmetry is independent of the label map, including the reverse direction. -/
theorem symmetry_transport {U X U' X' K : Type} (f : U → U') (g : X → X')
    (ontoU : ∀ v, ∃ u, f u = v) (ontoX : ∀ y, ∃ x, g x = y)
    (a : U → X → X → K) (b : U' → X' → X' → K)
    (law : ∀ u x y, b (f u) (g x) (g y) = a u x y) :
    (∀ u x y, a u x y = a u y x) ↔ (∀ v x y, b v x y = b v y x) := by
  constructor
  · intro sym v x y
    obtain ⟨u, rfl⟩ := ontoU v
    obtain ⟨s, rfl⟩ := ontoX x
    obtain ⟨t, rfl⟩ := ontoX y
    rw [law, law, sym]
  · intro sym u x y
    rw [← law u x y, ← law u y x, sym]

end MatchingEvaluation
