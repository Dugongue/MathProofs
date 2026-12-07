import Mathlib.RingTheory.PowerSeries.Expand
import Mathlib.Algebra.CharP.Algebra
import Mathlib.Algebra.CharP.Lemmas

open PowerSeries

/-- The determinant phase \(1+t\) acquires a \(p^s\)-th root after the
standard purely inseparable base change \(t=X^{p^r}\) exactly for \(s\le r\). -/
theorem powerSeries_phase_has_root_iff {R : Type*} [CommRing R] [Nontrivial R]
    (p r s : ℕ) (hp : p.Prime) [ExpChar R p] :
    (∃ f : PowerSeries R, f ^ (p ^ s) = 1 + X ^ (p ^ r)) ↔ s ≤ r := by
  constructor
  · rintro ⟨f, hf⟩
    by_contra hn
    have hndiv : ¬ p ^ s ∣ p ^ r := fun h =>
      hn ((Nat.pow_dvd_pow_iff_le_right hp.one_lt).mp h)
    have hexpand :
        PowerSeries.map (iterateFrobenius R p s)
          (PowerSeries.expand (p ^ s) (pow_ne_zero _ hp.ne_zero) f) = f ^ (p ^ s) :=
      MvPowerSeries.map_iterateFrobenius_expand p hp.ne_zero f s
    have hzero : PowerSeries.coeff (p ^ r) (f ^ (p ^ s)) = 0 := by
      rw [← hexpand, PowerSeries.coeff_map, PowerSeries.coeff_expand_of_not_dvd _ _ _ hndiv,
        map_zero]
    have hnonzero : p ^ r ≠ 0 := pow_ne_zero _ hp.ne_zero
    rw [hf, map_add, PowerSeries.coeff_one, if_neg hnonzero,
      PowerSeries.coeff_X_pow_self, zero_add] at hzero
    exact one_ne_zero hzero
  · intro h
    let _ : ExpChar (PowerSeries R) p := expChar_of_injective_ringHom (PowerSeries.C_injective (R := R)) p
    refine ⟨1 + X ^ (p ^ (r - s)), ?_⟩
    rw [add_pow_expChar_pow, one_pow, ← pow_mul, ← pow_add, Nat.sub_add_cancel h]
