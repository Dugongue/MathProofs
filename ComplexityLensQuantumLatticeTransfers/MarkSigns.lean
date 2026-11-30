import Mathlib.Algebra.Order.Ring.Int

namespace QuantumLatticeLens

theorem aligned_signs {m a b : Int} (hm : 2 < m)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) (h : m ∣ a - b) :
    a = b := by
  obtain ⟨t, ht⟩ := h
  have hm₀ : 0 ≤ m := by omega
  rcases lt_trichotomy t 0 with hn | hz | hp
  · have h₁ : t ≤ -1 := by omega
    have h₂ := mul_le_mul_of_nonneg_left h₁ hm₀
    rw [mul_neg_one] at h₂
    omega
  · simpa [hz, sub_eq_zero] using ht
  · have h₁ : 1 ≤ t := by omega
    have h₂ := mul_le_mul_of_nonneg_left h₁ hm₀
    rw [mul_one] at h₂
    omega

end QuantumLatticeLens
