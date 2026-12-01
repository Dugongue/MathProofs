namespace OverlapTransport

/-- Maps on two spaces descend to their sum if they agree on every relation. -/
theorem sum_descent {A B C D : Type} (join : A → B → C) (val : A → B → D)
    (onto : ∀ c, ∃ a b, join a b = c)
    (coherent : ∀ a b a' b', join a b = join a' b' → val a b = val a' b') :
    ∃ t : C → D, ∀ a b, t (join a b) = val a b := by
  classical
  let left (c : C) := Classical.choose (onto c)
  let right (c : C) := Classical.choose (Classical.choose_spec (onto c))
  refine ⟨fun c => val (left c) (right c), ?_⟩
  intro a b
  apply coherent
  exact Classical.choose_spec (Classical.choose_spec (onto (join a b)))

end OverlapTransport
