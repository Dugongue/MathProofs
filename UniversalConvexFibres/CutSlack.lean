import Mathlib.Tactic

namespace ConvexFibre

theorem cutSlack_unique {ι : Type*} (l b : ι → ℝ)
    (hl : ∀ i, -1 ≤ l i) (hb : ∀ i, b i ≤ 1) :
    (∀ i, l i ≤ b i) ↔
      ∃! z : ι → ℝ, ∀ i, 0 ≤ z i ∧ z i ≤ 1 ∧ l i + 2 * z i = b i := by
  constructor
  · intro h
    refine ⟨fun i => (b i - l i) / 2, ?_, ?_⟩
    · intro i
      have h₁ := h i
      have h₂ := hl i
      have h₃ := hb i
      constructor
      · dsimp
        linarith
      constructor <;> dsimp <;> linarith
    · intro y hy
      funext i
      have he := (hy i).2.2
      linarith
  · rintro ⟨z, hz, _⟩ i
    obtain ⟨h₀, _, he⟩ := hz i
    linarith

end ConvexFibre
