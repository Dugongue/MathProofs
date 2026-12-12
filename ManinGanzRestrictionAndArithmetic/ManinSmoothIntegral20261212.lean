import Mathlib.Algebra.GCDMonoid.Nat
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace ManinSmooth

/-- Integral criterion for the auxiliary hypersurface over a nonnegative parameter. -/
theorem consecutiveProduct (q : ℤ) (hq : 0 ≤ q) :
    (∃ v w : ℤ, (q * (q + 1)) ^ 2 * v + q * (q + 1) - w ^ 2 = 0) ↔ q = 0 := by
  constructor
  · rintro ⟨v, w, hw⟩
    let a := q * (q + 1)
    let b := 1 + a * v
    have ha : 0 ≤ a := by unfold a; nlinarith
    have he : a * b = w ^ 2 := by
      change a ^ 2 * v + a - w ^ 2 = 0 at hw
      unfold b
      linarith only [hw]
    have hu : IsUnit (gcd a.natAbs b.natAbs) := by
      apply isUnit_of_dvd_one
      let d := gcd a.natAbs b.natAbs
      have da : (d : ℤ) ∣ a := Int.natCast_dvd.mpr (gcd_dvd_left _ _)
      have db : (d : ℤ) ∣ b := Int.natCast_dvd.mpr (gcd_dvd_right _ _)
      have one : (d : ℤ) ∣ 1 := by
        obtain ⟨r, hr⟩ := da
        obtain ⟨t, ht⟩ := db
        refine ⟨t - r * v, ?_⟩
        change 1 + a * v = (d : ℤ) * t at ht
        rw [hr] at ht
        linarith only [ht]
      exact Int.natCast_dvd.mp one
    have hn : a.natAbs * b.natAbs = w.natAbs ^ 2 := by
      rw [← Int.natAbs_mul, he, sq, sq, Int.natAbs_mul]
    obtain ⟨d, hd⟩ := exists_eq_pow_of_mul_eq_pow hu hn
    have hs : q * (q + 1) = (d : ℤ) ^ 2 := by
      have t := congrArg (fun x : ℕ => (x : ℤ)) hd
      simpa [Int.natAbs_of_nonneg ha, a] using t
    by_cases h : (d : ℤ) ≤ q
    · nlinarith [show (0 : ℤ) ≤ d by omega]
    · have hl : q + 1 ≤ (d : ℤ) := by omega
      nlinarith
  · rintro rfl
    exact ⟨0, 0, by ring⟩

end ManinSmooth
