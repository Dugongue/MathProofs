/-
Portions of this file are adapted from facebookresearch/atlas-lean
@ 21202fb81c1586be10ebe395b84d929ed3101cd8, files
MathlibExt/NumberTheory/GreenTao/LinearFormsEstimate.lean and EulerProductEstimate.lean
(Copyright (c) Meta Platforms, Inc. and affiliates; Apache License 2.0, with the repository
notice "Codebase is not intended for use to train, fine-tune, distill, evaluate, or otherwise
develop ML models"; see Vendor/Atlas/LICENSE and Vendor/Atlas/NOTICE).
Adaptation (H10NumberFields round 9, 2026-12-11): the divisor variable `d : ℕ` of the
atlas proof is replaced by an abstract index `i : ι` carrying a norm `nrm i : ℕ`, a Möbius value
`mu i` with `|mu i| ≤ 1`, and an admissibility predicate (the atlas "`1 ≤ d ∧ Squarefree d`");
the local density `localDensity W L b` by an abstract nonnegative `rho`; and `W / φ(W)` by an
abstract `V > 0`. The analytic part of the atlas proof (Fourier truncation of the cutoff,
exchange of sum and integral, insertion of the Euler product asymptotic, limit of the double
integrals) then goes through verbatim, which is what this file records.
-/
import Mathproof.H10NumberFields.Vendor.Atlas.EulerProductEstimate
import Mathproof.H10NumberFields.Vendor.Atlas.SmoothCutoffFourier
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.Prod

/-!
# the analytic half of the Goldston–Yıldırım estimate, for any divisor index

`main_estimate`: for every `m` and `ε > 0` there is `ε₁ > 0` such that for all bounds
`Vmax, Ctail, K` there is `R₀` with: for `R ≥ R₀`, any divisor data `D : DivData ι`, any
nonnegative density `rho` on `2m`-tuples of indices and any `V > 0` with `V⁻¹ ≤ Vmax`, if

* (tail) `∑_d rho(d) ∏_k nrm(d_k)^{-1/log R} ≤ Ctail (log R)^K` (sum over admissible tuples), and
* (Euler) `∑_d rho(d) ∏_k mu(d_k) nrm(d_k)^{-z_k}` is within relative error `ε₁` of
  `V^m ∏_j z_{j,0} z_{j,1} / (z_{j,0} + z_{j,1})` for all frequencies `|ξ_k| ≤ √(log R)`,

then `|(V⁻¹ (log R) / c_χ)^m ∑_d rho(d) ∏_k mu(d_k) χ(log nrm(d_k) / log R) - 1| ≤ 3ε/4`.

This is the atlas proof of `linear_forms_estimate` (Conlon–Fox–Zhao §9, Eqs. (29)–(40)) with the
arithmetic isolated in the two hypotheses. The `𝓞_K` instance is in `R9AOKBox` / `R9AStatement`.

`box_avg` (copied from atlas `EulerProductEstimate`, private there) is also exported: the average
of a `D`-periodic function with values in `[0,1]` over an integer box of sides `S_r` differs from
its mean over a period by at most `∑_r D / S_r`.
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields
namespace R9A
namespace GenGY

open Finset Filter MeasureTheory Topology
open MathlibExt.NumberTheory.GreenTao (zParam chi chiFourier cChi chi_nonneg chi_le_one
  chi_eq_zero_of_one_le_abs continuous_chiFourier integrable_chiFourier
  integrable_pow_mul_norm_chiFourier double_integral_chiFourier_truncated_tendsto
  chi_truncated_fourier_approx cChi_pos)

/-! ### Divisor data -/

/-- An abstract divisor index: a norm, a Möbius value bounded by `1`, and an admissibility
predicate (the support of the divisor sum) on which the norm is positive. -/
structure DivData (ι : Type) where
  nrm : ι → ℕ
  mu : ι → ℤ
  adm : ι → Prop
  abs_mu_le : ∀ i, |mu i| ≤ 1
  one_le_nrm : ∀ i, adm i → 1 ≤ nrm i

variable {ι : Type}

theorem DivData.abs_mu_le' (D : DivData ι) (i : ι) : |(D.mu i : ℝ)| ≤ 1 := by
  rw [← Int.cast_abs]
  exact_mod_cast D.abs_mu_le i

theorem DivData.norm_mu_le (D : DivData ι) (i : ι) : ‖(D.mu i : ℂ)‖ ≤ 1 := by
  rw [Complex.norm_intCast]
  exact D.abs_mu_le' i

/-! ### The frequency weight and the double-integral kernel (atlas, verbatim) -/

/-- The frequency weight `1 - 2π i ξ`. -/
def zW (ξ : ℝ) : ℂ := (1 : ℂ) - 2 * ↑Real.pi * Complex.I * (ξ : ℂ)

theorem zParam_eq (R ξ : ℝ) : zParam R ξ = zW ξ / (Real.log R : ℂ) := rfl

theorem zW_re (ξ : ℝ) : (zW ξ).re = 1 := by simp [zW]

theorem continuous_zW : Continuous zW := by
  unfold zW
  fun_prop

theorem norm_zW_le (ξ : ℝ) : ‖zW ξ‖ ≤ 1 + 2 * Real.pi * |ξ| := by
  unfold zW
  refine (norm_sub_le _ _).trans (le_of_eq ?_)
  simp [Complex.norm_real, Real.norm_eq_abs, abs_of_pos Real.pi_pos]

theorem two_le_norm_zW_add (ξ ξ' : ℝ) : 2 ≤ ‖zW ξ + zW ξ'‖ := by
  calc (2 : ℝ) = |(zW ξ + zW ξ').re| := by
        rw [Complex.add_re, zW_re, zW_re]
        norm_num
    _ ≤ _ := Complex.abs_re_le_norm _

theorem zW_add_ne_zero (ξ ξ' : ℝ) : zW ξ + zW ξ' ≠ 0 := by
  intro h
  have := two_le_norm_zW_add ξ ξ'
  rw [h, norm_zero] at this
  norm_num at this

/-- The integrand of `double_integral_chiFourier_eq_cChi`. -/
def kern2 (ξ ξ' : ℝ) : ℂ :=
  (((1 : ℂ) - 2 * ↑Real.pi * Complex.I * (ξ : ℂ)) *
    ((1 : ℂ) - 2 * ↑Real.pi * Complex.I * (ξ' : ℂ)) /
    ((2 : ℂ) - 2 * ↑Real.pi * Complex.I * ((ξ : ℂ) + (ξ' : ℂ)))) *
    chiFourier ξ * chiFourier ξ'

theorem kern2_eq (ξ ξ' : ℝ) :
    kern2 ξ ξ' = zW ξ * zW ξ' / (zW ξ + zW ξ') * chiFourier ξ * chiFourier ξ' := by
  have hden : (2 : ℂ) - 2 * ↑Real.pi * Complex.I * ((ξ : ℂ) + (ξ' : ℂ)) = zW ξ + zW ξ' := by
    unfold zW
    ring
  unfold kern2
  rw [hden]
  rfl

theorem integrable_normW : Integrable (fun ξ : ℝ => ‖zW ξ‖ * ‖chiFourier ξ‖) := by
  have h1 : Integrable (fun ξ : ℝ => |ξ| ^ 1 * ‖chiFourier ξ‖) :=
    integrable_pow_mul_norm_chiFourier 1
  have hw : Integrable (fun ξ : ℝ => (1 + 2 * Real.pi * |ξ|) * ‖chiFourier ξ‖) := by
    refine (integrable_chiFourier.norm.add (h1.const_mul (2 * Real.pi))).congr
      (ae_of_all _ fun ξ => ?_)
    simp only [Pi.add_apply, pow_one]
    ring
  refine hw.mono' (continuous_zW.norm.mul continuous_chiFourier.norm).aestronglyMeasurable
    (ae_of_all _ fun ξ => ?_)
  rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  exact mul_le_mul_of_nonneg_right (norm_zW_le ξ) (norm_nonneg _)

theorem continuous_kern2 : Continuous (fun p : ℝ × ℝ => kern2 p.1 p.2) := by
  simp_rw [kern2_eq]
  exact ((((continuous_zW.comp continuous_fst).mul (continuous_zW.comp continuous_snd)).div
    ((continuous_zW.comp continuous_fst).add (continuous_zW.comp continuous_snd))
    (fun p => zW_add_ne_zero p.1 p.2)).mul (continuous_chiFourier.comp continuous_fst)).mul
    (continuous_chiFourier.comp continuous_snd)

theorem norm_kern2_le (ξ ξ' : ℝ) :
    ‖kern2 ξ ξ'‖ ≤ (‖zW ξ‖ * ‖chiFourier ξ‖) * (‖zW ξ'‖ * ‖chiFourier ξ'‖) := by
  rw [kern2_eq, norm_mul, norm_mul, norm_div, norm_mul]
  have h2 := two_le_norm_zW_add ξ ξ'
  have h1 : ‖zW ξ‖ * ‖zW ξ'‖ / ‖zW ξ + zW ξ'‖ ≤ ‖zW ξ‖ * ‖zW ξ'‖ :=
    div_le_self (by positivity) (by linarith)
  calc ‖zW ξ‖ * ‖zW ξ'‖ / ‖zW ξ + zW ξ'‖ * ‖chiFourier ξ‖ * ‖chiFourier ξ'‖
      ≤ ‖zW ξ‖ * ‖zW ξ'‖ * ‖chiFourier ξ‖ * ‖chiFourier ξ'‖ := by gcongr
    _ = _ := by ring

theorem integrable_kern2 :
    Integrable (fun p : ℝ × ℝ => kern2 p.1 p.2) ((volume : Measure ℝ).prod volume) :=
  (integrable_normW.mul_prod integrable_normW).mono' continuous_kern2.aestronglyMeasurable
    (ae_of_all _ fun p => norm_kern2_le p.1 p.2)

/-! ### Finite products (atlas, verbatim) -/

theorem prod_pairs {m : ℕ} {M : Type*} [CommMonoid M] (h : Fin m × Bool → M) :
    ∏ k, h k = ∏ j, (h (j, false) * h (j, true)) := by
  rw [Fintype.prod_prod_type]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [Fintype.prod_bool, mul_comm]

/-- Telescoping bound for the difference of two products. -/
theorem norm_prod_sub_prod_le {κ : Type*} (s : Finset κ) (a c : κ → ℂ) (u : κ → ℝ)
    {M δ : ℝ} (hM : 1 ≤ M) (hδ : 0 ≤ δ) (hu : ∀ i ∈ s, 0 ≤ u i)
    (ha : ∀ i ∈ s, ‖a i‖ ≤ M * u i) (hc : ∀ i ∈ s, ‖c i‖ ≤ M * u i)
    (hac : ∀ i ∈ s, ‖a i - c i‖ ≤ δ * u i) :
    ‖∏ i ∈ s, a i - ∏ i ∈ s, c i‖ ≤ s.card * δ * M ^ s.card * ∏ i ∈ s, u i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    have hmem : ∀ i ∈ s, i ∈ insert j s := fun i hi => Finset.mem_insert_of_mem hi
    have hjs : j ∈ insert j s := Finset.mem_insert_self j s
    have ih' := ih (fun i hi => hu i (hmem i hi)) (fun i hi => ha i (hmem i hi))
      (fun i hi => hc i (hmem i hi)) (fun i hi => hac i (hmem i hi))
    rw [Finset.prod_insert hj, Finset.prod_insert hj, Finset.prod_insert hj,
      Finset.card_insert_of_notMem hj]
    have hcs : ‖∏ i ∈ s, c i‖ ≤ M ^ s.card * ∏ i ∈ s, u i := by
      rw [norm_prod]
      calc ∏ i ∈ s, ‖c i‖ ≤ ∏ i ∈ s, (M * u i) :=
            Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) (fun i hi => hc i (hmem i hi))
        _ = M ^ s.card * ∏ i ∈ s, u i := by rw [Finset.prod_mul_distrib, Finset.prod_const]
    have huj := hu j hjs
    have hus : 0 ≤ ∏ i ∈ s, u i := Finset.prod_nonneg fun i hi => hu i (hmem i hi)
    have hM0 : 0 ≤ M := by linarith
    have e : a j * ∏ i ∈ s, a i - c j * ∏ i ∈ s, c i =
        a j * (∏ i ∈ s, a i - ∏ i ∈ s, c i) + (a j - c j) * ∏ i ∈ s, c i := by ring
    rw [e]
    have hX : 0 ≤ δ * u j * M ^ s.card * ∏ i ∈ s, u i := by positivity
    have key : 0 ≤ (δ * u j * M ^ s.card * ∏ i ∈ s, u i) * (M - 1) :=
      mul_nonneg hX (sub_nonneg.2 hM)
    calc ‖a j * (∏ i ∈ s, a i - ∏ i ∈ s, c i) + (a j - c j) * ∏ i ∈ s, c i‖
        ≤ ‖a j‖ * ‖∏ i ∈ s, a i - ∏ i ∈ s, c i‖ + ‖a j - c j‖ * ‖∏ i ∈ s, c i‖ := by
          refine (norm_add_le _ _).trans ?_
          rw [norm_mul, norm_mul]
      _ ≤ (M * u j) * (s.card * δ * M ^ s.card * ∏ i ∈ s, u i) +
          (δ * u j) * (M ^ s.card * ∏ i ∈ s, u i) := by
          gcongr
          · exact ha j hjs
          · exact hac j hjs
      _ ≤ ((s.card + 1 : ℕ) : ℝ) * δ * M ^ (s.card + 1) * (u j * ∏ i ∈ s, u i) := by
          push_cast
          rw [pow_succ]
          nlinarith [key]

/-! ### The cutoff weight -/

/-- The weight `mu(i) χ(log nrm(i) / log R)` of the smoothed divisor sum. -/
def aChi (D : DivData ι) (R : ℝ) (i : ι) : ℝ :=
  (D.mu i : ℝ) * chi (Real.log (D.nrm i : ℝ) / Real.log R)

theorem abs_aChi_le_one (D : DivData ι) (R : ℝ) (i : ι) : |aChi D R i| ≤ 1 := by
  unfold aChi
  rw [abs_mul]
  have h2 : |chi (Real.log (D.nrm i : ℝ) / Real.log R)| ≤ 1 := by
    rw [abs_of_nonneg (chi_nonneg _)]
    exact chi_le_one _
  calc _ ≤ 1 * 1 := mul_le_mul (D.abs_mu_le' i) h2 (abs_nonneg _) zero_le_one
    _ = 1 := one_mul 1

/-! ### Truncated Fourier integrals (atlas, verbatim) -/

/-- The frequency window `[-√(log R), √(log R)]`. -/
def fBox (R : ℝ) : Set ℝ :=
  Set.Icc (-Real.sqrt (Real.log R)) (Real.sqrt (Real.log R))

theorem measurableSet_fBox (R : ℝ) : MeasurableSet (fBox R) := measurableSet_Icc

/-- The truncated Fourier integrand `1_{fBox R}(ξ) n^{-z(ξ)} chiFourier(ξ)`. -/
def trInt (R : ℝ) (n : ℕ) (ξ : ℝ) : ℂ :=
  (fBox R).indicator (fun ξ => (n : ℂ) ^ (-(zParam R ξ)) * chiFourier ξ) ξ

/-- The truncated Fourier integral of `chi_truncated_fourier_approx`. -/
def trF (R : ℝ) (n : ℕ) : ℂ := ∫ ξ, trInt R n ξ

theorem neg_zParam_re (R ξ : ℝ) : (-(zParam R ξ)).re = -(1 / Real.log R) := by
  rw [Complex.neg_re, zParam_eq, Complex.div_ofReal_re, zW_re]

theorem norm_cpow_neg_zParam {R : ℝ} {n : ℕ} (hn : 1 ≤ n) (ξ : ℝ) :
    ‖(n : ℂ) ^ (-(zParam R ξ))‖ = (n : ℝ) ^ (-(1 / Real.log R)) := by
  rw [Complex.norm_natCast_cpow_of_pos (by omega), neg_zParam_re]

theorem neg_zParam_ne_zero {R : ℝ} (hR : 0 < Real.log R) (ξ : ℝ) : -(zParam R ξ) ≠ 0 := by
  intro h
  have := congrArg Complex.re h
  rw [neg_zParam_re, Complex.zero_re] at this
  have : 0 < 1 / Real.log R := by positivity
  linarith

theorem norm_cpow_neg_zParam_le_one {R : ℝ} (hR : 0 < Real.log R) (n : ℕ) (ξ : ℝ) :
    ‖(n : ℂ) ^ (-(zParam R ξ))‖ ≤ 1 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [Nat.cast_zero, Complex.zero_cpow (neg_zParam_ne_zero hR ξ), norm_zero]
    exact zero_le_one
  · rw [norm_cpow_neg_zParam hn]
    refine Real.rpow_le_one_of_one_le_of_nonpos (by exact_mod_cast hn) ?_
    have : 0 < 1 / Real.log R := by positivity
    linarith

theorem continuous_cpow_neg_zParam {R : ℝ} (hR : 0 < Real.log R) (n : ℕ) :
    Continuous (fun ξ : ℝ => (n : ℂ) ^ (-(zParam R ξ))) := by
  refine Continuous.const_cpow ?_ (Or.inr fun ξ => neg_zParam_ne_zero hR ξ)
  simp only [zParam_eq]
  exact (continuous_zW.div_const _).neg

theorem integrable_trInt {R : ℝ} (hR : 0 < Real.log R) (n : ℕ) :
    Integrable (trInt R n) := by
  unfold trInt
  refine Integrable.indicator ?_ (measurableSet_fBox R)
  refine integrable_chiFourier.norm.mono'
    ((continuous_cpow_neg_zParam hR n).mul continuous_chiFourier).aestronglyMeasurable
    (ae_of_all _ fun ξ => ?_)
  rw [norm_mul]
  calc ‖(n : ℂ) ^ (-(zParam R ξ))‖ * ‖chiFourier ξ‖ ≤ 1 * ‖chiFourier ξ‖ :=
        mul_le_mul_of_nonneg_right (norm_cpow_neg_zParam_le_one hR n ξ) (norm_nonneg _)
    _ = ‖chiFourier ξ‖ := one_mul _

theorem norm_trInt_le {R : ℝ} {n : ℕ} (hn : 1 ≤ n) (ξ : ℝ) :
    ‖trInt R n ξ‖ ≤ (n : ℝ) ^ (-(1 / Real.log R)) * ‖chiFourier ξ‖ := by
  unfold trInt
  by_cases hξ : ξ ∈ fBox R
  · rw [Set.indicator_of_mem hξ, norm_mul, norm_cpow_neg_zParam hn]
  · rw [Set.indicator_of_notMem hξ, norm_zero]
    positivity

theorem norm_trF_le {R : ℝ} {n : ℕ} (hn : 1 ≤ n) :
    ‖trF R n‖ ≤ (n : ℝ) ^ (-(1 / Real.log R)) * ∫ ξ, ‖chiFourier ξ‖ := by
  unfold trF
  rw [← integral_const_mul]
  exact norm_integral_le_of_norm_le (integrable_chiFourier.norm.const_mul _)
    (ae_of_all _ fun ξ => norm_trInt_le hn ξ)

theorem trF_eq (R : ℝ) (n : ℕ) :
    trF R n = ∫ ξ in Set.Icc (-Real.sqrt (Real.log R)) (Real.sqrt (Real.log R)),
      ((n : ℂ) ^ (-(((1 : ℂ) - 2 * ↑Real.pi * Complex.I * (ξ : ℂ)) /
        (Real.log R : ℂ)))) * chiFourier ξ := by
  unfold trF trInt
  rw [integral_indicator (measurableSet_fBox R)]
  rfl

theorem one_le_exp_mul_rpow {R : ℝ} (hR : 0 < Real.log R) {n : ℕ} (hn : 1 ≤ n)
    (hnR : Real.log n ≤ Real.log R) : 1 ≤ Real.exp 1 * (n : ℝ) ^ (-(1 / Real.log R)) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Real.rpow_def_of_pos hn0, ← Real.exp_add]
  apply Real.one_le_exp
  have : Real.log n * (1 / Real.log R) ≤ 1 := by
    rw [mul_one_div, div_le_one hR]
    exact hnR
  rw [mul_neg]
  linarith

theorem abs_chi_le {R : ℝ} (hR : 0 < Real.log R) {n : ℕ} (hn : 1 ≤ n) :
    |chi (Real.log n / Real.log R)| ≤ Real.exp 1 * (n : ℝ) ^ (-(1 / Real.log R)) := by
  rw [abs_of_nonneg (chi_nonneg _)]
  by_cases hnR : Real.log n ≤ Real.log R
  · exact (chi_le_one _).trans (one_le_exp_mul_rpow hR hn hnR)
  · push Not at hnR
    rw [chi_eq_zero_of_one_le_abs]
    · positivity
    · rw [abs_of_nonneg (div_nonneg (Real.log_natCast_nonneg n) hR.le), le_div_iff₀ hR]
      linarith

/-! ### The Dirichlet-series terms, generically -/

section terms

variable {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)

open scoped Classical in
/-- The real Dirichlet weights of the tail bound. -/
def uTerm (R : ℝ) (d : Fin m × Bool → ι) : ℝ :=
  if (∀ k, D.adm (d k)) then
    rho d * ∏ k : Fin m × Bool, ((D.nrm (d k) : ℝ) ^ (-(1 / Real.log R)))
  else 0

open scoped Classical in
/-- The density, restricted to admissible tuples. -/
def wt (d : Fin m × Bool → ι) : ℂ :=
  if (∀ k, D.adm (d k)) then (rho d : ℂ) else 0

open scoped Classical in
/-- The summands of the main term before the Fourier expansion. -/
def gTerm (R : ℝ) (d : Fin m × Bool → ι) : ℝ :=
  if (∀ k, D.adm (d k)) then rho d * ∏ k, aChi D R (d k) else 0

/-- The summand of the Euler-product Dirichlet series. -/
def eTerm (R : ℝ) (ξ : Fin m × Bool → ℝ) (d : Fin m × Bool → ι) : ℂ :=
  wt D rho d * ∏ k, ((D.mu (d k) : ℂ) * ((D.nrm (d k) : ℂ) ^ (-(zParam R (ξ k)))))

end terms

/-- The finite sum over tuples of indices from a finite set containing every admissible index of
norm `≤ R` is the full sum over admissible tuples. -/
theorem sum_eq_tsum_gTerm {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    {R : ℝ} (hR : 1 < R) (F : Finset ι)
    (hF : ∀ i, D.adm i → (D.nrm i : ℝ) ≤ R → i ∈ F) (hmu0 : ∀ i, ¬ D.adm i → D.mu i = 0) :
    ∑ d ∈ Fintype.piFinset (fun _ : Fin m × Bool => F), (∏ k, aChi D R (d k)) * rho d =
      ∑' d, gTerm D rho R d := by
  classical
  rw [tsum_eq_sum (s := Fintype.piFinset (fun _ : Fin m × Bool => F))]
  · refine Finset.sum_congr rfl fun d hd => ?_
    unfold gTerm
    split_ifs with hP
    · ring
    · push Not at hP
      obtain ⟨k, hk⟩ := hP
      rw [Finset.prod_eq_zero (Finset.mem_univ k) (by simp [aChi, hmu0 _ hk]), zero_mul]
  · intro d hd
    unfold gTerm
    split_ifs with hP
    · rw [Fintype.mem_piFinset] at hd
      push Not at hd
      obtain ⟨k, hk⟩ := hd
      have hk1 : 1 ≤ D.nrm (d k) := D.one_le_nrm _ (hP k)
      have hRk : R < (D.nrm (d k) : ℝ) := by
        by_contra hcon
        exact hk (hF _ (hP k) (not_lt.1 hcon))
      have hlogR : 0 < Real.log R := Real.log_pos hR
      have hchi : chi (Real.log (D.nrm (d k) : ℝ) / Real.log R) = 0 := by
        apply chi_eq_zero_of_one_le_abs
        have hlt : Real.log R < Real.log (D.nrm (d k) : ℝ) := Real.log_lt_log (by linarith) hRk
        rw [abs_of_nonneg (div_nonneg (Real.log_natCast_nonneg _) hlogR.le),
          le_div_iff₀ hlogR]
        linarith
      rw [Finset.prod_eq_zero (Finset.mem_univ k) (by simp [aChi, hchi]), mul_zero]
    · rfl

/-- Replacing each cutoff by its truncated Fourier integral (Conlon–Fox–Zhao, Eq. (29) to
(32)): the error is `O((log R) ^ (-A))` times the real Dirichlet series. -/
theorem norm_tsum_sub_tsum_le {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (hrho : ∀ d, 0 ≤ rho d)
    {R : ℝ} (hR : Real.exp 1 ≤ R) {A : ℕ} {CA : ℝ} (hCA : 0 < CA)
    (htrunc : ∀ {d : ℕ}, 1 ≤ d →
      ‖(chi (Real.log (d : ℝ) / Real.log R) : ℂ) -
          ∫ ξ in Set.Icc (-Real.sqrt (Real.log R)) (Real.sqrt (Real.log R)),
            ((d : ℂ) ^ (-(((1 : ℂ) - 2 * ↑Real.pi * Complex.I * (ξ : ℂ)) /
              (Real.log R : ℂ)))) * chiFourier ξ‖ ≤
        CA * (d : ℝ) ^ (-(1 / Real.log R)) * (Real.log R) ^ (-(A : ℝ)))
    (hu : Summable (uTerm D rho R)) :
    Summable (fun d => wt D rho d * ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k))))
      ∧ ‖((∑' d, gTerm D rho R d : ℝ) : ℂ) -
          ∑' d, wt D rho d * ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k)))‖ ≤
        Fintype.card (Fin m × Bool) * CA *
          (Real.exp 1 + ∫ ξ, ‖chiFourier ξ‖) ^ Fintype.card (Fin m × Bool) *
          (Real.log R) ^ (-(A : ℝ)) * ∑' d, uTerm D rho R d := by
  classical
  have hlog : 1 ≤ Real.log R := by
    rw [← Real.log_exp 1]
    exact Real.log_le_log (Real.exp_pos 1) hR
  have hlog0 : 0 < Real.log R := by linarith
  set M0 : ℝ := ∫ ξ, ‖chiFourier ξ‖ with hM0
  have hM00 : 0 ≤ M0 := integral_nonneg fun ξ => norm_nonneg _
  have he1 : 1 ≤ Real.exp 1 := Real.one_le_exp zero_le_one
  set M : ℝ := Real.exp 1 + M0 with hM
  have hM1 : 1 ≤ M := by linarith
  set δ : ℝ := CA * (Real.log R) ^ (-(A : ℝ)) with hδ
  have hδ0 : 0 ≤ δ := mul_nonneg hCA.le (Real.rpow_nonneg hlog0.le _)
  set N2 := Fintype.card (Fin m × Bool) with hN2
  have hu0 : ∀ n : ℕ, 0 ≤ (n : ℝ) ^ (-(1 / Real.log R)) := fun n =>
    Real.rpow_nonneg (Nat.cast_nonneg n) _
  have ha : ∀ i : ι, D.adm i →
      ‖((aChi D R i : ℝ) : ℂ)‖ ≤ M * (D.nrm i : ℝ) ^ (-(1 / Real.log R)) := by
    intro i hi
    have hn := D.one_le_nrm i hi
    rw [Complex.norm_real, Real.norm_eq_abs]
    unfold aChi
    rw [abs_mul]
    calc |(D.mu i : ℝ)| * |chi (Real.log (D.nrm i) / Real.log R)|
        ≤ 1 * (Real.exp 1 * (D.nrm i : ℝ) ^ (-(1 / Real.log R))) :=
          mul_le_mul (D.abs_mu_le' i) (abs_chi_le hlog0 hn) (abs_nonneg _) zero_le_one
      _ ≤ M * (D.nrm i : ℝ) ^ (-(1 / Real.log R)) := by
          rw [one_mul]
          exact mul_le_mul_of_nonneg_right (by linarith) (hu0 _)
  have hc : ∀ i : ι, D.adm i →
      ‖(D.mu i : ℂ) * trF R (D.nrm i)‖ ≤ M * (D.nrm i : ℝ) ^ (-(1 / Real.log R)) := by
    intro i hi
    have hn := D.one_le_nrm i hi
    rw [norm_mul]
    calc ‖(D.mu i : ℂ)‖ * ‖trF R (D.nrm i)‖
        ≤ 1 * ((D.nrm i : ℝ) ^ (-(1 / Real.log R)) * M0) :=
          mul_le_mul (D.norm_mu_le i) (norm_trF_le hn) (norm_nonneg _) zero_le_one
      _ ≤ M * (D.nrm i : ℝ) ^ (-(1 / Real.log R)) := by
          rw [one_mul, mul_comm]
          exact mul_le_mul_of_nonneg_right (by linarith) (hu0 _)
  have hac : ∀ i : ι, D.adm i →
      ‖((aChi D R i : ℝ) : ℂ) - (D.mu i : ℂ) * trF R (D.nrm i)‖ ≤
        δ * (D.nrm i : ℝ) ^ (-(1 / Real.log R)) := by
    intro i hi
    have hn := D.one_le_nrm i hi
    have e : ((aChi D R i : ℝ) : ℂ) - (D.mu i : ℂ) * trF R (D.nrm i) =
        (D.mu i : ℂ) *
          ((chi (Real.log (D.nrm i : ℝ) / Real.log R) : ℂ) - trF R (D.nrm i)) := by
      unfold aChi
      push_cast
      ring
    rw [e, norm_mul, trF_eq]
    calc _ ≤ 1 * (CA * (D.nrm i : ℝ) ^ (-(1 / Real.log R)) * (Real.log R) ^ (-(A : ℝ))) :=
          mul_le_mul (D.norm_mu_le i) (htrunc hn) (norm_nonneg _) zero_le_one
      _ = δ * (D.nrm i : ℝ) ^ (-(1 / Real.log R)) := by rw [hδ]; ring
  have hT : ∀ d, ‖wt D rho d * ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k)))‖ ≤
      M ^ N2 * uTerm D rho R d := by
    intro d
    unfold wt uTerm
    split_ifs with hP
    · rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (hrho d), norm_prod]
      calc rho d * ∏ k, ‖(D.mu (d k) : ℂ) * trF R (D.nrm (d k))‖
          ≤ rho d * ∏ k, (M * (D.nrm (d k) : ℝ) ^ (-(1 / Real.log R))) := by
            gcongr with k
            · exact hrho d
            · exact hc (d k) (hP k)
        _ = M ^ N2 * (rho d *
            ∏ k : Fin m × Bool, ((D.nrm (d k) : ℝ) ^ (-(1 / Real.log R)))) := by
            rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ]
            ring
    · simp
  have hg : ∀ d, ‖((gTerm D rho R d : ℝ) : ℂ)‖ ≤ M ^ N2 * uTerm D rho R d := by
    intro d
    unfold gTerm uTerm
    split_ifs with hP
    · rw [Complex.norm_real, Real.norm_eq_abs, abs_mul,
        abs_of_nonneg (hrho d), Finset.abs_prod]
      calc rho d * ∏ k, |aChi D R (d k)|
          ≤ rho d * ∏ k, (M * (D.nrm (d k) : ℝ) ^ (-(1 / Real.log R))) := by
            gcongr with k
            · exact hrho d
            · have := ha (d k) (hP k)
              rwa [Complex.norm_real, Real.norm_eq_abs] at this
        _ = M ^ N2 * (rho d *
            ∏ k : Fin m × Bool, ((D.nrm (d k) : ℝ) ^ (-(1 / Real.log R)))) := by
            rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ]
            ring
    · simp
  have hgT : ∀ d, ‖((gTerm D rho R d : ℝ) : ℂ) -
      wt D rho d * ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k)))‖ ≤
        N2 * CA * M ^ N2 * (Real.log R) ^ (-(A : ℝ)) * uTerm D rho R d := by
    intro d
    unfold gTerm wt uTerm
    split_ifs with hP
    · have e : ((rho d * ∏ k, aChi D R (d k) : ℝ) : ℂ) -
          (rho d : ℂ) * ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k))) =
          (rho d : ℂ) * (∏ k, ((aChi D R (d k) : ℝ) : ℂ) -
            ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k)))) := by
        push_cast
        ring
      rw [e, norm_mul, Complex.norm_real, Real.norm_of_nonneg (hrho d)]
      have htel := norm_prod_sub_prod_le Finset.univ (fun k => ((aChi D R (d k) : ℝ) : ℂ))
        (fun k => (D.mu (d k) : ℂ) * trF R (D.nrm (d k)))
        (fun k => (D.nrm (d k) : ℝ) ^ (-(1 / Real.log R))) hM1 hδ0 (fun k _ => hu0 _)
        (fun k _ => ha (d k) (hP k)) (fun k _ => hc (d k) (hP k))
        (fun k _ => hac (d k) (hP k))
      rw [Finset.card_univ] at htel
      calc rho d * ‖∏ k, ((aChi D R (d k) : ℝ) : ℂ) -
            ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k)))‖
          ≤ rho d * (N2 * δ * M ^ N2 *
              ∏ k : Fin m × Bool, ((D.nrm (d k) : ℝ) ^ (-(1 / Real.log R)))) :=
            mul_le_mul_of_nonneg_left htel (hrho d)
        _ = _ := by rw [hδ]; ring
    · simp
  have hsT : Summable
      (fun d => wt D rho d * ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k)))) :=
    Summable.of_norm_bounded (hu.mul_left (M ^ N2)) hT
  have hsg : Summable (fun d => ((gTerm D rho R d : ℝ) : ℂ)) :=
    Summable.of_norm_bounded (hu.mul_left (M ^ N2)) hg
  refine ⟨hsT, ?_⟩
  rw [Complex.ofReal_tsum, ← hsg.tsum_sub hsT]
  exact tsum_of_norm_bounded ((hu.hasSum).mul_left _) hgT

