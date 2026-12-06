import FourierInfrastructure
import Mathlib.NumberTheory.Real.Irrational

namespace Manin.UniformQuadraticWeyl

open Manin.FourierInfrastructure
open scoped BigOperators

abbrev Torus := UnitAddCircle

def quadratic (q a : Torus) (i : ℤ) : Torus :=
  i • a + i^2 • q

noncomputable def meanIcc (q a : Torus) (n : ℕ) : ℂ :=
  (n : ℂ)⁻¹ * ∑ i ∈ Finset.Icc 1 n, charExp (quadratic q a i)

theorem difference_phase (q a : Torus) (i h : ℤ) :
    quadratic q a (i+h) - quadratic q a i =
      (h • a + h^2 • q) + i • ((2*h) • q) := by
  unfold quadratic
  rw [add_zsmul, smul_smul, show (i+h)^2 = i^2 + h^2 + i*(2*h) by ring]
  simp only [add_zsmul]
  abel

private theorem correlation_bound (q a : Torus) (n h : ℕ) (hn : 0 < n)
    (hq : ((2*h : ℤ) • q) ≠ 0) :
    ‖(n : ℂ)⁻¹ * ∑ i ∈ Finset.Icc 1 n,
         charExp (quadratic q a ((i : ℤ) + h)) * star (charExp (quadratic q a i))‖
      ≤ ((n : ℝ)⁻¹ * (1 / (2 * ‖((2*h : ℤ) • q)‖))) := by
  have hs :
      (∑ i ∈ Finset.Icc 1 n, charExp (quadratic q a ((i : ℤ) + h)) *
        star (charExp (quadratic q a i))) =
      charExp ((h : ℤ) • a + (h : ℤ)^2 • q) *
        ∑ i ∈ Finset.Icc 1 n, charExp (i • ((2*h : ℤ) • q)) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [← charExp_sub, difference_phase, charExp_add]
    simp only [natCast_zsmul]
  rw [hs, norm_mul, norm_mul, norm_charExp, one_mul, norm_inv, Complex.norm_natCast]
  exact mul_le_mul_of_nonneg_left ((norm_sum_charExp_nsmul_le _ _).2 hq) (by positivity)

noncomputable def correlationBudget (q : Torus) (H : ℕ) : ℝ :=
  6 * H + (2 / (H : ℝ)) *
    ∑ h ∈ Finset.Icc 1 H, 1 / (2 * ‖((2*h : ℤ) • q)‖)

theorem square_mean_bound (q a : Torus) {n H : ℕ} (hn : 0 < n) (hH : 0 < H)
    (hq : ∀ h ∈ Finset.Icc 1 H, ((2*h : ℤ) • q) ≠ 0) :
    ‖meanIcc q a n‖^2 ≤ correlationBudget q H / n + 1 / (H : ℝ) := by
  have hd := van_der_corput_avg hn hH
    (a := fun i => charExp (quadratic q a i)) (by simp)
  unfold meanIcc
  refine hd.trans ?_
  have hsum := Finset.sum_le_sum
    (fun h hh => correlation_bound q a n h hn (hq h hh))
  rw [← Finset.mul_sum] at hsum
  have hg := mul_le_mul_of_nonneg_left hsum
    (show 0 ≤ 2 / (H : ℝ) by positivity)
  calc
    _ ≤ 6 * ((H : ℝ) / n) + 1 / (H : ℝ) +
      (2 / (H : ℝ)) * ((n : ℝ)⁻¹ * ∑ h ∈ Finset.Icc 1 H, 1 / (2 * ‖((2*h : ℤ) • q)‖)) :=
      add_le_add_right hg _
    _ = _ := by unfold correlationBudget; ring

theorem uniform_meanIcc (q : Torus)
    (hq : ∀ h : ℕ, 0 < h → ((2*h : ℤ) • q) ≠ 0) :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ a : Torus, ‖meanIcc q a n‖ < ε := by
  intro ε hε
  have hε2 : 0 < ε^2 := by positivity
  obtain ⟨H, hH⟩ := exists_nat_gt (max 1 (2 / ε^2))
  have hH0 : 0 < H := by
    have hh : (1 : ℝ) < H := (le_max_left _ _).trans_lt hH
    exact Nat.cast_pos.mp (zero_lt_one.trans hh)
  have hHlt : 1 / (H : ℝ) < ε^2 / 2 := by
    have hh : (2 / ε^2 : ℝ) < H := (le_max_right _ _).trans_lt hH
    have hb := (div_lt_iff₀ hε2).mp hh
    apply (div_lt_iff₀ (by positivity : (0 : ℝ) < H)).mpr
    nlinarith
  obtain ⟨N, hN⟩ := exists_nat_gt (max 1 (2 * correlationBudget q H / ε^2))
  refine ⟨N, fun n hn a => ?_⟩
  have hnn : (1 : ℝ) < n := (le_max_left _ _).trans_lt (hN.trans_le (Nat.cast_le.mpr hn))
  have hn0 : 0 < n := Nat.cast_pos.mp (zero_lt_one.trans hnn)
  have hb : 2 * correlationBudget q H / ε^2 < (n : ℝ) :=
    (le_max_right _ _).trans_lt (hN.trans_le (Nat.cast_le.mpr hn))
  have hNlt : correlationBudget q H / n < ε^2 / 2 := by
    have hmul := (div_lt_iff₀ hε2).mp hb
    apply (div_lt_iff₀ (by positivity : (0 : ℝ) < n)).mpr
    nlinarith
  have hs := square_mean_bound q a hn0 hH0
    (fun h hh => hq h (Finset.mem_Icc.mp hh).1)
  have hsq : ‖meanIcc q a n‖^2 < ε^2 := by linarith
  by_contra! hnot
  exact (not_le_of_gt hsq) (pow_le_pow_left₀ hε.le hnot 2)

theorem irrational_double_frequency_nonzero (θ : ℝ) (hθ : Irrational θ)
    (h : ℕ) (hh : 0 < h) : ((2*h : ℤ) • (θ : Torus)) ≠ 0 := by
  intro hz
  have hz' : (((2*h : ℤ) • θ : ℝ) : Torus) = 0 := by simpa only [AddCircle.coe_zsmul] using hz
  obtain ⟨k, hk⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).mp hz'
  have hmul : (2 * (h : ℤ)) ≠ 0 := by omega
  have hi := irrational_intCast_mul_iff.mpr ⟨hmul, hθ⟩
  apply (irrational_iff_ne_rational _).mp hi k 1 (by decide)
  simpa [zsmul_eq_mul] using hk.symm

/-- Uniform in the lower-order coefficient, with only irrationality assumed. -/
theorem uniform_irrational_weyl (θ : ℝ) (hθ : Irrational θ) :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ a : Torus,
      ‖meanIcc (θ : Torus) a n‖ < ε :=
  uniform_meanIcc (θ : Torus) (irrational_double_frequency_nonzero θ hθ)

end Manin.UniformQuadraticWeyl
