namespace NeutralTransport

/-- Independent neutral changes of representative preserve feasibility in both directions. -/
theorem double_change {A B : Type} (feasible : A → B → Prop)
    (l linv : A → A) (r rinv : B → B)
    (left : ∀ x, linv (l x) = x) (right : ∀ y, rinv (r y) = y)
    (forward : ∀ x y, feasible x y → feasible (l x) (r y))
    (backward : ∀ x y, feasible x y → feasible (linv x) (rinv y))
    (x : A) (y : B) : feasible (l x) (r y) ↔ feasible x y := by
  constructor
  · intro h
    simpa [left, right] using backward (l x) (r y) h
  · exact forward x y

end NeutralTransport