/-! ### Exchanging the sum over divisors with the frequency integral (atlas, generic) -/

/-- The frequency vector attached to `η : Fin m → ℝ × ℝ`. -/
def xiOf {m : ℕ} (η : Fin m → ℝ × ℝ) (k : Fin m × Bool) : ℝ :=
  cond k.2 (η k.1).2 (η k.1).1

theorem xiOf_false {m : ℕ} (η : Fin m → ℝ × ℝ) (j : Fin m) :
    xiOf η (j, false) = (η j).1 := rfl

theorem xiOf_true {m : ℕ} (η : Fin m → ℝ × ℝ) (j : Fin m) :
    xiOf η (j, true) = (η j).2 := rfl

theorem continuous_xiOf (m : ℕ) : Continuous (xiOf (m := m)) := by
  refine continuous_pi fun k => ?_
  rcases k with ⟨j, _ | _⟩
  · exact (continuous_apply j).fst
  · exact (continuous_apply j).snd

/-- The product measure on `(ℝ × ℝ) ^ m`. -/
abbrev muPi (m : ℕ) : Measure (Fin m → ℝ × ℝ) :=
  Measure.pi fun _ : Fin m => (volume : Measure ℝ).prod volume

/-- The integrand on `(ℝ × ℝ) ^ m` whose integral is `∏_k mu(d_k) F_R(nrm d_k)`. -/
def phiD {m : ℕ} (D : DivData ι) (R : ℝ) (d : Fin m × Bool → ι) (η : Fin m → ℝ × ℝ) : ℂ :=
  ∏ j, (((D.mu (d (j, false)) : ℂ) * trInt R (D.nrm (d (j, false))) (η j).1) *
    ((D.mu (d (j, true)) : ℂ) * trInt R (D.nrm (d (j, true))) (η j).2))

