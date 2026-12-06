/-
Adapted from Google DeepMind Formal Papers / PaperLib,
Dynamics/NilfactorGowers/WeylEquidistribution.lean
(Git blob a09e7b7c9d85768fd79983e176c8cfaafd7675f0).
SPDX-License-Identifier: Apache-2.0
-/
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

open Filter Metric Set Topology
open scoped BigOperators Real

namespace Manin.FourierInfrastructure

private lemma cexp_two_pi_I_add_int (x : ℝ) (m : ℤ) :
    Complex.exp (2 * Real.pi * Complex.I * ((x + (m : ℝ) : ℝ) : ℂ)) =
      Complex.exp (2 * Real.pi * Complex.I * (x : ℂ)) := by
  push_cast
  rw [mul_add, Complex.exp_add, mul_comm (2 * (Real.pi : ℂ) * Complex.I) (m : ℂ),
    Complex.exp_int_mul_two_pi_mul_I, mul_one]

/-- Canonical unitary character $e(x) = \exp(2\pi i x)$ on $\mathbb{R}/\mathbb{Z}$. -/
noncomputable def charExp (x : AddCircle (1 : ℝ)) : ℂ :=
  Quotient.liftOn' x (fun t : ℝ ↦ Complex.exp (2 * Real.pi * Complex.I * (t : ℂ))) fun a b hab ↦ by
    have hsub : -a + b ∈ AddSubgroup.zmultiples (1 : ℝ) :=
      (QuotientAddGroup.leftRel_apply (s := AddSubgroup.zmultiples (1 : ℝ))).mp hab
    obtain ⟨m, hm⟩ := AddSubgroup.mem_zmultiples_iff.mp hsub
    simp only [zsmul_eq_mul, mul_one] at hm
    rw [show b = a + (m : ℝ) by linarith]
    exact (cexp_two_pi_I_add_int a m).symm

lemma charExp_def (t : ℝ) :
    charExp (t : AddCircle (1 : ℝ)) = Complex.exp (2 * Real.pi * Complex.I * (t : ℂ)) := rfl

@[simp, grind =] theorem charExp_mk (t : ℝ) :
    charExp (QuotientAddGroup.mk t : AddCircle (1 : ℝ)) =
      Complex.exp (2 * Real.pi * Complex.I * (t : ℂ)) := rfl

@[simp, grind =] theorem charExp_zero : charExp 0 = 1 := by
  rw [← QuotientAddGroup.mk_zero, charExp_mk]; simp

@[simp, grind =] theorem charExp_add (x y : AddCircle (1 : ℝ)) :
    charExp (x + y) = charExp x * charExp y := by
  refine QuotientAddGroup.induction_on x fun a ↦ QuotientAddGroup.induction_on y fun b ↦ ?_
  rw [← QuotientAddGroup.mk_add, charExp_mk, charExp_mk, charExp_mk, Complex.ofReal_add, mul_add,
    Complex.exp_add]

@[simp, grind =] theorem charExp_neg (x : AddCircle (1 : ℝ)) :
    charExp (-x) = star (charExp x) := by
  refine QuotientAddGroup.induction_on x fun a ↦ ?_
  rw [← QuotientAddGroup.mk_neg, charExp_mk, charExp_mk, Complex.star_def, ← Complex.exp_conj]
  congr 1
  simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, map_ofNat]
  push_cast; ring

@[simp, grind =] theorem charExp_sub (x y : AddCircle (1 : ℝ)) :
    charExp (x - y) = charExp x * star (charExp y) := by
  rw [sub_eq_add_neg, charExp_add, charExp_neg]

@[simp] theorem charExp_nsmul (n : ℕ) (x : AddCircle (1 : ℝ)) :
    charExp (n • x) = (charExp x) ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [succ_nsmul, charExp_add, ih, pow_succ]

@[simp] theorem charExp_zsmul (m : ℤ) (x : AddCircle (1 : ℝ)) :
    charExp (m • x) = (charExp x) ^ m := by
  refine QuotientAddGroup.induction_on x fun a ↦ ?_
  rw [← QuotientAddGroup.mk_zsmul, charExp_mk, charExp_mk, ← Complex.exp_int_mul]
  congr 1; simp [zsmul_eq_mul]; ring

@[simp] theorem norm_charExp (x : AddCircle (1 : ℝ)) : ‖charExp x‖ = 1 := by
  refine QuotientAddGroup.induction_on x fun a ↦ ?_
  rw [charExp_mk, show 2 * (Real.pi : ℂ) * Complex.I * (a : ℂ) =
    ↑(2 * Real.pi * a) * Complex.I by push_cast; ring, Complex.norm_exp_ofReal_mul_I]

theorem continuous_charExp : Continuous charExp := by
  refine Continuous.quotient_liftOn' ?_ _
  exact Complex.continuous_exp.comp (continuous_const.mul Complex.continuous_ofReal)

private lemma mk_eq_sub_round (a : ℝ) :
    (QuotientAddGroup.mk a : AddCircle (1 : ℝ)) = QuotientAddGroup.mk (a - (round a : ℝ)) := by
  rw [QuotientAddGroup.eq_iff_sub_mem, AddSubgroup.mem_zmultiples_iff]
  exact ⟨round a, by simp [zsmul_eq_mul]⟩

