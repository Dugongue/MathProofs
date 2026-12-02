import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Tactic.LinearCombination

namespace CyclicPrecision

/-- The unit step in the contraction of the literal intertwiner ideal. -/
theorem power_zero_of_nilpotent_relation
    {R : Type*} [CommRing R] (p H : R) (e N : ℕ)
    (hp : p ^ N = 0) (h : p ^ e * (1 - p * H) = 0) :
    p ^ e = 0 := by
  have hnil : IsNilpotent (p * H) := ⟨N, by rw [mul_pow, hp, zero_mul]⟩
  obtain ⟨u, hu⟩ := hnil.isUnit_one_sub
  calc
    p ^ e = (p ^ e * (u : R)) * (↑u⁻¹ : R) := by simp [mul_assoc]
    _ = 0 := by rw [hu, h, zero_mul]

/-- The two valuation constraints for the three-factor transporter are exactly
the two divisibility constraints, over all integral valuation data. -/
theorem determinant_valuations_iff
    (n B q W M h : ℤ) (hB : B ≠ 0) :
    (∃ t b : ℤ, B * t = -(h * W) ∧ n * b + q * t = -(h * M)) ↔
      B ∣ h * W ∧ n * B ∣ h * (B * M - q * W) := by
  constructor
  · rintro ⟨t, b, ht, hb⟩
    refine ⟨⟨-t, ?_⟩, ⟨-b, ?_⟩⟩
    · linear_combination ht
    · linear_combination B * hb - q * ht
  · rintro ⟨⟨u, hu⟩, ⟨v, hv⟩⟩
    refine ⟨-u, -v, ?_, ?_⟩
    · linear_combination hu
    · apply mul_left_cancel₀ hB
      linear_combination hv + q * hu

end CyclicPrecision

#print axioms CyclicPrecision.power_zero_of_nilpotent_relation
#print axioms CyclicPrecision.determinant_valuations_iff
