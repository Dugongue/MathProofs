namespace RadicalSigns

theorem signed_iff {W : Type} (label input output : W → Bool) (a b : Bool)
    (ordinary : Nonempty W) (projected : ∀ w, input w = a ∧ output w = b)
    (flip : W → W) (changes : ∀ w, label (flip w) = !(label w)) :
    (∃ w, label w = false ∧ input w = false ∧ output w = false) ↔
      a = false ∧ b = false := by
  constructor
  · rintro ⟨w, _, hx, hy⟩
    exact ⟨(projected w).1.symm.trans hx, (projected w).2.symm.trans hy⟩
  · rintro ⟨rfl, rfl⟩
    obtain ⟨w⟩ := ordinary
    cases eq : label w with
    | false => exact ⟨w, eq, projected w⟩
    | true =>
      refine ⟨flip w, ?_, projected (flip w)⟩
      rw [changes, eq]
      rfl

end RadicalSigns