private lemma norm_one_sub_cexp_two_pi_I (r : ℝ) :
    ‖1 - Complex.exp (2 * Real.pi * Complex.I * (r : ℂ))‖ = 2 * |Real.sin (Real.pi * r)| := by
  have hident : 1 - Complex.exp (2 * Real.pi * Complex.I * (r : ℂ)) =
      -Complex.exp (Real.pi * Complex.I * (r : ℂ)) *
        (2 * Complex.I * Complex.sin (Real.pi * (r : ℂ))) := by
    rw [Complex.sin, show 2 * Real.pi * Complex.I * (r : ℂ) =
      Real.pi * Complex.I * (r : ℂ) + Real.pi * Complex.I * (r : ℂ) by ring, Complex.exp_add]
    have hmul : Complex.exp (Real.pi * Complex.I * (r : ℂ)) *
        Complex.exp (-(Real.pi * Complex.I * (r : ℂ))) = 1 := by
      rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
    have hexp1 : -(↑Real.pi * (r : ℂ)) * Complex.I = -(Real.pi * Complex.I * (r : ℂ)) := by ring
    have hexp2 : ↑Real.pi * (r : ℂ) * Complex.I = Real.pi * Complex.I * (r : ℂ) := by ring
    rw [hexp1, hexp2]
    have hsin : 2 * Complex.I *
        ((Complex.exp (-(Real.pi * Complex.I * (r : ℂ))) -
          Complex.exp (Real.pi * Complex.I * (r : ℂ))) * Complex.I / 2) =
        Complex.exp (Real.pi * Complex.I * (r : ℂ)) -
          Complex.exp (-(Real.pi * Complex.I * (r : ℂ))) := by
      ring_nf; rw [Complex.I_sq]; ring
    rw [hsin]; linear_combination -hmul
  rw [hident, norm_mul, norm_neg,
    show Real.pi * Complex.I * (r : ℂ) = ↑(Real.pi * r) * Complex.I by push_cast; ring,
    Complex.norm_exp_ofReal_mul_I, one_mul, norm_mul, norm_mul, Complex.norm_ofNat,
    Complex.norm_I, mul_one, ← Complex.ofReal_mul, ← Complex.ofReal_sin, Complex.norm_real,
    Real.norm_eq_abs]

theorem norm_charExp_sub_one_le (x : AddCircle (1 : ℝ)) :
    ‖charExp x - 1‖ ≤ 2 * Real.pi * ‖x‖ := by
  refine QuotientAddGroup.induction_on x fun a ↦ ?_
  set r : ℝ := a - (round a : ℝ)
  have hnorm : ‖(QuotientAddGroup.mk a : AddCircle (1 : ℝ))‖ = |r| := by
    rw [AddCircle.norm_eq]; simp [r]
  rw [hnorm, mk_eq_sub_round a, charExp_mk, norm_sub_rev, norm_one_sub_cexp_two_pi_I r]
  have hle : |Real.sin (Real.pi * r)| ≤ |Real.pi * r| := Real.abs_sin_le_abs
  rw [abs_mul, abs_of_pos Real.pi_pos] at hle
  linarith