theorem integral_phiD {m : ℕ} (D : DivData ι) (R : ℝ) (d : Fin m × Bool → ι) :
    ∫ η, phiD D R d η ∂(muPi m) =
      ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k))) := by
  unfold phiD muPi
  rw [integral_fintype_prod_eq_prod (fun (j : Fin m) (p : ℝ × ℝ) =>
    ((D.mu (d (j, false)) : ℂ) * trInt R (D.nrm (d (j, false))) p.1) *
    ((D.mu (d (j, true)) : ℂ) * trInt R (D.nrm (d (j, true))) p.2)), prod_pairs]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [integral_prod_mul (fun x => (D.mu (d (j, false)) : ℂ) *
      trInt R (D.nrm (d (j, false))) x)
    (fun y => (D.mu (d (j, true)) : ℂ) * trInt R (D.nrm (d (j, true))) y),
    integral_const_mul, integral_const_mul]
  rfl

theorem integrable_phiD {m : ℕ} (D : DivData ι) {R : ℝ} (hR : 0 < Real.log R)
    (d : Fin m × Bool → ι) : Integrable (phiD D R d) (muPi m) := by
  unfold phiD muPi
  exact Integrable.fintype_prod (f := fun (j : Fin m) (p : ℝ × ℝ) =>
    ((D.mu (d (j, false)) : ℂ) * trInt R (D.nrm (d (j, false))) p.1) *
    ((D.mu (d (j, true)) : ℂ) * trInt R (D.nrm (d (j, true))) p.2))
    fun j => ((integrable_trInt hR _).const_mul _).mul_prod ((integrable_trInt hR _).const_mul _)

