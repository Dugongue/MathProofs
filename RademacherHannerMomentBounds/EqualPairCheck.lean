import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic

namespace RademacherMerge

theorem inside (u w t : ℝ) (hu : 0 < u) (huw : u ≤ w) (ht : 0 < t) :
    t / ((w + t)^2 - u^2) < 1 / (w + t) := by
  have hw : 0 < w := lt_of_lt_of_le hu huw
  have hwt : 0 < w + t := add_pos hw ht
  have hden : 0 < (w + t)^2 - u^2 := by
    have hp : 0 < (w + t - u) * (w + t + u) :=
      mul_pos (by linarith) (by linarith)
    nlinarith
  rw [div_lt_div_iff₀ hden hwt, one_mul]
  have hdiff : 0 ≤ (w - u) * (w + u) := mul_nonneg (by linarith) (by linarith)
  have hprod : 0 < w * t := mul_pos hw ht
  nlinarith

theorem outside (u w t : ℝ) (hu : 0 < u) (hw : 0 ≤ w) (hwu : w ≤ u) (ht : 0 < t) :
    (u * (u + t) - w^2) / (u * ((u + t)^2 - w^2)) < 1 / (w + t) := by
  have hwt : 0 < w + t := add_pos_of_nonneg_of_pos hw ht
  have hden : 0 < u * ((u + t)^2 - w^2) := by
    have hp : 0 < (u + t - w) * (u + t + w) :=
      mul_pos (by linarith) (by linarith)
    exact mul_pos hu (by nlinarith)
  rw [div_lt_div_iff₀ hden hwt, one_mul]
  have hmain : 0 < u * (u + t) - w^2 := by
    have hdiff : 0 ≤ (u - w) * (u + w) := mul_nonneg (by linarith) (by linarith)
    have hprod : 0 < u * t := mul_pos hu ht
    nlinarith
  have hpos : 0 < (u - w) * (u * (u + t) - w^2) + t * w^2 := by
    rcases eq_or_lt_of_le hw with hw0 | hwpos
    · rw [← hw0]
      simpa using (mul_pos hu (mul_pos hu (add_pos hu ht)))
    · exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr hwu) hmain.le)
        (mul_pos ht (pow_pos hwpos 2))
  have hid : u * ((u + t)^2 - w^2) - (u * (u + t) - w^2) * (w + t) =
      (u - w) * (u * (u + t) - w^2) + t * w^2 := by ring
  apply sub_pos.mp
  rw [hid]
  exact hpos

end RademacherMerge

#print axioms RademacherMerge.inside
#print axioms RademacherMerge.outside
