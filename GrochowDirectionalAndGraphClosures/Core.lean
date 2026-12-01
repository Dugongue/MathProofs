import Mathlib.Tactic.Ring

namespace GrochowClosureCampaign

theorem supportedIdempotent {R : Type*} [CommRing R] (a b : R) (h : a * a * b = a) :
    (a * b) * (a * b) = a * b ∧
      (1 - a * b) * a = 0 ∧ (a * b) * a = a := by
  have ha : (a * b) * a = a := by
    calc
      (a * b) * a = a * a * b := by ring
      _ = a := h
  have he : (a * b) * (a * b) = a * b := by
    rw [← mul_assoc, ha]
  exact ⟨he, by rw [sub_mul, one_mul, ha, sub_self], ha⟩

theorem recoverFromConsecutivePowers {R : Type*} [Field R] (x : R)
    (d : ℕ) (h : x ^ d ≠ 0) : x ^ (d + 1) / x ^ d = x := by
  rw [pow_succ, mul_comm (x ^ d) x, mul_div_cancel_right₀ _ h]

end GrochowClosureCampaign