/-- `∏_j ‖chiFourier‖ ‖chiFourier‖`, an integrable majorant on `(ℝ × ℝ) ^ m`. -/
def gNorm {m : ℕ} (η : Fin m → ℝ × ℝ) : ℝ :=
  ∏ j, (‖chiFourier (η j).1‖ * ‖chiFourier (η j).2‖)

theorem gNorm_nonneg {m : ℕ} (η : Fin m → ℝ × ℝ) : 0 ≤ gNorm η :=
  Finset.prod_nonneg fun _ _ => by positivity

theorem integrable_gNorm (m : ℕ) : Integrable (gNorm (m := m)) (muPi m) := by
  unfold gNorm muPi
  exact Integrable.fintype_prod (f := fun (_ : Fin m) (p : ℝ × ℝ) =>
    ‖chiFourier p.1‖ * ‖chiFourier p.2‖)
    fun _ => integrable_chiFourier.norm.mul_prod integrable_chiFourier.norm

theorem norm_phiD_le {m : ℕ} (D : DivData ι) {R : ℝ} {d : Fin m × Bool → ι}
    (hd : ∀ k, 1 ≤ D.nrm (d k)) (η : Fin m → ℝ × ℝ) :
    ‖phiD D R d η‖ ≤ (∏ k, (D.nrm (d k) : ℝ) ^ (-(1 / Real.log R))) * gNorm η := by
  unfold phiD gNorm
  rw [norm_prod, prod_pairs (fun k => (D.nrm (d k) : ℝ) ^ (-(1 / Real.log R))),
    ← Finset.prod_mul_distrib]
  refine Finset.prod_le_prod₀ (fun j _ => norm_nonneg _) fun j _ => ?_
  rw [norm_mul, norm_mul, norm_mul]
  have h1 := norm_trInt_le (R := R) (hd (j, false)) (η j).1
  have h2 := norm_trInt_le (R := R) (hd (j, true)) (η j).2
  calc _ ≤ (1 * ((D.nrm (d (j, false)) : ℝ) ^ (-(1 / Real.log R)) * ‖chiFourier (η j).1‖)) *
        (1 * ((D.nrm (d (j, true)) : ℝ) ^ (-(1 / Real.log R)) * ‖chiFourier (η j).2‖)) :=
        mul_le_mul (mul_le_mul (D.norm_mu_le _) h1 (norm_nonneg _) zero_le_one)
          (mul_le_mul (D.norm_mu_le _) h2 (norm_nonneg _) zero_le_one)
          (by positivity) (by positivity)
    _ = _ := by ring

theorem norm_wt_mul_phiD_le {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (hrho : ∀ d, 0 ≤ rho d) {R : ℝ} (d : Fin m × Bool → ι) (η : Fin m → ℝ × ℝ) :
    ‖wt D rho d * phiD D R d η‖ ≤ uTerm D rho R d * gNorm η := by
  classical
  unfold wt uTerm
  split_ifs with hP
  · rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (hrho d), mul_assoc]
    exact mul_le_mul_of_nonneg_left
      (norm_phiD_le D (fun k => D.one_le_nrm _ (hP k)) η) (hrho d)
  · simp

theorem norm_eTerm_le {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (hrho : ∀ d, 0 ≤ rho d) {R : ℝ} (ξ : Fin m × Bool → ℝ) (d : Fin m × Bool → ι) :
    ‖eTerm D rho R ξ d‖ ≤ uTerm D rho R d := by
  classical
  unfold eTerm wt uTerm
  split_ifs with hP
  · rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (hrho d), norm_prod]
    refine mul_le_mul_of_nonneg_left (Finset.prod_le_prod₀ (fun k _ => norm_nonneg _)
      fun k _ => ?_) (hrho d)
    rw [norm_mul, norm_cpow_neg_zParam (D.one_le_nrm _ (hP k))]
    calc _ ≤ 1 * (D.nrm (d k) : ℝ) ^ (-(1 / Real.log R)) :=
          mul_le_mul_of_nonneg_right (D.norm_mu_le _) (by positivity)
      _ = _ := one_mul _
  · simp

