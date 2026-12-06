import FourierInfrastructure

namespace Manin.ParabolicFourier

open Manin.FourierInfrastructure
open scoped BigOperators

abbrev Torus := UnitAddCircle

noncomputable def mean (n : ℕ) (f : Fin n → ℂ) : ℂ :=
  (n : ℂ)⁻¹ * ∑ i, f i

noncomputable def kernel (n : ℕ) (x : Torus) : ℂ :=
  mean n (fun i => charExp (i.val • x))

noncomputable def codingBit (x : Torus) : Bool := by
  classical
  exact decide ((1 : ℝ) / 2 ≤ ((AddCircle.equivIco (1 : ℝ) 0 x).val))

def phase (θ x v : Torus) (k : ℕ) : Torus :=
  v + k • x + k^2 • θ

noncomputable def word (θ : Torus) (n : ℕ) (x v : Torus) : Fin n → Bool :=
  fun i => codingBit (phase θ x v i.val)

def sign (b : Bool) : ℂ := if b then -1 else 1

noncomputable def testScore (θ : Torus) (n : ℕ) (w : Fin n → Bool) (ξ : Torus) : ℂ :=
  mean n (fun i => sign (w i) * charExp (-(i.val • ξ + i.val^2 • θ)))

theorem kernel_zero (n : ℕ) (hn : n ≠ 0) : kernel n 0 = 1 := by
  have hnC : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  simp [kernel, mean, Fintype.card_fin, hnC]

theorem kernel_far (n : ℕ) (hn : n ≠ 0) (x : Torus)
    (hfar : (10 : ℝ) / n ≤ ‖x‖) : ‖kernel n x‖ ≤ 1 / 20 := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hx : 0 < ‖x‖ := (by positivity : (0 : ℝ) < 10 / n).trans_le hfar
  let z := charExp x
  have hz : ‖z‖ = 1 := norm_charExp x
  have hz1 : z ≠ 1 := by
    intro he
    have hb := four_mul_norm_le_norm_one_sub_charExp x
    change 4 * ‖x‖ ≤ ‖1 - z‖ at hb
    rw [he, sub_self, norm_zero] at hb
    linarith
  have hunit : ‖z^n - 1‖ ≤ 2 := by
    calc
      ‖z^n - 1‖ ≤ ‖z^n‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = 2 := by simp [norm_pow, hz]; norm_num
  have hgeom : kernel n x = (n : ℂ)⁻¹ * ((z^n - 1) / (z-1)) := by
    unfold kernel mean
    simp only [charExp_nsmul, ← geom_sum_eq hz1]
    rw [Fin.sum_univ_eq_sum_range]
  rw [hgeom, norm_mul, norm_inv, Complex.norm_natCast, norm_div]
  have hden : (40 : ℝ) / n ≤ ‖z - 1‖ := by
    calc
      (40 : ℝ) / n = 4 * (10 / n) := by ring
      _ ≤ 4 * ‖x‖ := by linarith
      _ ≤ ‖z - 1‖ := by
        rw [norm_sub_rev]
        exact four_mul_norm_le_norm_one_sub_charExp x
  calc
    (n : ℝ)⁻¹ * (‖z ^ n - 1‖ / ‖z - 1‖) ≤ (n : ℝ)⁻¹ * (2 / ((40 : ℝ) / n)) := by
      gcongr
    _ = 1 / 20 := by field_simp; norm_num

/-- A score with the first harmonic isolated to additive error 0.16
distinguishes equal coding words unless their horizontal phases are close. -/
theorem separation_of_spectral_error (θ : Torus) (n : ℕ) (hn : n ≠ 0) (c : ℂ)
    (hc0 : (55 : ℝ) / 100 ≤ ‖c‖) (hc1 : ‖c‖ ≤ 1)
    (hError : ∀ x v ξ : Torus,
      ‖testScore θ n (word θ n x v) ξ - c * charExp v * kernel n (x - ξ)‖ ≤ 16 / 100)
    (x v x' v' : Torus) (hword : word θ n x v = word θ n x' v') :
    dist x x' < (10 : ℝ) / n := by
  by_contra! hfar
  have hfar' : (10 : ℝ) / n ≤ ‖x' - x‖ := by
    rw [← dist_eq_norm, dist_comm]
    exact hfar
  have hs : (39 : ℝ) / 100 ≤ ‖testScore θ n (word θ n x v) x‖ := by
    have h := hError x v x
    rw [sub_self, kernel_zero n hn, mul_one] at h
    have hc : ‖c * charExp v‖ = ‖c‖ := by simp
    have ht := norm_sub_norm_le (c * charExp v) (testScore θ n (word θ n x v) x)
    rw [hc, norm_sub_rev] at ht
    linarith
  have ht : ‖testScore θ n (word θ n x' v') x‖ ≤ (21 : ℝ) / 100 := by
    have hp := norm_sub_norm_le (testScore θ n (word θ n x' v') x)
      (c * charExp v' * kernel n (x' - x))
    simp only [norm_mul, norm_charExp, mul_one] at hp
    have hprod : ‖c‖ * ‖kernel n (x'-x)‖ ≤ 1 / 20 :=
      (mul_le_mul_of_nonneg_right hc1 (norm_nonneg _)).trans
        (by simpa only [one_mul] using kernel_far n hn (x'-x) hfar')
    linarith [hError x' v' x]
  rw [hword] at hs
  linarith

end Manin.ParabolicFourier
