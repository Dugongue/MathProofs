import Mathlib.Tactic

theorem affine_subset_residue (q a i j : ℤ)
    (ha : 0 < a) (hq : 2 * a < q) (lo : -2 ≤ i) (hi : i ≤ 2) :
    q ∣ i * a + j * q ↔ i = 0 := by
  constructor
  · rintro ⟨w, hw⟩
    have hpos : 0 < q := by omega
    have l := mul_le_mul_of_nonneg_right lo ha.le
    have u := mul_le_mul_of_nonneg_right hi ha.le
    have eq : i * a = (w - j) * q := by nlinarith only [hw]
    rcases lt_trichotomy w j with h | h | h
    · have v := mul_le_mul_of_nonneg_right (show w - j ≤ -1 by omega) hpos.le
      nlinarith only [v, eq, l, hq]
    · rw [h, sub_self, zero_mul] at eq
      exact (mul_eq_zero.mp eq).resolve_right (ne_of_gt ha)
    · have v := mul_le_mul_of_nonneg_right (show 1 ≤ w - j by omega) hpos.le
      nlinarith only [v, eq, u, hq]
  · rintro rfl
    exact ⟨j, by ring⟩
