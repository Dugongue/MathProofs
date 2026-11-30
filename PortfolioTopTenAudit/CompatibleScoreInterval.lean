import Mathlib.Data.Real.Basic
import Mathlib.Order.Interval.Set.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace PortfolioSpectralAudit

/-- If compatible uniform scores are attained at both spectral endpoints, the
compatible-noise visibility is exactly the ratio of their gap to one minus the
lower endpoint. Here s is the measured score and t is the noise score. -/
theorem exact_uniform_compatible_visibility
    (a b : ℝ) (hab : a ≤ b) (hb : b ≤ 1) (ha : a < 1) :
    IsGreatest
      {η : ℝ | η ∈ Set.Icc 0 1 ∧
        ∃ s ∈ Set.Icc a b, ∃ t ∈ Set.Icc a b, s = η + (1 - η) * t}
      ((b - a) / (1 - a)) := by
  have hd : 0 < 1 - a := sub_pos.mpr ha
  refine ⟨?_, ?_⟩
  · change ((b - a) / (1 - a)) ∈ Set.Icc 0 1 ∧
      ∃ s ∈ Set.Icc a b, ∃ t ∈ Set.Icc a b,
        s = (b - a) / (1 - a) + (1 - (b - a) / (1 - a)) * t
    refine ⟨⟨div_nonneg (sub_nonneg.mpr hab) hd.le, ?_⟩, b, ⟨hab, le_rfl⟩,
      a, ⟨le_rfl, hab⟩, ?_⟩
    · exact (div_le_iff₀ hd).mpr (by linarith)
    · field_simp [ne_of_gt hd]
      <;> ring
  · intro η hη
    change η ∈ Set.Icc 0 1 ∧
      ∃ s ∈ Set.Icc a b, ∃ t ∈ Set.Icc a b, s = η + (1 - η) * t at hη
    obtain ⟨hvis, s, hs, t, ht, heq⟩ := hη
    apply (le_div_iff₀ hd).mpr
    have ht' : (1 - η) * a ≤ (1 - η) * t :=
      mul_le_mul_of_nonneg_left ht.1 (sub_nonneg.mpr hvis.2)
    have hs' : s ≤ b := hs.2
    linarith only [heq, ht', hs']

end PortfolioSpectralAudit