import Mathlib.Algebra.Group.Subgroup.Basic

namespace GrochowDedekind

theorem two_norm_tests {G : Type*} [CommGroup G] (H : Subgroup G)
    (a b c d : G) :
    (∃ u v : G, u ∈ H ∧ v ∈ H ∧ a = d * u ∧ b = d * v ∧ c = d * u * v) ↔
      d = a * b / c ∧ a / d ∈ H ∧ b / d ∈ H := by
  constructor
  · rintro ⟨u, v, hu, hv, rfl, rfl, rfl⟩
    refine ⟨?_, ?_, ?_⟩
    · apply eq_div_iff_mul_eq'.2
      ac_rfl
    · simpa only [mul_div_cancel_left] using hu
    · simpa only [mul_div_cancel_left] using hv
  · rintro ⟨hd, hu, hv⟩
    refine ⟨a / d, b / d, hu, hv, ?_, ?_, ?_⟩
    · rw [mul_comm d (a / d), div_mul_cancel]
    · rw [mul_comm d (b / d), div_mul_cancel]
    · rw [mul_comm d (a / d), div_mul_cancel, ← mul_div_assoc]
      apply eq_div_iff_mul_eq'.2
      simpa only [mul_comm c d] using eq_div_iff_mul_eq'.1 hd

end GrochowDedekind