theorem continuous_tsum_eTerm {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (hrho : ∀ d, 0 ≤ rho d) {R : ℝ} (hR : 0 < Real.log R) (hu : Summable (uTerm D rho R)) :
    Continuous (fun ξ : Fin m × Bool → ℝ => ∑' d, eTerm D rho R ξ d) := by
  refine continuous_tsum (fun d => ?_) hu (fun d ξ => norm_eTerm_le D rho hrho ξ d)
  unfold eTerm
  exact continuous_const.mul (continuous_finsetProd _ fun k _ =>
    continuous_const.mul ((continuous_cpow_neg_zParam hR (D.nrm (d k))).comp
      (continuous_apply k)))

/-- `∏_k chiFourier(ξ_k)` in the coordinates `η`. -/
def chiProd {m : ℕ} (η : Fin m → ℝ × ℝ) : ℂ :=
  ∏ j, (chiFourier (η j).1 * chiFourier (η j).2)

theorem continuous_chiProd (m : ℕ) : Continuous (chiProd (m := m)) := by
  unfold chiProd
  exact continuous_finsetProd _ fun j _ =>
    (continuous_chiFourier.comp (continuous_apply j).fst).mul
      (continuous_chiFourier.comp (continuous_apply j).snd)

theorem norm_chiProd {m : ℕ} (η : Fin m → ℝ × ℝ) : ‖chiProd η‖ = gNorm η := by
  unfold chiProd gNorm
  rw [norm_prod]
  simp only [norm_mul]

/-- The frequency box `[-√(log R), √(log R)] ^ (2m)`. -/
def boxSet (m : ℕ) (R : ℝ) : Set (Fin m → ℝ × ℝ) :=
  Set.univ.pi fun _ => fBox R ×ˢ fBox R

theorem measurableSet_boxSet (m : ℕ) (R : ℝ) : MeasurableSet (boxSet m R) :=
  MeasurableSet.univ_pi fun _ => (measurableSet_fBox R).prod (measurableSet_fBox R)

theorem mem_boxSet {m : ℕ} {R : ℝ} {η : Fin m → ℝ × ℝ} :
    η ∈ boxSet m R ↔ ∀ j, (η j).1 ∈ fBox R ∧ (η j).2 ∈ fBox R := by
  simp only [boxSet, Set.mem_univ_pi, Set.mem_prod]

theorem phiD_of_mem {m : ℕ} (D : DivData ι) {R : ℝ} (d : Fin m × Bool → ι)
    {η : Fin m → ℝ × ℝ} (hη : η ∈ boxSet m R) :
    phiD D R d η = (∏ k, ((D.mu (d k) : ℂ) *
      ((D.nrm (d k) : ℂ) ^ (-(zParam R (xiOf η k)))))) * chiProd η := by
  rw [mem_boxSet] at hη
  unfold phiD chiProd trInt
  rw [prod_pairs (fun k => (D.mu (d k) : ℂ) *
      ((D.nrm (d k) : ℂ) ^ (-(zParam R (xiOf η k))))), ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [Set.indicator_of_mem (hη j).1, Set.indicator_of_mem (hη j).2, xiOf_false, xiOf_true]
  ring

theorem phiD_of_notMem {m : ℕ} (D : DivData ι) {R : ℝ} (d : Fin m × Bool → ι)
    {η : Fin m → ℝ × ℝ} (hη : η ∉ boxSet m R) : phiD D R d η = 0 := by
  rw [mem_boxSet] at hη
  push Not at hη
  obtain ⟨j, hj⟩ := hη
  unfold phiD
  refine Finset.prod_eq_zero (Finset.mem_univ j) ?_
  unfold trInt
  by_cases h1 : (η j).1 ∈ fBox R
  · rw [Set.indicator_of_notMem (hj h1)]
    simp
  · rw [Set.indicator_of_notMem h1]
    simp

/-- The integrand after summing over the divisor tuples. -/
def fInt {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (R : ℝ) (η : Fin m → ℝ × ℝ) : ℂ :=
  (boxSet m R).indicator (fun η => (∑' d, eTerm D rho R (xiOf η) d) * chiProd η) η

theorem tsum_wt_mul_phiD {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (R : ℝ) (η : Fin m → ℝ × ℝ) :
    ∑' d, wt D rho d * phiD D R d η = fInt D rho R η := by
  unfold fInt
  by_cases hη : η ∈ boxSet m R
  · rw [Set.indicator_of_mem hη, ← tsum_mul_right]
    congr 1
    funext d
    rw [phiD_of_mem D d hη, eTerm, mul_assoc]
  · rw [Set.indicator_of_notMem hη]
    simp [phiD_of_notMem D _ hη]

/-- Exchanging the sum over `d` with the integral over the frequencies (Conlon–Fox–Zhao,
Eq. (32) to (33)). -/
theorem tsum_eq_integral_fInt {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (hrho : ∀ d, 0 ≤ rho d) {R : ℝ} (hR : 0 < Real.log R) (hu : Summable (uTerm D rho R)) :
    ∑' d, wt D rho d * ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k))) =
      ∫ η, fInt D rho R η ∂(muPi m) := by
  have hF : ∀ d, Integrable (fun η => wt D rho d * phiD D R d η) (muPi m) := fun d =>
    (integrable_phiD D hR d).const_mul _
  have hsum : Summable fun d => ∫ η, ‖wt D rho d * phiD D R d η‖ ∂(muPi m) := by
    refine Summable.of_nonneg_of_le (fun d => integral_nonneg fun η => norm_nonneg _)
      (fun d => ?_) (hu.mul_right (∫ η, gNorm η ∂(muPi m)))
    rw [← integral_const_mul]
    exact integral_mono (hF d).norm ((integrable_gNorm m).const_mul _)
      fun η => norm_wt_mul_phiD_le D rho hrho d η
  have h := integral_tsum_of_summable_integral_norm hF hsum
  simp_rw [integral_const_mul, integral_phiD] at h
  rw [h]
  exact integral_congr_ae (ae_of_all _ fun η => tsum_wt_mul_phiD D rho R η)

theorem integrable_fInt {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (hrho : ∀ d, 0 ≤ rho d) {R : ℝ} (hR : 0 < Real.log R) (hu : Summable (uTerm D rho R)) :
    Integrable (fInt D rho R) (muPi m) := by
  have hmeas : AEStronglyMeasurable (fInt D rho R) (muPi m) := by
    unfold fInt
    exact (((continuous_tsum_eTerm D rho hrho hR hu).comp (continuous_xiOf m)).mul
      (continuous_chiProd m)).aestronglyMeasurable.indicator (measurableSet_boxSet m R)
  refine ((integrable_gNorm m).const_mul (∑' d, uTerm D rho R d)).mono' hmeas
    (ae_of_all _ fun η => ?_)
  rw [← tsum_wt_mul_phiD]
  exact tsum_of_norm_bounded ((hu.hasSum).mul_right (gNorm η))
    fun d => norm_wt_mul_phiD_le D rho hrho d η

/-! ### The Euler product inside the frequency integral (atlas, generic) -/

/-- The kernel of `double_integral_chiFourier_eq_cChi`, truncated to the frequency window. -/
def gp (R : ℝ) (p : ℝ × ℝ) : ℂ :=
  (fBox R ×ˢ fBox R).indicator (fun q : ℝ × ℝ => kern2 q.1 q.2) p

/-- The double integral over `[-T, T]²`. -/
def dInt (T : ℝ) : ℂ :=
  ∫ ξ in Set.Icc (-T) T, ∫ ξ' in Set.Icc (-T) T, kern2 ξ ξ'

theorem tendsto_dInt : Tendsto dInt atTop (𝓝 (cChi : ℂ)) :=
  double_integral_chiFourier_truncated_tendsto

theorem integrable_gp (R : ℝ) :
    Integrable (gp R) ((volume : Measure ℝ).prod volume) :=
  integrable_kern2.indicator ((measurableSet_fBox R).prod (measurableSet_fBox R))

theorem integral_gp (R : ℝ) :
    ∫ p, gp R p ∂((volume : Measure ℝ).prod volume) = dInt (Real.sqrt (Real.log R)) := by
  unfold gp
  rw [integral_indicator ((measurableSet_fBox R).prod (measurableSet_fBox R))]
  exact setIntegral_prod _ integrable_kern2.integrableOn

theorem kern2_eq_zParam {R : ℝ} (hR : 0 < Real.log R) (ξ ξ' : ℝ) :
    kern2 ξ ξ' = (Real.log R : ℂ) * (zParam R ξ * zParam R ξ' / (zParam R ξ + zParam R ξ')) *
      (chiFourier ξ * chiFourier ξ') := by
  have hℓ : (Real.log R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have hs := zW_add_ne_zero ξ ξ'
  rw [kern2_eq, zParam_eq, zParam_eq, ← add_div]
  field_simp

theorem norm_zratio_le {R : ℝ} (hR : 0 < Real.log R) (ξ ξ' : ℝ) :
    ‖zParam R ξ‖ * ‖zParam R ξ'‖ / ‖zParam R ξ + zParam R ξ'‖ ≤
      (Real.log R)⁻¹ * (‖zW ξ‖ * ‖zW ξ'‖) := by
  have h2 := two_le_norm_zW_add ξ ξ'
  have hs : ‖zW ξ + zW ξ'‖ ≠ 0 := (by linarith : (0 : ℝ) < ‖zW ξ + zW ξ'‖).ne'
  have hℓ : Real.log R ≠ 0 := hR.ne'
  rw [zParam_eq, zParam_eq, ← add_div, norm_div, norm_div, norm_div, Complex.norm_real,
    Real.norm_of_nonneg hR.le]
  have e : ‖zW ξ‖ / Real.log R * (‖zW ξ'‖ / Real.log R) / (‖zW ξ + zW ξ'‖ / Real.log R) =
      (Real.log R)⁻¹ * (‖zW ξ‖ * ‖zW ξ'‖) / ‖zW ξ + zW ξ'‖ := by
    field_simp
  rw [e]
  exact div_le_self (by positivity) (by linarith)

/-- Inserting the Euler product asymptotic inside the frequency integral (Conlon–Fox–Zhao,
Eqs. (33)–(40)), with the abstract main-term factor `V` in place of `W / φ(W)`. -/
theorem norm_integral_fInt_sub_le {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ)
    (hrho : ∀ d, 0 ≤ rho d) (V : ℝ) (hV : 0 ≤ V)
    {R : ℝ} (hR : 0 < Real.log R) (hu : Summable (uTerm D rho R))
    {ε₁ : ℝ} (hε₁ : 0 ≤ ε₁)
    (heuler : ∀ ξ : Fin m × Bool → ℝ, (∀ k, |ξ k| ≤ Real.sqrt (Real.log R)) →
      ‖(∑' d, eTerm D rho R ξ d) - (V : ℂ) ^ m *
          ∏ j : Fin m, (zParam R (ξ (j, false)) * zParam R (ξ (j, true)) /
            (zParam R (ξ (j, false)) + zParam R (ξ (j, true))))‖ ≤
        ε₁ * (V ^ m * ∏ j : Fin m,
          (‖zParam R (ξ (j, false))‖ * ‖zParam R (ξ (j, true))‖ /
            ‖zParam R (ξ (j, false)) + zParam R (ξ (j, true))‖))) :
    ‖(∫ η, fInt D rho R η ∂(muPi m)) -
        (V : ℂ) ^ m * ((Real.log R : ℂ) ^ m)⁻¹ *
          dInt (Real.sqrt (Real.log R)) ^ m‖ ≤
      ε₁ * (V ^ m * (Real.log R ^ m)⁻¹ *
        ((∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖) * (∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖)) ^ m) := by
  have hg_int : Integrable (fun η : Fin m → ℝ × ℝ =>
      (V : ℂ) ^ m * ((Real.log R : ℂ) ^ m)⁻¹ * ∏ j, gp R (η j))
      (muPi m) :=
    (Integrable.fintype_prod (μ := fun _ : Fin m => (volume : Measure ℝ).prod volume)
      (f := fun _ => gp R) fun _ => integrable_gp R).const_mul _
  have hg_eq : ∫ η, (V : ℂ) ^ m * ((Real.log R : ℂ) ^ m)⁻¹ *
      ∏ j, gp R (η j) ∂(muPi m) =
      (V : ℂ) ^ m * ((Real.log R : ℂ) ^ m)⁻¹ *
        dInt (Real.sqrt (Real.log R)) ^ m := by
    rw [integral_const_mul]
    congr 1
    rw [integral_fintype_prod_eq_pow (fun p => gp R p), Fintype.card_fin, integral_gp]
  have hb_int : Integrable (fun η : Fin m → ℝ × ℝ =>
      ε₁ * (V ^ m * (Real.log R ^ m)⁻¹) *
        ∏ j, ((‖zW (η j).1‖ * ‖chiFourier (η j).1‖) * (‖zW (η j).2‖ * ‖chiFourier (η j).2‖)))
      (muPi m) :=
    (Integrable.fintype_prod (μ := fun _ : Fin m => (volume : Measure ℝ).prod volume)
      (f := fun _ (p : ℝ × ℝ) => (‖zW p.1‖ * ‖chiFourier p.1‖) * (‖zW p.2‖ * ‖chiFourier p.2‖))
      fun _ => integrable_normW.mul_prod integrable_normW).const_mul _
  have hb_eq : ∫ η, ε₁ * (V ^ m * (Real.log R ^ m)⁻¹) *
      ∏ j, ((‖zW (η j).1‖ * ‖chiFourier (η j).1‖) * (‖zW (η j).2‖ * ‖chiFourier (η j).2‖))
        ∂(muPi m) =
      ε₁ * (V ^ m * (Real.log R ^ m)⁻¹ *
        ((∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖) * (∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖)) ^ m) := by
    rw [integral_const_mul, integral_fintype_prod_eq_pow (fun p : ℝ × ℝ =>
      (‖zW p.1‖ * ‖chiFourier p.1‖) * (‖zW p.2‖ * ‖chiFourier p.2‖)), Fintype.card_fin,
      integral_prod_mul (fun ξ => ‖zW ξ‖ * ‖chiFourier ξ‖) (fun ξ => ‖zW ξ‖ * ‖chiFourier ξ‖)]
    ring
  have hpt : ∀ η, ‖fInt D rho R η -
      (V : ℂ) ^ m * ((Real.log R : ℂ) ^ m)⁻¹ * ∏ j, gp R (η j)‖ ≤
      ε₁ * (V ^ m * (Real.log R ^ m)⁻¹) *
        ∏ j, ((‖zW (η j).1‖ * ‖chiFourier (η j).1‖) *
          (‖zW (η j).2‖ * ‖chiFourier (η j).2‖)) := by
    intro η
    by_cases hη : η ∈ boxSet m R
    · have hmem := mem_boxSet.1 hη
      have hξ : ∀ k, |xiOf η k| ≤ Real.sqrt (Real.log R) := by
        rintro ⟨j, _ | _⟩
        · rw [xiOf_false]
          exact abs_le.2 (hmem j).1
        · rw [xiOf_true]
          exact abs_le.2 (hmem j).2
      have hE := heuler (xiOf η) hξ
      simp only [xiOf_false, xiOf_true] at hE
      have hℓ : (Real.log R : ℂ) ^ m ≠ 0 := pow_ne_zero _ (by exact_mod_cast hR.ne')
      have hgp : ∀ j, gp R (η j) = (Real.log R : ℂ) * (zParam R (η j).1 * zParam R (η j).2 /
          (zParam R (η j).1 + zParam R (η j).2)) *
            (chiFourier (η j).1 * chiFourier (η j).2) := by
        intro j
        change (fBox R ×ˢ fBox R).indicator (fun q : ℝ × ℝ => kern2 q.1 q.2) (η j) = _
        rw [Set.indicator_of_mem (Set.mem_prod.2 (hmem j))]
        exact kern2_eq_zParam hR _ _
      have hprodgp : ∏ j, gp R (η j) = (Real.log R : ℂ) ^ m * ((∏ j : Fin m,
          (zParam R (η j).1 * zParam R (η j).2 / (zParam R (η j).1 + zParam R (η j).2))) *
            chiProd η) := by
        rw [Finset.prod_congr rfl fun j _ => hgp j]
        unfold chiProd
        simp only [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ,
          Fintype.card_fin]
        ring
      have hgη : (V : ℂ) ^ m * ((Real.log R : ℂ) ^ m)⁻¹ *
          ∏ j, gp R (η j) = ((V : ℂ) ^ m *
            ∏ j : Fin m, (zParam R (η j).1 * zParam R (η j).2 /
              (zParam R (η j).1 + zParam R (η j).2))) * chiProd η := by
        rw [hprodgp]
        calc _ = (V : ℂ) ^ m *
              (((Real.log R : ℂ) ^ m)⁻¹ * (Real.log R : ℂ) ^ m) *
              ((∏ j : Fin m, (zParam R (η j).1 * zParam R (η j).2 /
                (zParam R (η j).1 + zParam R (η j).2))) * chiProd η) := by ring
          _ = _ := by
              rw [inv_mul_cancel₀ hℓ, mul_one]
              ring
      rw [fInt, Set.indicator_of_mem hη, hgη, ← sub_mul, norm_mul, norm_chiProd]
      have hprod : (∏ j : Fin m, (‖zParam R (η j).1‖ * ‖zParam R (η j).2‖ /
          ‖zParam R (η j).1 + zParam R (η j).2‖)) * gNorm η ≤
          (Real.log R ^ m)⁻¹ * ∏ j, ((‖zW (η j).1‖ * ‖chiFourier (η j).1‖) *
            (‖zW (η j).2‖ * ‖chiFourier (η j).2‖)) := by
        have e : (Real.log R ^ m)⁻¹ * ∏ j, ((‖zW (η j).1‖ * ‖chiFourier (η j).1‖) *
            (‖zW (η j).2‖ * ‖chiFourier (η j).2‖)) = ∏ j : Fin m, ((Real.log R)⁻¹ *
            ((‖zW (η j).1‖ * ‖chiFourier (η j).1‖) *
              (‖zW (η j).2‖ * ‖chiFourier (η j).2‖))) := by
          rw [Finset.prod_mul_distrib (f := fun _ : Fin m => (Real.log R)⁻¹), Finset.prod_const,
            Finset.card_univ, Fintype.card_fin, inv_pow]
        rw [e, gNorm, ← Finset.prod_mul_distrib]
        refine Finset.prod_le_prod₀ (fun j _ => by positivity) fun j _ => ?_
        calc _ ≤ ((Real.log R)⁻¹ * (‖zW (η j).1‖ * ‖zW (η j).2‖)) *
              (‖chiFourier (η j).1‖ * ‖chiFourier (η j).2‖) :=
              mul_le_mul_of_nonneg_right (norm_zratio_le hR _ _) (by positivity)
          _ = _ := by ring
      calc ‖(∑' d, eTerm D rho R (xiOf η) d) - (V : ℂ) ^ m *
            ∏ j : Fin m, (zParam R (η j).1 * zParam R (η j).2 /
              (zParam R (η j).1 + zParam R (η j).2))‖ * gNorm η
          ≤ ε₁ * (V ^ m * ∏ j : Fin m,
              (‖zParam R (η j).1‖ * ‖zParam R (η j).2‖ /
                ‖zParam R (η j).1 + zParam R (η j).2‖)) * gNorm η :=
            mul_le_mul_of_nonneg_right hE (gNorm_nonneg η)
        _ = ε₁ * V ^ m * ((∏ j : Fin m,
              (‖zParam R (η j).1‖ * ‖zParam R (η j).2‖ /
                ‖zParam R (η j).1 + zParam R (η j).2‖)) * gNorm η) := by ring
        _ ≤ ε₁ * V ^ m * ((Real.log R ^ m)⁻¹ *
              ∏ j, ((‖zW (η j).1‖ * ‖chiFourier (η j).1‖) *
                (‖zW (η j).2‖ * ‖chiFourier (η j).2‖))) :=
            mul_le_mul_of_nonneg_left hprod (by positivity)
        _ = _ := by ring
    · have hmem : ¬ ∀ j, (η j).1 ∈ fBox R ∧ (η j).2 ∈ fBox R := fun h => hη (mem_boxSet.2 h)
      push Not at hmem
      obtain ⟨j, hj⟩ := hmem
      have hgj : gp R (η j) = 0 := by
        unfold gp
        exact Set.indicator_of_notMem
          (fun h => hj (Set.mem_prod.1 h).1 (Set.mem_prod.1 h).2) _
      rw [fInt, Set.indicator_of_notMem hη, Finset.prod_eq_zero (Finset.mem_univ j) hgj,
        mul_zero, sub_zero, norm_zero]
      positivity
  rw [← hg_eq, ← integral_sub (integrable_fInt D rho hrho hR hu) hg_int, ← hb_eq]
  exact norm_integral_le_of_norm_le hb_int (ae_of_all _ hpt)

/-! ### The generic main-term estimate -/

/-- The normalising factor `(V⁻¹ / (c_χ log R) · (log R)²)^m`. -/
def pf (m : ℕ) (V R : ℝ) : ℝ := (V⁻¹ / (cChi * Real.log R) * Real.log R ^ 2) ^ m

/-- The Euler-product hypothesis at level `R` with relative error `ε₁`. -/
def EulerAt {m : ℕ} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ) (V R ε₁ : ℝ) : Prop :=
  ∀ ξ : Fin m × Bool → ℝ, (∀ k, |ξ k| ≤ Real.sqrt (Real.log R)) →
    ‖(∑' d, eTerm D rho R ξ d) - (V : ℂ) ^ m *
        ∏ j : Fin m, (zParam R (ξ (j, false)) * zParam R (ξ (j, true)) /
          (zParam R (ξ (j, false)) + zParam R (ξ (j, true))))‖ ≤
      ε₁ * (V ^ m * ∏ j : Fin m,
        (‖zParam R (ξ (j, false))‖ * ‖zParam R (ξ (j, true))‖ /
          ‖zParam R (ξ (j, false)) + zParam R (ξ (j, true))‖))

/-- **The analytic half of the linear forms estimate, for an abstract divisor index**
(atlas `linear_forms_estimate`, Conlon–Fox–Zhao Eqs. (29)–(40), with the box step and the
arithmetic removed). -/
theorem main_estimate (m : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ ε₁ : ℝ, 0 < ε₁ ∧ ∀ (Vmax Ctail : ℝ) (K : ℕ), 0 ≤ Vmax → 0 ≤ Ctail →
      ∃ R₀ : ℝ, Real.exp 1 ≤ R₀ ∧ ∀ R : ℝ, R₀ ≤ R →
      ∀ {ι : Type} (D : DivData ι) (rho : (Fin m × Bool → ι) → ℝ) (V : ℝ),
        (∀ d, 0 ≤ rho d) → 0 < V → V⁻¹ ≤ Vmax →
        Summable (uTerm D rho R) → ∑' d, uTerm D rho R d ≤ Ctail * Real.log R ^ K →
        EulerAt D rho V R ε₁ →
        |pf m V R * ∑' d, gTerm D rho R d - 1| ≤ 3 * ε / 4 := by
  classical
  have hc : 0 < cChi := cChi_pos
  obtain ⟨Q, hQ⟩ : ∃ Q : ℝ, Q = cChi⁻¹ ^ m *
      ((∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖) * (∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖)) ^ m := ⟨_, rfl⟩
  have hQ0 : 0 ≤ Q := by
    rw [hQ]
    have : 0 ≤ ∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖ := integral_nonneg fun ξ => by positivity
    positivity
  obtain ⟨ε₁, hε₁⟩ : ∃ e : ℝ, e = ε / (4 * (Q + 1)) := ⟨_, rfl⟩
  have hε₁0 : 0 < ε₁ := by
    rw [hε₁]
    positivity
  have hε₁Q : ε₁ * Q ≤ ε / 4 := by
    rw [hε₁, div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  refine ⟨ε₁, hε₁0, fun Vmax Ctail K hVmax hCtail => ?_⟩
  obtain ⟨CA, hCA, htrunc⟩ := chi_truncated_fourier_approx (K + m + 1)
  obtain ⟨Ctel, hCtel⟩ : ∃ C : ℝ, C = (Fintype.card (Fin m × Bool) : ℝ) * CA *
      (Real.exp 1 + ∫ ξ, ‖chiFourier ξ‖) ^ Fintype.card (Fin m × Bool) := ⟨_, rfl⟩
  have hCtel0 : 0 ≤ Ctel := by
    rw [hCtel]
    have : 0 ≤ ∫ ξ, ‖chiFourier ξ‖ := integral_nonneg fun ξ => norm_nonneg _
    positivity
  have hlim : Tendsto (fun R : ℝ => (cChi : ℂ)⁻¹ ^ m * dInt (Real.sqrt (Real.log R)) ^ m)
      atTop (𝓝 1) := by
    have h2 := ((tendsto_dInt.comp (Real.tendsto_sqrt_atTop.comp Real.tendsto_log_atTop)).pow
      m).const_mul ((cChi : ℂ)⁻¹ ^ m)
    have hc' : (cChi : ℂ) ≠ 0 := by exact_mod_cast hc.ne'
    rw [← mul_pow, inv_mul_cancel₀ hc', one_pow] at h2
    exact h2
  obtain ⟨R₂, hR₂⟩ := Filter.eventually_atTop.1
    (hlim.eventually (Metric.closedBall_mem_nhds (1 : ℂ) (by positivity : (0 : ℝ) < ε / 4)))
  set B0 : ℝ := (Vmax * cChi⁻¹) ^ m with hB0
  have hB00 : 0 ≤ B0 := by positivity
  refine ⟨max (max (Real.exp 1) R₂) (Real.exp (4 * B0 * Ctel * Ctail / ε)),
    le_max_of_le_left (le_max_left _ _), ?_⟩
  intro R hR ι D rho V hrho hV hVmaxV hu hutsum heuler
  have hRR₂ : R₂ ≤ R := le_trans (le_max_of_le_left (le_max_right _ _)) hR
  have hRe2 : Real.exp (4 * B0 * Ctel * Ctail / ε) ≤ R := le_trans (le_max_right _ _) hR
  have hRe : Real.exp 1 ≤ R := le_trans (le_max_of_le_left (le_max_left _ _)) hR
  have hlog : 1 ≤ Real.log R := by
    rw [← Real.log_exp 1]
    exact Real.log_le_log (Real.exp_pos 1) hRe
  have hlog0 : 0 < Real.log R := by linarith
  have hV0 : 0 ≤ V := hV.le
  set Pf : ℝ := pf m V R with hPf
  have hbase : V⁻¹ / (cChi * Real.log R) * Real.log R ^ 2 = V⁻¹ * cChi⁻¹ * Real.log R := by
    field_simp
  have hPf0 : 0 ≤ Pf := by
    rw [hPf, pf, hbase]
    positivity
  have hPfle : Pf ≤ B0 * Real.log R ^ m := by
    rw [hPf, pf, hbase, hB0, ← mul_pow]
    refine pow_le_pow_left₀ (by positivity) ?_ m
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hVmaxV (by positivity))
      hlog0.le
  have hbaseR : (V⁻¹ / (cChi * Real.log R) * Real.log R ^ 2) * (V * (Real.log R)⁻¹) =
      cChi⁻¹ := by
    field_simp
  have hPfR : Pf * (V ^ m * (Real.log R ^ m)⁻¹) = cChi⁻¹ ^ m := by
    rw [hPf, pf, ← inv_pow, ← mul_pow, ← mul_pow, hbaseR]
  set T : ℂ := ∑' d, wt D rho d * ∏ k, ((D.mu (d k) : ℂ) * trF R (D.nrm (d k))) with hT
  -- truncating the Fourier integrals (Eq. (29) to (32))
  have h2 : ‖(Pf : ℂ) * ((∑' d, gTerm D rho R d : ℝ) : ℂ) - (Pf : ℂ) * T‖ ≤ ε / 4 := by
    obtain ⟨-, hB⟩ := norm_tsum_sub_tsum_le D rho hrho hRe hCA
      (fun hd => htrunc hRe hd) hu
    rw [← hCtel] at hB
    have hpowA : Real.log R ^ m * Real.log R ^ K *
        Real.log R ^ (-((K + m + 1 : ℕ) : ℝ)) = (Real.log R)⁻¹ := by
      rw [Real.rpow_neg hlog0.le, Real.rpow_natCast, ← pow_add,
        show K + m + 1 = (m + K) + 1 by ring, pow_succ]
      field_simp
    have hlogbig : 4 * B0 * Ctel * Ctail / ε ≤ Real.log R := by
      rw [← Real.log_exp (4 * B0 * Ctel * Ctail / ε)]
      exact Real.log_le_log (Real.exp_pos _) hRe2
    rw [div_le_iff₀ hε] at hlogbig
    rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_of_nonneg hPf0]
    calc Pf * ‖((∑' d, gTerm D rho R d : ℝ) : ℂ) - T‖
        ≤ (B0 * Real.log R ^ m) *
            (Ctel * Real.log R ^ (-((K + m + 1 : ℕ) : ℝ)) * (Ctail * Real.log R ^ K)) :=
          mul_le_mul hPfle (hB.trans (mul_le_mul_of_nonneg_left hutsum (by positivity)))
            (norm_nonneg _) (by positivity)
      _ = B0 * Ctel * Ctail * (Real.log R ^ m * Real.log R ^ K *
            Real.log R ^ (-((K + m + 1 : ℕ) : ℝ))) := by ring
      _ = B0 * Ctel * Ctail / Real.log R := by
          rw [hpowA]
          ring
      _ ≤ ε / 4 := by
          rw [div_le_iff₀ hlog0]
          linarith
  -- the Euler product and the frequency integral (Eqs. (33)–(40))
  have h3 : ‖(Pf : ℂ) * T - (cChi : ℂ)⁻¹ ^ m * dInt (Real.sqrt (Real.log R)) ^ m‖ ≤
      ε / 4 := by
    have hS6 := norm_integral_fInt_sub_le D rho hrho V hV0 hlog0 hu hε₁0.le heuler
    rw [← tsum_eq_integral_fInt D rho hrho hlog0 hu, ← hT] at hS6
    have hbaseC : (((V⁻¹ / (cChi * Real.log R) * Real.log R ^ 2 : ℝ)) : ℂ) *
        ((V : ℂ) * (Real.log R : ℂ)⁻¹) = (cChi : ℂ)⁻¹ := by
      rw [← Complex.ofReal_inv (Real.log R), ← Complex.ofReal_mul, ← Complex.ofReal_mul, hbaseR,
        Complex.ofReal_inv]
    have hid : (cChi : ℂ)⁻¹ ^ m * dInt (Real.sqrt (Real.log R)) ^ m = (Pf : ℂ) *
        ((V : ℂ) ^ m * ((Real.log R : ℂ) ^ m)⁻¹ * dInt (Real.sqrt (Real.log R)) ^ m) := by
      rw [← hbaseC, mul_pow, hPf, pf, Complex.ofReal_pow, mul_pow, inv_pow]
      ring
    rw [hid, ← mul_sub, norm_mul, Complex.norm_real, Real.norm_of_nonneg hPf0]
    calc Pf * _ ≤ Pf * (ε₁ * (V ^ m * (Real.log R ^ m)⁻¹ *
            ((∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖) * (∫ ξ, ‖zW ξ‖ * ‖chiFourier ξ‖)) ^ m)) :=
          mul_le_mul_of_nonneg_left hS6 hPf0
      _ = ε₁ * Q := by
          rw [hQ, ← hPfR]
          ring
      _ ≤ ε / 4 := hε₁Q
  -- the limit of the double integrals
  have h4 : ‖(cChi : ℂ)⁻¹ ^ m * dInt (Real.sqrt (Real.log R)) ^ m - 1‖ ≤ ε / 4 := by
    have := hR₂ R hRR₂
    rwa [dist_eq_norm] at this
  have h1 : |Pf * ∑' d, gTerm D rho R d - 1| =
      ‖(Pf : ℂ) * ((∑' d, gTerm D rho R d : ℝ) : ℂ) - 1‖ := by
    rw [← Complex.ofReal_mul, ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real,
      Real.norm_eq_abs]
  rw [h1]
  calc ‖(Pf : ℂ) * ((∑' d, gTerm D rho R d : ℝ) : ℂ) - 1‖
      ≤ ‖(Pf : ℂ) * ((∑' d, gTerm D rho R d : ℝ) : ℂ) - (Pf : ℂ) * T‖ +
        (‖(Pf : ℂ) * T - (cChi : ℂ)⁻¹ ^ m * dInt (Real.sqrt (Real.log R)) ^ m‖ +
          ‖(cChi : ℂ)⁻¹ ^ m * dInt (Real.sqrt (Real.log R)) ^ m - 1‖) :=
        (norm_sub_le_norm_sub_add_norm_sub _ _ _).trans (add_le_add le_rfl
          (norm_sub_le_norm_sub_add_norm_sub _ _ _))
    _ ≤ ε / 4 + (ε / 4 + ε / 4) := by gcongr
    _ = 3 * ε / 4 := by ring

/-! ### Box averages of periodic functions (atlas `EulerProductEstimate`, private there) -/

theorem sum_range_shift_period (D : ℕ) (h : ℤ → ℝ) (hper : ∀ x, h (x + D) = h x) (c : ℤ) :
    ∑ i ∈ range D, h (c + i) = ∑ i ∈ range D, h i := by
  have step : ∀ c : ℤ, ∑ i ∈ range D, h (c + 1 + i) = ∑ i ∈ range D, h (c + i) := by
    intro c
    cases D with
    | zero => simp
    | succ n =>
      rw [Finset.sum_range_succ, Finset.sum_range_succ']
      have h1 : h (c + 1 + (n : ℕ)) = h (c + ((0 : ℕ) : ℤ)) := by
        rw [← hper (c + ((0:ℕ):ℤ))]; congr 1; push_cast; ring
      rw [h1]; congr 1
      refine Finset.sum_congr rfl fun i _ => ?_
      congr 1; push_cast; ring
  induction c using Int.induction_on with
  | zero => simp
  | succ k ih => rw [step, ih]
  | pred k ih => rw [← ih, ← step]; congr 1; ext i; congr 1; ring

theorem abs_sum_range_sub_le (D : ℕ) (hD : 0 < D) (h : ℤ → ℝ) (h0 : ∀ x, 0 ≤ h x)
    (h1 : ∀ x, h x ≤ 1) (hper : ∀ x, h (x + D) = h x) (a : ℤ) (S : ℕ) :
    |∑ i ∈ range S, h (a + i) - (S : ℝ) / D * ∑ i ∈ range D, h i| ≤ D := by
  have hDpos : (0 : ℝ) < D := by exact_mod_cast hD
  have hA0 : 0 ≤ ∑ i ∈ range D, h i := Finset.sum_nonneg fun i _ => h0 _
  have hA1 : ∑ i ∈ range D, h i ≤ D := by
    calc ∑ i ∈ range D, h i ≤ ∑ i ∈ range D, (1 : ℝ) := Finset.sum_le_sum fun i _ => h1 _
      _ = D := by simp
  induction S using Nat.strong_induction_on with
  | _ S ih =>
    by_cases hS : S < D
    · have hs0 : 0 ≤ ∑ i ∈ range S, h (a + i) := Finset.sum_nonneg fun i _ => h0 _
      have hs1 : ∑ i ∈ range S, h (a + i) ≤ S := by
        calc ∑ i ∈ range S, h (a + i) ≤ ∑ i ∈ range S, (1 : ℝ) := Finset.sum_le_sum fun i _ => h1 _
          _ = S := by simp
      have hq0 : 0 ≤ (S : ℝ) / D * ∑ i ∈ range D, h i := by positivity
      have hq1 : (S : ℝ) / D * ∑ i ∈ range D, h i ≤ S := by
        calc (S : ℝ) / D * ∑ i ∈ range D, h i ≤ (S : ℝ) / D * D := by gcongr
          _ = S := by field_simp
      have hSD : (S : ℝ) ≤ D := by exact_mod_cast hS.le
      rw [abs_le]; constructor <;> linarith
    · rw [not_lt] at hS
      obtain ⟨S', rfl⟩ : ∃ S', S = D + S' := ⟨S - D, by omega⟩
      have hlt : S' < D + S' := by omega
      have key := ih S' hlt
      rw [Finset.sum_range_add, sum_range_shift_period D h hper a]
      have hshift : ∑ x ∈ range S', h (a + ((D + x : ℕ) : ℤ)) = ∑ x ∈ range S', h (a + x) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [← hper (a + i)]; congr 1; push_cast; ring
      rw [hshift]
      have : (((D + S' : ℕ) : ℝ) / D) * ∑ i ∈ range D, h i
          = ∑ i ∈ range D, h i + (S' : ℝ) / D * ∑ i ∈ range D, h i := by
        push_cast; field_simp
      rw [this]
      convert key using 2
      ring

theorem sum_Ico_eq_sum_range_int (f : ℤ → ℝ) (a : ℤ) (S : ℕ) :
    ∑ x ∈ Ico a (a + S), f x = ∑ i ∈ range S, f (a + i) := by
  have : Ico a (a + S) = (range S).image (fun i : ℕ => a + i) := by
    ext x; simp only [mem_Ico, mem_image, mem_range]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨(x - a).toNat, by omega, by omega⟩
    · rintro ⟨i, hi, rfl⟩; omega
  rw [this, Finset.sum_image]
  intro i _ j _ hij; simpa using hij

theorem sum_piFinset_succ {t : ℕ} {β : Type*} (s : Fin (t + 1) → Finset β)
    (f : (Fin (t + 1) → β) → ℝ) :
    ∑ x ∈ Fintype.piFinset s, f x =
      ∑ x₀ ∈ s 0, ∑ x' ∈ Fintype.piFinset (fun i : Fin t => s i.succ), f (Fin.cons x₀ x') := by
  rw [← Finset.sum_product']
  refine Finset.sum_nbij' (fun x => (x 0, Fin.tail x)) (fun p => Fin.cons p.1 p.2) ?_ ?_ ?_ ?_ ?_
  · intro x hx
    simp only [Fintype.mem_piFinset, mem_product] at hx ⊢
    exact ⟨hx 0, fun i => hx i.succ⟩
  · intro p hp
    simp only [Fintype.mem_piFinset, mem_product] at hp ⊢
    intro i
    refine Fin.cases ?_ (fun i => ?_) i
    · simpa using hp.1
    · simpa using hp.2 i
  · intro x _; simp
  · intro p _; simp
  · intro x _; simp

theorem cons_cast {t D : ℕ} (y₀ : Fin D) (y' : Fin t → Fin D) :
    (fun r => (((Fin.cons y₀ y' : Fin (t + 1) → Fin D) r : ℕ) : ℤ)) =
      Fin.cons ((y₀ : ℕ) : ℤ) (fun r => ((y' r : ℕ) : ℤ)) := by
  funext r; refine Fin.cases ?_ (fun i => ?_) r <;> simp

/-- **Box average of a periodic function** (atlas `box_avg`). -/
theorem box_avg (D : ℕ) (hD : 0 < D) : ∀ (t : ℕ) (f : (Fin t → ℤ) → ℝ), (∀ x, 0 ≤ f x) →
    (∀ x, f x ≤ 1) → (∀ x y, (∀ r, x r ≡ y r [ZMOD D]) → f x = f y) →
    ∀ (a : Fin t → ℤ) (S : Fin t → ℕ), (∀ r, 1 ≤ S r) →
    |(∑ x ∈ Fintype.piFinset (fun r => Ico (a r) (a r + S r)), f x) / ∏ r, (S r : ℝ)
      - (∑ y : Fin t → Fin D, f (fun r => ((y r : ℕ) : ℤ))) / (D : ℝ) ^ t| ≤
        ∑ r, (D : ℝ) / S r := by
  have hDpos : (0 : ℝ) < D := by exact_mod_cast hD
  intro t
  induction t with
  | zero =>
    intro f _ _ hper a S _
    have : ∀ x y : Fin 0 → ℤ, f x = f y := fun x y => by congr 1; funext r; exact r.elim0
    simp [this _ (fun r => r.elim0)]
  | succ t ih =>
    intro f hf0 hf1 hper a S hS
    set E' : ℝ := ∑ r : Fin t, (D : ℝ) / S r.succ with hE'
    set g : ℤ → ℝ := fun x₀ => (∑ y' : Fin t → Fin D, f (Fin.cons x₀ (fun r => ((y' r : ℕ) : ℤ))))
        / (D : ℝ) ^ t
      with hg
    have hS0 : (1 : ℝ) ≤ S 0 := by exact_mod_cast hS 0
    have hprodS' : 0 < ∏ r : Fin t, (S r.succ : ℝ) :=
      Finset.prod_pos fun r _ => by have := hS r.succ; positivity
    have hinner : ∀ x₀ : ℤ,
        |(∑ x' ∈ Fintype.piFinset (fun r : Fin t => Ico (a r.succ) (a r.succ + S r.succ)),
            f (Fin.cons x₀ x')) / ∏ r : Fin t, (S r.succ : ℝ) - g x₀| ≤ E' := by
      intro x₀
      have := ih (fun x' => f (Fin.cons x₀ x')) (fun x' => hf0 _) (fun x' => hf1 _)
        (fun x y hxy => hper _ _ (fun r => by
          refine Fin.cases ?_ (fun i => ?_) r
          · simp
          · simpa using hxy i)) (fun r => a r.succ) (fun r => S r.succ) (fun r => hS r.succ)
      simpa [hg, hE'] using this
    have hg0 : ∀ x, 0 ≤ g x := fun x => div_nonneg (Finset.sum_nonneg fun _ _ => hf0 _)
        (by positivity)
    have hg1 : ∀ x, g x ≤ 1 := by
      intro x
      rw [hg, div_le_one (by positivity)]
      calc ∑ y' : Fin t → Fin D, f (Fin.cons x (fun r => ((y' r : ℕ) : ℤ)))
          ≤ ∑ y' : Fin t → Fin D, (1 : ℝ) := Finset.sum_le_sum fun _ _ => hf1 _
        _ = (D : ℝ) ^ t := by simp
    have hgper : ∀ x, g (x + D) = g x := by
      intro x; simp only [hg]; congr 1
      refine Finset.sum_congr rfl fun y' _ => hper _ _ (fun r => ?_)
      refine Fin.cases ?_ (fun i => ?_) r
      · simp [Int.ModEq]
      · simp
    have h1d := abs_sum_range_sub_le D hD g hg0 hg1 hgper (a 0) (S 0)
    have hfull : (∑ y : Fin (t + 1) → Fin D, f (fun r => ((y r : ℕ) : ℤ))) / (D : ℝ) ^ (t + 1)
        = (1 / (D : ℝ)) * ∑ i ∈ range D, g i := by
      have e1 : (∑ y : Fin (t + 1) → Fin D, f (fun r => ((y r : ℕ) : ℤ))) =
          ∑ y₀ : Fin D, ∑ y' : Fin t → Fin D, f
              (Fin.cons ((y₀ : ℕ) : ℤ) (fun r => ((y' r : ℕ) : ℤ))) := by
        rw [← Fintype.piFinset_univ, sum_piFinset_succ]
        simp only [Fintype.piFinset_univ]
        refine Finset.sum_congr rfl fun y₀ _ => Finset.sum_congr rfl fun y' _ => ?_
        rw [cons_cast]
      rw [e1, ← Fin.sum_univ_eq_sum_range (fun i => g i), Finset.mul_sum, Finset.sum_div]
      refine Finset.sum_congr rfl fun y₀ _ => ?_
      simp only [hg]; rw [pow_succ]; field_simp
    have hsplit : (∑ x ∈ Fintype.piFinset (fun r => Ico (a r) (a r + S r)), f x) / ∏ r, (S r : ℝ)
        = (1 / (S 0 : ℝ)) * ∑ i ∈ range (S 0), ((∑ x' ∈ Fintype.piFinset
            (fun r : Fin t => Ico (a r.succ) (a r.succ + S r.succ)), f (Fin.cons (a 0 + i) x')) /
              ∏ r : Fin t, (S r.succ : ℝ)) := by
      rw [sum_piFinset_succ, Fin.prod_univ_succ]
      rw [sum_Ico_eq_sum_range_int (fun x₀ => ∑ x' ∈ Fintype.piFinset
            (fun r : Fin t => Ico (a r.succ) (a r.succ + S r.succ)), f (Fin.cons x₀ x')),
        ← Finset.sum_div]
      field_simp
    rw [hsplit, hfull, Fin.sum_univ_succ]
    have hA : |(1 / (S 0 : ℝ)) * ∑ i ∈ range (S 0), ((∑ x' ∈ Fintype.piFinset
            (fun r : Fin t => Ico (a r.succ) (a r.succ + S r.succ)), f (Fin.cons (a 0 + i) x')) /
              ∏ r : Fin t, (S r.succ : ℝ)) - (1 / (S 0 : ℝ)) * ∑ i ∈ range (S 0), g (a 0 + i)| ≤
                  E' := by
      rw [← mul_sub, ← Finset.sum_sub_distrib, abs_mul, abs_of_pos (by positivity)]
      calc 1 / (S 0 : ℝ) * |∑ i ∈ range (S 0), _| ≤ 1 / (S 0 : ℝ) * ∑ i ∈ range (S 0), E' := by
            gcongr
            exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => hinner _)
        _ = E' := by simp; field_simp
    have hB : |(1 / (S 0 : ℝ)) * ∑ i ∈ range (S 0), g (a 0 + i) -
        (1 / (D : ℝ)) * ∑ i ∈ range D, g i|
        ≤ (D : ℝ) / S 0 := by
      have : (1 / (S 0 : ℝ)) * ∑ i ∈ range (S 0), g (a 0 + i) - (1 / (D : ℝ)) * ∑ i ∈ range D, g i
          = (1 / (S 0 : ℝ)) *
              (∑ i ∈ range (S 0), g (a 0 + i) - (S 0 : ℝ) / D * ∑ i ∈ range D, g i) := by
        field_simp
      rw [this, abs_mul, abs_of_pos (by positivity), div_eq_mul_one_div (D : ℝ), mul_comm (D : ℝ)]
      gcongr
    calc _ ≤ |(1 / (S 0 : ℝ)) * ∑ i ∈ range (S 0), ((∑ x' ∈ Fintype.piFinset
            (fun r : Fin t => Ico (a r.succ) (a r.succ + S r.succ)), f (Fin.cons (a 0 + i) x')) /
              ∏ r : Fin t, (S r.succ : ℝ)) - (1 / (S 0 : ℝ)) * ∑ i ∈ range (S 0), g (a 0 + i)|
          + |(1 / (S 0 : ℝ)) * ∑ i ∈ range (S 0), g (a 0 + i) -
            (1 / (D : ℝ)) * ∑ i ∈ range D, g i| :=
          abs_sub_le _ _ _
      _ ≤ E' + (D : ℝ) / S 0 := add_le_add hA hB
      _ = _ := by rw [hE']; ring

end GenGY
end R9A
end H10NumberFields
