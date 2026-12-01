namespace EpimorphismCount

/-- Equal fibers can be counted without enumerating their elements. -/
theorem sum_of_equal_fibers {A : Type} (nodes : List A) (fiberSize : A → Nat)
    (c : Nat) (uniform : ∀ v ∈ nodes, fiberSize v = c) :
    (nodes.map fiberSize).sum = nodes.length * c := by
  induction nodes with
  | nil => simp
  | cons a rest ih =>
    have h₁ : fiberSize a = c := uniform a (by simp)
    have h₂ : ∀ b ∈ rest, fiberSize b = c := by
      intro b hb
      exact uniform b (List.mem_cons_of_mem a hb)
    simp [h₁, ih h₂, Nat.succ_mul, Nat.add_comm]

end EpimorphismCount
