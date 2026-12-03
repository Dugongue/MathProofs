import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace LeadingPrimePower

/-- A term with a unit coefficient determines the exact power of the
base dividing the sum when the tail is divisible by the next power. -/
theorem exact_power
    (p : ℤ) (k : ℕ) (u tail : ℤ)
    (hp : p ≠ 0) (hu : ¬ p ∣ u) (ht : p ^ (k + 1) ∣ tail) :
    p ^ k ∣ p ^ k * u + tail ∧ ¬ p ^ (k + 1) ∣ p ^ k * u + tail := by
  obtain ⟨z, rfl⟩ := ht
  have hfactor : p ^ k * u + p ^ (k + 1) * z = p ^ k * (u + p * z) := by
    rw [pow_succ]
    ring
  rw [hfactor]
  refine ⟨⟨u + p * z, rfl⟩, ?_⟩
  rintro ⟨w, hw⟩
  rw [pow_succ, mul_assoc] at hw
  have heq := mul_left_cancel₀ (pow_ne_zero k hp) hw
  apply hu
  refine ⟨w - z, ?_⟩
  calc
    u = (u + p * z) - p * z := by ring
    _ = p * w - p * z := by rw [heq]
    _ = p * (w - z) := by ring

/-- Higher-power summands cannot cancel the leading coefficient. -/
theorem exact_power_sum
    {ι : Type*} (s : Finset ι) (f : ι → ℤ) (p : ℤ) (k : ℕ) (u : ℤ)
    (hp : p ≠ 0) (hu : ¬ p ∣ u) (ht : ∀ i ∈ s, p ^ (k + 1) ∣ f i) :
    p ^ k ∣ p ^ k * u + ∑ i ∈ s, f i ∧
      ¬ p ^ (k + 1) ∣ p ^ k * u + ∑ i ∈ s, f i := by
  exact exact_power p k u _ hp hu (Finset.dvd_sum ht)

end LeadingPrimePower
