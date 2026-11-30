import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Basic

/-! A solvable pin has the same witness-lifting condition as the zero pin. -/
namespace ComplexityLensExactTransfer

theorem liftsOverPinIffLiftsOverZero
    {X X' B B' : Type*}
    [AddCommGroup X] [AddCommGroup X'] [AddCommGroup B] [AddCommGroup B']
    (A : X →+ B) (A' : X' →+ B') (f : X →+ X') (g : B →+ B')
    (comm : ∀ x, A' (f x) = g (A x)) (x₀ : X) :
    (∀ y, A' y = g (A x₀) → ∃ x, A x = A x₀ ∧ f x = y) ↔
    (∀ z, A' z = 0 → ∃ w, A w = 0 ∧ f w = z) := by
  constructor
  · intro lift z hz
    have hs : A' (z + f x₀) = g (A x₀) := by
      rw [map_add, hz, comm, zero_add]
    obtain ⟨x, hx, hfx⟩ := lift (z + f x₀) hs
    refine ⟨x - x₀, ?_, ?_⟩
    · rw [map_sub, hx, sub_self]
    · rw [map_sub, hfx, add_sub_cancel_right]
  · intro lift y hy
    have hz : A' (y - f x₀) = 0 := by
      rw [map_sub, comm, hy, sub_self]
    obtain ⟨w, hw, hfw⟩ := lift (y - f x₀) hz
    refine ⟨w + x₀, ?_, ?_⟩
    · rw [map_add, hw, zero_add]
    · rw [map_add, hfw, sub_add_cancel]

end ComplexityLensExactTransfer
