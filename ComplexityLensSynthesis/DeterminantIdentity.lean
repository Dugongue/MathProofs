import Mathlib.Algebra.Group.Basic

/-! The determinant identity used after correcting a unital commutative isotopy. -/
namespace ComplexityLensSynthesis

theorem threeDeterminants {G : Type*} [CommGroup G] (a b d : G) :
    a * d = 1 ∧ b * d = 1 ∧ (a * b) * d = 1 ↔ a = 1 ∧ b = 1 ∧ d = 1 := by
  constructor
  · rintro ⟨ha, hb, hc⟩
    have eqA : a = 1 := by
      calc
        a = a * (b * d) := by rw [hb, mul_one]
        _ = (a * b) * d := (mul_assoc a b d).symm
        _ = 1 := hc
    have eqD : d = 1 := by simpa [eqA] using ha
    have eqB : b = 1 := by simpa [eqD] using hb
    exact ⟨eqA, eqB, eqD⟩
  · rintro ⟨rfl, rfl, rfl⟩
    simp

end ComplexityLensSynthesis