/-- Lower bound $4 \|x\|_{\mathbb{R}/\mathbb{Z}} \le |1 - e(x)|$. -/
theorem four_mul_norm_le_norm_one_sub_charExp (x : AddCircle (1 : ℝ)) :
    4 * ‖x‖ ≤ ‖1 - charExp x‖ := by
  refine QuotientAddGroup.induction_on x fun a ↦ ?_
  set r : ℝ := a - (round a : ℝ)
  have hnorm : ‖(QuotientAddGroup.mk a : AddCircle (1 : ℝ))‖ = |r| := by
    rw [AddCircle.norm_eq]; simp [r]
  have hr_half : |r| ≤ 1 / 2 := by simpa [r] using abs_sub_round a
  rw [hnorm, mk_eq_sub_round a, charExp_mk, norm_one_sub_cexp_two_pi_I r]
  have habs_sin : |Real.sin (Real.pi * r)| = Real.sin (Real.pi * |r|) := by
    rcases le_or_gt 0 r with hr | hr
    · rw [abs_of_nonneg hr, abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi
        (mul_nonneg Real.pi_pos.le hr) (by nlinarith [Real.pi_pos, abs_of_nonneg hr]))]
    · rw [abs_of_neg hr, mul_neg, Real.sin_neg,
        abs_of_nonpos (Real.sin_nonpos_of_nonpos_of_neg_pi_le
          (mul_nonpos_of_nonneg_of_nonpos Real.pi_pos.le hr.le)
          (by nlinarith [Real.pi_pos, abs_of_neg hr]))]
  rw [habs_sin]
  have hsin_le := Real.mul_le_sin (mul_nonneg Real.pi_pos.le (abs_nonneg r))
    (by nlinarith [Real.pi_pos])
  have hcancel : 2 * (2 / Real.pi * (Real.pi * |r|)) = 4 * |r| := by
    field_simp [Real.pi_pos.ne']; ring
  linarith

/-- Geometric sum bound $|\sum_{n=1}^N e(n\alpha)| \le \min(N, (2\|\alpha\|)^{-1})$. -/
theorem norm_sum_charExp_nsmul_le (N : ℕ) (α : AddCircle (1 : ℝ)) :
    ‖∑ n ∈ Finset.Icc 1 N, charExp ((n : ℕ) • α)‖ ≤ (N : ℝ) ∧
      (α ≠ 0 → ‖∑ n ∈ Finset.Icc 1 N, charExp ((n : ℕ) • α)‖ ≤ 1 / (2 * ‖α‖)) := by
  refine ⟨(norm_sum_le _ _).trans (by simp [Nat.card_Icc]), fun hα ↦ ?_⟩
  set z : ℂ := charExp α
  have hz_ne : z ≠ 1 := fun hz1 ↦ by
    have h0 : 4 * ‖α‖ ≤ 0 := by simpa [z, hz1] using four_mul_norm_le_norm_one_sub_charExp α
    linarith [norm_pos_iff.mpr hα]
  have hsum : ∑ n ∈ Finset.Icc 1 N, charExp ((n : ℕ) • α) =
      z * ∑ k ∈ Finset.range N, z ^ k := by
    rw [show Finset.Icc 1 N = Finset.Ico 1 (N + 1) from rfl, Finset.sum_Ico_eq_sum_range,
      Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ ↦ by rw [charExp_nsmul, add_comm 1 k, pow_succ']
  rw [hsum, geom_sum_eq hz_ne, norm_mul, show ‖z‖ = 1 from norm_charExp α, one_mul, norm_div]
  have hnum : ‖z ^ N - 1‖ ≤ 2 :=
    (norm_sub_le _ _).trans (by rw [norm_pow, norm_charExp, one_pow, norm_one]; norm_num)
  have hden_pos : 0 < 4 * ‖α‖ := mul_pos (by norm_num) (norm_pos_iff.mpr hα)
  have hden : 4 * ‖α‖ ≤ ‖z - 1‖ := by
    rw [norm_sub_rev]; exact four_mul_norm_le_norm_one_sub_charExp α
  exact (div_le_div₀ (by norm_num) hnum hden_pos hden).trans_eq (by
    have hna : ‖α‖ ≠ 0 := (norm_pos_iff.mpr hα).ne'
    field_simp [hna]; ring)

private lemma norm_sum_Icc_shift_sub_le {N m : ℕ} (hN : 1 ≤ N) {c : ℤ → ℂ}
    (hc : ∀ k : ℤ, ‖c k‖ ≤ 1) :
    ‖∑ n ∈ Finset.Icc 1 N, c ((n : ℤ) + (m : ℤ)) - ∑ n ∈ Finset.Icc 1 N, c (n : ℤ)‖ ≤
      2 * (m : ℝ) := by
  have hre : ∑ n ∈ Finset.Icc 1 N, c ((n : ℤ) + (m : ℤ)) =
      ∑ k ∈ Finset.Icc (1 + m) (N + m), c (k : ℤ) := by
    refine Finset.sum_nbij (· + m) (fun n hn ↦ by simp only [Finset.mem_Icc] at hn ⊢; omega)
      (fun _ _ _ _ h ↦ Nat.add_right_cancel h)
      (fun k hk ↦ ⟨k - m, by simp only [Finset.mem_coe, Finset.mem_Icc] at hk ⊢; omega, by
        simp only [Finset.mem_coe, Finset.mem_Icc] at hk; dsimp only; omega⟩)
      (fun n _ ↦ by push_cast; rfl)
  rw [hre]
  have hdiff : ∑ k ∈ Finset.Icc (1 + m) (N + m), c (k : ℤ) - ∑ n ∈ Finset.Icc 1 N, c (n : ℤ) =
      ∑ k ∈ Finset.Icc (N + 1) (N + m), c (k : ℤ) - ∑ n ∈ Finset.Icc 1 m, c (n : ℤ) := by
    have h1 : Finset.Icc 1 (N + m) = Finset.Icc 1 N ∪ Finset.Icc (N + 1) (N + m) := by
      ext k; simp only [Finset.mem_Icc, Finset.mem_union]; omega
    have h2 : Finset.Icc 1 (N + m) = Finset.Icc 1 m ∪ Finset.Icc (1 + m) (N + m) := by
      ext k; simp only [Finset.mem_Icc, Finset.mem_union]; omega
    have hd1 : Disjoint (Finset.Icc 1 N) (Finset.Icc (N + 1) (N + m)) :=
      Finset.disjoint_left.mpr fun k h1 h2 ↦ by simp only [Finset.mem_Icc] at h1 h2; omega
    have hd2 : Disjoint (Finset.Icc 1 m) (Finset.Icc (1 + m) (N + m)) :=
      Finset.disjoint_left.mpr fun k h1 h2 ↦ by simp only [Finset.mem_Icc] at h1 h2; omega
    have hs1 : ∑ k ∈ Finset.Icc 1 (N + m), c (k : ℤ) =
        ∑ n ∈ Finset.Icc 1 N, c (n : ℤ) + ∑ k ∈ Finset.Icc (N + 1) (N + m), c (k : ℤ) := by
      rw [h1, Finset.sum_union hd1]
    have hs2 : ∑ k ∈ Finset.Icc 1 (N + m), c (k : ℤ) =
        ∑ n ∈ Finset.Icc 1 m, c (n : ℤ) + ∑ k ∈ Finset.Icc (1 + m) (N + m), c (k : ℤ) := by
      rw [h2, Finset.sum_union hd2]
    linear_combination hs1 - hs2
  rw [hdiff]
  have hcard1 : (Finset.Icc (N + 1) (N + m)).card = m := by rw [Nat.card_Icc]; omega
  have hcard2 : (Finset.Icc 1 m).card = m := by rw [Nat.card_Icc]; omega
  have hb1 : ‖∑ k ∈ Finset.Icc (N + 1) (N + m), c (k : ℤ)‖ ≤ (m : ℝ) :=
    (norm_sum_le _ _).trans ((Finset.sum_le_sum fun _ _ ↦ hc _).trans (by simp [hcard1]))
  have hb2 : ‖∑ n ∈ Finset.Icc 1 m, c (n : ℤ)‖ ≤ (m : ℝ) :=
    (norm_sum_le _ _).trans ((Finset.sum_le_sum fun _ _ ↦ hc _).trans (by simp [hcard2]))
  linarith [norm_sub_le (∑ k ∈ Finset.Icc (N + 1) (N + m), c (k : ℤ))
    (∑ n ∈ Finset.Icc 1 m, c (n : ℤ))]

/-- Van der Corput differencing inequality for bounded sequences on $[1, N]$. -/
theorem van_der_corput_avg {N H : ℕ} (hN : 1 ≤ N) (hH : 1 ≤ H)
    {a : ℤ → ℂ} (ha : ∀ n : ℤ, ‖a n‖ ≤ 1) :
    ‖(N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, a n‖ ^ 2 ≤
      6 * ((H : ℝ) / (N : ℝ)) + 1 / (H : ℝ) +
        (2 / (H : ℝ)) * ∑ h ∈ Finset.Icc 1 H,
          ‖(N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, a ((n : ℤ) + (h : ℤ)) * star (a (n : ℤ))‖ := by
  have hN_pos : (0 : ℝ) < N := by positivity
  have hH_pos : (0 : ℝ) < H := by positivity
  have hH_ne : (H : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  set S : ℂ := (N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, a (n : ℤ)
  set T : ℂ := (N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
    ((H : ℂ)⁻¹ * ∑ h ∈ Finset.Icc 1 H, a ((n : ℤ) + (h : ℤ)))
  have hST : ‖S - T‖ ≤ 2 * (H : ℝ) / (N : ℝ) := by
    have hrewrite : S - T = (N : ℂ)⁻¹ * (H : ℂ)⁻¹ *
        ∑ h ∈ Finset.Icc 1 H,
          (∑ n ∈ Finset.Icc 1 N, a (n : ℤ) - ∑ n ∈ Finset.Icc 1 N, a ((n : ℤ) + (h : ℤ))) := by
      dsimp only [S, T]
      rw [← mul_sub, ← Finset.sum_sub_distrib, mul_assoc]
      congr 1
      have hinner (n : ℕ) : a (n : ℤ) - (H : ℂ)⁻¹ * ∑ h ∈ Finset.Icc 1 H, a ((n : ℤ) + (h : ℤ)) =
          (H : ℂ)⁻¹ * ∑ h ∈ Finset.Icc 1 H, (a (n : ℤ) - a ((n : ℤ) + (h : ℤ))) := by
        rw [Finset.sum_sub_distrib, Finset.sum_const, Nat.card_Icc, Nat.add_sub_cancel,
          nsmul_eq_mul, mul_sub, inv_mul_cancel_left₀ hH_ne]
      simp_rw [hinner, ← Finset.mul_sum]
      congr 1
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun h _ ↦ Finset.sum_sub_distrib _ _
    rw [hrewrite, norm_mul, norm_mul, norm_inv, norm_inv, Complex.norm_natCast,
      Complex.norm_natCast]
    have hsum_le : ‖∑ h ∈ Finset.Icc 1 H,
        (∑ n ∈ Finset.Icc 1 N, a (n : ℤ) - ∑ n ∈ Finset.Icc 1 N, a ((n : ℤ) + (h : ℤ)))‖ ≤
        (H : ℝ) * (2 * (H : ℝ)) := by
      refine (norm_sum_le _ _).trans
        ((Finset.sum_le_sum (g := fun _ ↦ 2 * (H : ℝ)) fun h hh ↦ ?_).trans
          (by simp [Nat.card_Icc]))
      rw [norm_sub_rev]
      exact (norm_sum_Icc_shift_sub_le hN ha).trans
        (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (Finset.mem_Icc.mp hh).2) zero_le_two)
    calc (N : ℝ)⁻¹ * (H : ℝ)⁻¹ * ‖_‖
      _ ≤ (N : ℝ)⁻¹ * (H : ℝ)⁻¹ * ((H : ℝ) * (2 * (H : ℝ))) :=
          mul_le_mul_of_nonneg_left hsum_le (by positivity)
      _ = 2 * (H : ℝ) / (N : ℝ) := by field_simp [hN_pos.ne', hH_pos.ne']
  have hS_le1 : ‖S‖ ≤ 1 := by
    dsimp only [S]; rw [norm_mul, norm_inv, Complex.norm_natCast]
    refine (mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans
      (Finset.sum_le_sum fun n _ ↦ ha _)) (by positivity)).trans ?_
    simp [Nat.card_Icc, inv_mul_cancel₀ hN_pos.ne']
  have hT_le1 : ‖T‖ ≤ 1 := by
    dsimp only [T]; rw [norm_mul, norm_inv, Complex.norm_natCast]
    have hinner (n : ℕ) : ‖(H : ℂ)⁻¹ * ∑ h ∈ Finset.Icc 1 H, a ((n : ℤ) + (h : ℤ))‖ ≤ 1 := by
      rw [norm_mul, norm_inv, Complex.norm_natCast]
      refine (mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans
        (Finset.sum_le_sum fun _ _ ↦ ha _)) (by positivity)).trans ?_
      simp [Nat.card_Icc, inv_mul_cancel₀ hH_pos.ne']
    refine (mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans
      (Finset.sum_le_sum fun n _ ↦ hinner n)) (by positivity)).trans ?_
    simp [Nat.card_Icc, inv_mul_cancel₀ hN_pos.ne']
  have hS2_le : ‖S‖ ^ 2 ≤ ‖T‖ ^ 2 + 4 * (H : ℝ) / (N : ℝ) := by
    rcases le_or_gt ‖S‖ ‖T‖ with hle | hlt
    · have hsq : ‖S‖ ^ 2 ≤ ‖T‖ ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hle 2
      have hnn : 0 ≤ 4 * (H : ℝ) / (N : ℝ) := by positivity
      linarith
    · have htri : ‖S‖ - ‖T‖ ≤ ‖S - T‖ := norm_sub_norm_le S T
      have hdiff_le : ‖S‖ - ‖T‖ ≤ 2 * (H : ℝ) / (N : ℝ) := htri.trans hST
      have hsum_le : ‖S‖ + ‖T‖ ≤ 2 := by linarith
      have hmul : (‖S‖ + ‖T‖) * (‖S‖ - ‖T‖) ≤ 2 * (2 * (H : ℝ) / (N : ℝ)) :=
        mul_le_mul hsum_le hdiff_le (by linarith) (by positivity)
      have h4 : 2 * (2 * (H : ℝ) / (N : ℝ)) = 4 * (H : ℝ) / (N : ℝ) := by ring
      nlinarith
  let b (n : ℕ) : ℂ := (H : ℂ)⁻¹ * ∑ h ∈ Finset.Icc 1 H, a ((n : ℤ) + (h : ℤ))
  have hCS : ‖T‖ ^ 2 ≤ (N : ℝ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, ‖b n‖ ^ 2 := by
    have h1 : ‖T‖ ≤ (N : ℝ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, ‖b n‖ := by
      dsimp only [T, b]; rw [norm_mul, norm_inv, Complex.norm_natCast]
      exact mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)
    have h2 : (∑ n ∈ Finset.Icc 1 N, ‖b n‖) ^ 2 ≤
        (N : ℝ) * ∑ n ∈ Finset.Icc 1 N, ‖b n‖ ^ 2 := by
      have hcs := Finset.sum_mul_sq_le_sq_mul_sq (Finset.Icc 1 N) (fun _ ↦ (1 : ℝ)) (fun n ↦ ‖b n‖)
      simpa [Nat.card_Icc] using hcs
    calc ‖T‖ ^ 2 ≤ ((N : ℝ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, ‖b n‖) ^ 2 :=
          pow_le_pow_left₀ (norm_nonneg _) h1 2
      _ = (N : ℝ)⁻¹ ^ 2 * (∑ n ∈ Finset.Icc 1 N, ‖b n‖) ^ 2 := mul_pow _ _ 2
      _ ≤ (N : ℝ)⁻¹ ^ 2 * ((N : ℝ) * ∑ n ∈ Finset.Icc 1 N, ‖b n‖ ^ 2) :=
          mul_le_mul_of_nonneg_left h2 (by positivity)
      _ = (N : ℝ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, ‖b n‖ ^ 2 := by field_simp [hN_pos.ne']
  have hexpand : (((N : ℝ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, ‖b n‖ ^ 2 : ℝ) : ℂ) =
      (H : ℂ)⁻¹ ^ 2 * ∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H,
        ((N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
          a ((n : ℤ) + (h₁ : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ)))) := by
    have hb_sq (n : ℕ) : (‖b n‖ ^ 2 : ℂ) =
        (H : ℂ)⁻¹ ^ 2 * ∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H,
          a ((n : ℤ) + (h₁ : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ))) := by
      rw [← Complex.mul_conj', sq]
      dsimp only [b]
      rw [map_mul, map_inv₀, Complex.conj_natCast, map_sum, mul_mul_mul_comm, Finset.sum_mul]
      congr 1
      refine Finset.sum_congr rfl fun h₁ _ ↦ ?_
      rw [Finset.mul_sum]; rfl
    push_cast
    simp_rw [hb_sq]
    rw [← Finset.mul_sum, Finset.sum_comm]
    have hcomm : ∑ h₁ ∈ Finset.Icc 1 H, ∑ n ∈ Finset.Icc 1 N, ∑ h₂ ∈ Finset.Icc 1 H,
        a ((n : ℤ) + (h₁ : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ))) =
        ∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H, ∑ n ∈ Finset.Icc 1 N,
          a ((n : ℤ) + (h₁ : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ))) :=
      Finset.sum_congr rfl fun _ _ ↦ Finset.sum_comm
    rw [hcomm, mul_left_comm]
    congr 1
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun h₁ _ ↦ ?_
    rw [Finset.mul_sum]
  let g (d : ℕ) : ℝ :=
    ‖(N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, a ((n : ℤ) + (d : ℤ)) * star (a (n : ℤ))‖
  have hprod_le1 (x y : ℤ) : ‖a x * star (a y)‖ ≤ 1 := by
    rw [norm_mul, norm_star]
    exact (mul_le_mul_of_nonneg_left (ha y) (norm_nonneg _)).trans (by simpa using ha x)
  have hshift_prod (m d : ℕ) (hm : m ≤ H) :
      ‖(N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
          a ((n : ℤ) + (m : ℤ) + (d : ℤ)) * star (a ((n : ℤ) + (m : ℤ))) -
        (N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
          a ((n : ℤ) + (d : ℤ)) * star (a (n : ℤ))‖ ≤ 2 * (H : ℝ) / (N : ℝ) := by
    let c (k : ℤ) : ℂ := a (k + (d : ℤ)) * star (a k)
    have hc (k : ℤ) : ‖c k‖ ≤ 1 := hprod_le1 _ _
    rw [← mul_sub, norm_mul, norm_inv, Complex.norm_natCast]
    have hle := norm_sum_Icc_shift_sub_le (m := m) hN hc
    have hmH : (m : ℝ) ≤ (H : ℝ) := Nat.cast_le.mpr hm
    calc (N : ℝ)⁻¹ * ‖∑ n ∈ Finset.Icc 1 N, c ((n : ℤ) + (m : ℤ)) -
            ∑ n ∈ Finset.Icc 1 N, c (n : ℤ)‖
      _ ≤ (N : ℝ)⁻¹ * (2 * (m : ℝ)) := mul_le_mul_of_nonneg_left hle (by positivity)
      _ ≤ (N : ℝ)⁻¹ * (2 * (H : ℝ)) := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
      _ = 2 * (H : ℝ) / (N : ℝ) := by field_simp [hN_pos.ne']
  have hpair (h₁ h₂ : ℕ) (hh₁ : h₁ ∈ Finset.Icc 1 H) (hh₂ : h₂ ∈ Finset.Icc 1 H) :
      ‖(N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
          a ((n : ℤ) + (h₁ : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ)))‖ ≤
        (if h₁ = h₂ then 1 else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs + 2 * (H : ℝ) / (N : ℝ)) := by
    by_cases heq : h₁ = h₂
    · simp only [heq, ↓reduceIte]
      rw [norm_mul, norm_inv, Complex.norm_natCast]
      refine (mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans
        (Finset.sum_le_sum fun _ _ ↦ hprod_le1 _ _)) (by positivity)).trans ?_
      simp [Nat.card_Icc, inv_mul_cancel₀ hN_pos.ne']
    · simp only [heq, ↓reduceIte]
      rcases lt_or_gt_of_ne heq with hlt | hgt
      · have hd : ((h₁ : ℤ) - (h₂ : ℤ)).natAbs = h₂ - h₁ := by omega
        rw [hd]
        have hconj : ‖(N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
            a ((n : ℤ) + (h₁ : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ)))‖ =
            ‖(N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
              a ((n : ℤ) + (h₁ : ℤ) + ((h₂ - h₁ : ℕ) : ℤ)) * star (a ((n : ℤ) + (h₁ : ℤ)))‖ := by
          rw [← norm_star, Complex.star_def, map_mul, map_inv₀, Complex.conj_natCast, map_sum]
          congr 2; refine Finset.sum_congr rfl fun n _ ↦ ?_
          rw [map_mul, Complex.conj_conj, mul_comm]
          have h2eq : (h₁ : ℤ) + ((h₂ - h₁ : ℕ) : ℤ) = (h₂ : ℤ) := by omega
          rw [add_assoc, h2eq]
        rw [hconj]
        have hsp := hshift_prod h₁ (h₂ - h₁) (Finset.mem_Icc.mp hh₁).2
        linarith [norm_sub_norm_le
          ((N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
            a ((n : ℤ) + (h₁ : ℤ) + ((h₂ - h₁ : ℕ) : ℤ)) * star (a ((n : ℤ) + (h₁ : ℤ))))
          ((N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
            a ((n : ℤ) + ((h₂ - h₁ : ℕ) : ℤ)) * star (a (n : ℤ)))]
      · have hd : ((h₁ : ℤ) - (h₂ : ℤ)).natAbs = h₁ - h₂ := by omega
        rw [hd]
        have hrew : ∑ n ∈ Finset.Icc 1 N, a ((n : ℤ) + (h₁ : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ))) =
            ∑ n ∈ Finset.Icc 1 N,
              a ((n : ℤ) + (h₂ : ℤ) + ((h₁ - h₂ : ℕ) : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ))) :=
          Finset.sum_congr rfl fun n _ ↦ by
            have h1eq : (h₂ : ℤ) + ((h₁ - h₂ : ℕ) : ℤ) = (h₁ : ℤ) := by omega
            rw [add_assoc, h1eq]
        rw [hrew]
        have hsp := hshift_prod h₂ (h₁ - h₂) (Finset.mem_Icc.mp hh₂).2
        linarith [norm_sub_norm_le
          ((N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
            a ((n : ℤ) + (h₂ : ℤ) + ((h₁ - h₂ : ℕ) : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ))))
          ((N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
            a ((n : ℤ) + ((h₁ - h₂ : ℕ) : ℤ)) * star (a (n : ℤ)))]
  have hT2 : ‖T‖ ^ 2 ≤ 1 / (H : ℝ) + 2 * (H : ℝ) / (N : ℝ) +
      (2 / (H : ℝ)) * ∑ d ∈ Finset.Icc 1 H, g d := by
    have hnorm_exp : (N : ℝ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, ‖b n‖ ^ 2 =
        ‖(((N : ℝ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, ‖b n‖ ^ 2 : ℝ) : ℂ)‖ := by
      rw [Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    refine hCS.trans ?_
    rw [hnorm_exp, hexpand, norm_mul, norm_pow, norm_inv, Complex.norm_natCast]
    have hsum_pair :
        ‖∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H,
          ((N : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N,
            a ((n : ℤ) + (h₁ : ℤ)) * star (a ((n : ℤ) + (h₂ : ℤ))))‖ ≤
        (H : ℝ) + (H : ℝ) ^ 2 * (2 * (H : ℝ) / (N : ℝ)) +
          2 * (H : ℝ) * ∑ d ∈ Finset.Icc 1 H, g d := by
      refine (norm_sum_le _ _).trans ((Finset.sum_le_sum fun h₁ hh₁ ↦
        (norm_sum_le _ _).trans (Finset.sum_le_sum fun h₂ hh₂ ↦ hpair h₁ h₂ hh₁ hh₂)).trans ?_)
      have hsplit : ∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H,
          (if h₁ = h₂ then (1 : ℝ) else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs + 2 * (H : ℝ) / (N : ℝ)) ≤
          (H : ℝ) + (H : ℝ) ^ 2 * (2 * (H : ℝ) / (N : ℝ)) +
            ∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H,
              (if h₁ = h₂ then (0 : ℝ) else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs) := by
        have hpoint (h₁ h₂ : ℕ) :
            (if h₁ = h₂ then (1 : ℝ) else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs + 2 * (H : ℝ) / (N : ℝ)) ≤
            (if h₁ = h₂ then (1 : ℝ) else 0) + (2 * (H : ℝ) / (N : ℝ)) +
              (if h₁ = h₂ then (0 : ℝ) else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs) := by
          split_ifs <;> linarith [show (0 : ℝ) ≤ 2 * (H : ℝ) / (N : ℝ) by positivity]
        refine (Finset.sum_le_sum fun h₁ _ ↦ Finset.sum_le_sum fun h₂ _ ↦ hpoint h₁ h₂).trans ?_
        simp only [Finset.sum_add_distrib, Finset.sum_const, Nat.card_Icc, Nat.add_sub_cancel,
          nsmul_eq_mul]
        have hdiag : ∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H,
            (if h₁ = h₂ then (1 : ℝ) else 0) = (H : ℝ) := by
          calc ∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H, (if h₁ = h₂ then (1 : ℝ) else 0)
            _ = ∑ h₁ ∈ Finset.Icc 1 H, (1 : ℝ) := Finset.sum_congr rfl fun h₁ hh₁ ↦ by simp [hh₁]
            _ = (H : ℝ) := by simp [Nat.card_Icc]
        rw [hdiag]; linarith
      refine hsplit.trans ?_
      have hcount : ∑ h₁ ∈ Finset.Icc 1 H, ∑ h₂ ∈ Finset.Icc 1 H,
          (if h₁ = h₂ then (0 : ℝ) else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs) ≤
          2 * (H : ℝ) * ∑ d ∈ Finset.Icc 1 H, g d := by
        have h1 (h₁ : ℕ) (hh₁ : h₁ ∈ Finset.Icc 1 H) :
            ∑ h₂ ∈ Finset.Icc 1 H, (if h₁ = h₂ then (0 : ℝ) else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs) ≤
            2 * ∑ d ∈ Finset.Icc 1 H, g d := by
          have hle : ∑ h₂ ∈ Finset.Icc 1 H,
              (if h₁ = h₂ then (0 : ℝ) else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs) =
              ∑ h₂ ∈ (Finset.Icc 1 H).filter (· < h₁), g (h₁ - h₂) +
              ∑ h₂ ∈ (Finset.Icc 1 H).filter (h₁ < ·), g (h₂ - h₁) := by
            rw [← Finset.sum_filter_add_sum_filter_not (s := Finset.Icc 1 H) (p := (· < h₁))]
            congr 1
            · refine Finset.sum_congr rfl fun h₂ hh₂ ↦ ?_
              have hlt := (Finset.mem_filter.mp hh₂).2
              rw [ite_eq_right_iff.mpr (fun heq ↦ by omega),
                show ((h₁ : ℤ) - (h₂ : ℤ)).natAbs = h₁ - h₂ by omega]
            · rw [← Finset.sum_filter_add_sum_filter_not (p := (h₁ < ·))]
              have hzero : ∑ h₂ ∈ ((Finset.Icc 1 H).filter (¬ · < h₁)).filter (¬ h₁ < ·),
                  (if h₁ = h₂ then (0 : ℝ) else g ((h₁ : ℤ) - (h₂ : ℤ)).natAbs) = 0 :=
                Finset.sum_eq_zero fun h₂ hh₂ ↦ by
                  simp only [Finset.mem_filter] at hh₂
                  exact ite_eq_left_iff.mpr fun hne ↦ by omega
              rw [hzero, add_zero]
              have hfilt : ((Finset.Icc 1 H).filter (¬ · < h₁)).filter (h₁ < ·) =
                  (Finset.Icc 1 H).filter (h₁ < ·) := by
                ext x; simp only [Finset.mem_filter]; constructor
                · rintro ⟨⟨hx, _⟩, hgt⟩; exact ⟨hx, hgt⟩
                · rintro ⟨hx, hgt⟩; exact ⟨⟨hx, by omega⟩, hgt⟩
              rw [hfilt]; refine Finset.sum_congr rfl fun h₂ hh₂ ↦ ?_
              have hgt := (Finset.mem_filter.mp hh₂).2
              rw [ite_eq_right_iff.mpr (fun heq ↦ by omega),
                show ((h₁ : ℤ) - (h₂ : ℤ)).natAbs = h₂ - h₁ by omega]
          rw [hle]
          have hb1 : ∑ h₂ ∈ (Finset.Icc 1 H).filter (· < h₁), g (h₁ - h₂) ≤
              ∑ d ∈ Finset.Icc 1 H, g d := by
            have hinj : Set.InjOn (fun h₂ ↦ h₁ - h₂)
                ((Finset.Icc 1 H).filter (· < h₁) : Set ℕ) := fun x hx y hy hxy ↦ by
              simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_Icc] at hx hy
              dsimp only at hxy; omega
            rw [← Finset.sum_image hinj]
            refine Finset.sum_le_sum_of_subset_of_nonneg (fun d hd ↦ ?_) fun _ _ _ ↦ norm_nonneg _
            obtain ⟨h₂, hh₂, rfl⟩ := Finset.mem_image.mp hd
            simp only [Finset.mem_filter, Finset.mem_Icc] at hh₂ hh₁ ⊢; omega
          have hb2 : ∑ h₂ ∈ (Finset.Icc 1 H).filter (h₁ < ·), g (h₂ - h₁) ≤
              ∑ d ∈ Finset.Icc 1 H, g d := by
            have hinj : Set.InjOn (fun h₂ ↦ h₂ - h₁)
                ((Finset.Icc 1 H).filter (h₁ < ·) : Set ℕ) := fun x hx y hy hxy ↦ by
              simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_Icc] at hx hy
              dsimp only at hxy; omega
            rw [← Finset.sum_image hinj]
            refine Finset.sum_le_sum_of_subset_of_nonneg (fun d hd ↦ ?_) fun _ _ _ ↦ norm_nonneg _
            obtain ⟨h₂, hh₂, rfl⟩ := Finset.mem_image.mp hd
            simp only [Finset.mem_filter, Finset.mem_Icc] at hh₂ hh₁ ⊢; omega
          linarith
        calc ∑ h₁ ∈ Finset.Icc 1 H, _
          _ ≤ ∑ _ ∈ Finset.Icc 1 H, (2 * ∑ d ∈ Finset.Icc 1 H, g d) := Finset.sum_le_sum h1
          _ = 2 * (H : ℝ) * ∑ d ∈ Finset.Icc 1 H, g d := by simp [Nat.card_Icc]; ring
      linarith
    calc (H : ℝ)⁻¹ ^ 2 * ‖_‖
      _ ≤ (H : ℝ)⁻¹ ^ 2 * ((H : ℝ) + (H : ℝ) ^ 2 * (2 * (H : ℝ) / (N : ℝ)) +
            2 * (H : ℝ) * ∑ d ∈ Finset.Icc 1 H, g d) :=
          mul_le_mul_of_nonneg_left hsum_pair (by positivity)
      _ = 1 / (H : ℝ) + 2 * (H : ℝ) / (N : ℝ) +
            (2 / (H : ℝ)) * ∑ d ∈ Finset.Icc 1 H, g d := by
          field_simp [hH_pos.ne']
  have hdiv : 6 * ((H : ℝ) / (N : ℝ)) = 4 * (H : ℝ) / (N : ℝ) + 2 * (H : ℝ) / (N : ℝ) := by ring
  linarith [hS2_le, hT2, hdiv]

end Manin.FourierInfrastructure
