import ParabolicApproximation
import Mathlib.Analysis.Fourier.AddCircle

/-! Uniform sampling of continuous observables along the parabolic torus phase. -/

open Filter Set MeasureTheory
open scoped BigOperators Topology

namespace Manin.ParabolicFourier

open Manin.FourierInfrastructure
open Manin.UniformQuadraticWeyl

local instance : Fact (0 < (1 : ℝ)) := ⟨by norm_num⟩

noncomputable def sampling (θ : Torus) (n : ℕ) (x v : Torus) (g : C(Torus, ℂ)) : ℂ :=
  mean n (fun i => g (phase θ x v i.val))

noncomputable def haarAverage (g : C(Torus, ℂ)) : ℂ :=
  ∫ z, g z ∂AddCircle.haarAddCircle

private theorem int_mon (k : ℤ) (hk : k ≠ 0) :
    haarAverage (@fourier 1 k) = 0 := by
  exact integral_eq_zero_of_add_right_eq_neg (μ := AddCircle.haarAddCircle)
    (fourier_add_half_inv_index hk (by norm_num : 0 < (1 : ℝ)))

private theorem fourier_char (k : ℤ) (z : Torus) :
    (@fourier 1 k) z = charExp (k • z) := by
  rw [fourier_apply]
  induction (k • z) using QuotientAddGroup.induction_on with
  | _ y =>
    rw [charExp_mk, ← fourier_one, fourier_coe_apply]
    push_cast
    ring_nf

private theorem sampling_character (θ : Torus) (n : ℕ) (x v : Torus) (k : ℤ) :
    sampling θ n x v (@fourier 1 k) =
      charExp (k • v) * meanRange (k • θ) (k • x) n := by
  unfold sampling meanRange mean
  simp only [fourier_char]
  rw [mul_left_comm]
  congr 1
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [← charExp_add]
  congr 1
  unfold phase quadratic
  simp only [← natCast_zsmul, Int.natCast_pow]
  module

private theorem sampling_add (θ : Torus) (n : ℕ) (x v : Torus) (g h : C(Torus, ℂ)) :
    sampling θ n x v (g + h) = sampling θ n x v g + sampling θ n x v h := by
  simp [sampling, mean, Finset.sum_add_distrib, mul_add]

private theorem sampling_smul (θ : Torus) (n : ℕ) (x v : Torus) (c : ℂ) (g : C(Torus, ℂ)) :
    sampling θ n x v (c • g) = c • sampling θ n x v g := by
  simp only [sampling, mean, ContinuousMap.coe_smul, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]
  ring

private theorem haar_add (g h : C(Torus, ℂ)) :
    haarAverage (g+h) = haarAverage g + haarAverage h :=
  integral_add (g.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (h.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))

private theorem haar_smul (c : ℂ) (g : C(Torus, ℂ)) :
    haarAverage (c • g) = c • haarAverage g := by
  exact integral_smul c (fun x => g x)

private theorem sampling_le (θ : Torus) {n : ℕ} (hn : n ≠ 0) (x v : Torus)
    (g : C(Torus, ℂ)) : ‖sampling θ n x v g‖ ≤ ‖g‖ := by
  unfold sampling mean
  rw [norm_mul, norm_inv, Complex.norm_natCast]
  calc
    _ ≤ (n : ℝ)⁻¹ * ∑ i : Fin n, ‖g‖ := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact (norm_sum_le _ _).trans (Finset.sum_le_sum fun _ _ =>
        ContinuousMap.norm_coe_le_norm _ _)
    _ = _ := by
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      rw [← mul_assoc, inv_mul_cancel₀ (Nat.cast_ne_zero.mpr hn), one_mul]

private theorem haar_le (g : C(Torus, ℂ)) : ‖haarAverage g‖ ≤ ‖g‖ := by
  simpa [haarAverage, Measure.real] using
    norm_integral_le_of_norm_le_const (μ := (AddCircle.haarAddCircle : Measure Torus))
      (Filter.Eventually.of_forall (fun x => ContinuousMap.norm_coe_le_norm g x))

/-- For a continuous torus observable the empirical average of the parabolic
phase converges to normalized Haar integration uniformly in both marks. -/
theorem uniform_continuous_sampling (θ : ℝ) (hθ : Irrational θ) (g : C(Torus, ℂ)) :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ x v : Torus,
      ‖sampling (θ : Torus) n x v g - haarAverage g‖ < ε := by
  let P (h : C(Torus, ℂ)) : Prop :=
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ x v : Torus,
      ‖sampling (θ : Torus) n x v h - haarAverage h‖ < ε
  have hspan (h : C(Torus, ℂ))
      (hh : h ∈ Submodule.span ℂ (Set.range (@fourier 1))) : P h := by
    induction hh using Submodule.span_induction with
    | mem h hh =>
      obtain ⟨k, rfl⟩ := hh
      intro ε hε
      by_cases hk : k = 0
      · subst k
        refine ⟨1, fun n hn x v => ?_⟩
        have hc : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
        simp [sampling, mean, haarAverage, hc, hε]
      · obtain ⟨N, hN⟩ := uniform_range ((k : ℝ)*θ)
          (irrational_intCast_mul_iff.mpr ⟨hk,hθ⟩) ε hε
        refine ⟨N, fun n hn x v => ?_⟩
        have hc : (((k : ℝ)*θ : ℝ) : Torus) = k • (θ : Torus) := by
          rw [← AddCircle.coe_zsmul, zsmul_eq_mul]
        rw [sampling_character, int_mon k hk, sub_zero, norm_mul, norm_charExp, one_mul, ← hc]
        exact hN n hn (k • x)
    | zero =>
      exact fun ε hε => ⟨0, fun _ _ _ _ => by simpa [sampling, mean, haarAverage] using hε⟩
    | add g h _ _ hg hh =>
      intro ε hε
      obtain ⟨N, hN⟩ := hg (ε/2) (by positivity)
      obtain ⟨M, hM⟩ := hh (ε/2) (by positivity)
      refine ⟨max N M, fun n hn x v => ?_⟩
      rw [sampling_add, haar_add, add_sub_add_comm]
      have hgε := hN n ((le_max_left _ _).trans hn) x v
      have hhε := hM n ((le_max_right _ _).trans hn) x v
      exact (norm_add_le _ _).trans_lt (by linarith)
    | smul c h _ hh =>
      intro ε hε
      obtain ⟨N, hN⟩ := hh (ε/(‖c‖+1)) (by positivity)
      refine ⟨N, fun n hn x v => ?_⟩
      rw [sampling_smul, haar_smul, ← smul_sub, norm_smul]
      have hpos : 0 < ‖c‖+1 := by positivity
      have ht := (lt_div_iff₀ hpos).mp (hN n hn x v)
      nlinarith [norm_nonneg (sampling (θ : Torus) n x v h - haarAverage h)]
  intro ε hε
  have hdense : Dense (Submodule.span ℂ (Set.range (@fourier 1)) : Set C(Torus, ℂ)) :=
    fun y => by
      change y ∈ (Submodule.span ℂ (Set.range (@fourier 1))).topologicalClosure
      rw [span_fourier_closure_eq_top]
      trivial
  obtain ⟨h, hh, hhg⟩ := Metric.mem_closure_iff.mp (hdense g) (ε/3) (by positivity)
  have hdist : ‖g-h‖ < ε/3 := by simpa [dist_eq_norm, dist_comm] using hhg
  obtain ⟨N,hN⟩ := hspan h hh (ε/3) (by positivity)
  refine ⟨max 1 N, fun n hn x v => ?_⟩
  have hn0 : n ≠ 0 := by omega
  have hs : sampling (θ : Torus) n x v g =
      sampling (θ : Torus) n x v (g-h) + sampling (θ : Torus) n x v h := by
    rw [← sampling_add, sub_add_cancel]
  have hi : haarAverage g = haarAverage (g-h) + haarAverage h := by
    rw [← haar_add, sub_add_cancel]
  rw [hs,hi,add_sub_add_comm]
  exact (norm_add_le _ _).trans_lt (by
    have ha := (norm_sub_le _ _).trans
      (add_le_add (sampling_le (θ : Torus) hn0 x v (g-h)) (haar_le (g-h)))
    linarith [hN n ((le_max_right _ _).trans hn) x v])


/-- A continuous majorant for the absolute approximation error suffices
for the sampled error bound in Fourier word separation. -/
theorem sample_error_of_continuous_majorant (θ : ℝ) (hθ : Irrational θ)
    (S : Finset ℤ) (c : ℤ → ℂ) (g : C(Torus, ℂ))
    (hdom : ∀ z, ‖sign (codingBit z) - trigPoly S c z‖ ≤ (g z).re)
    (hint : (haarAverage g).re ≤ (14 : ℝ) / 100) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x v : Torus,
      meanSampleError (θ : Torus) n S c x v ≤ 15 / 100 := by
  obtain ⟨N,hN⟩ := uniform_continuous_sampling θ hθ g (1/100) (by norm_num)
  refine ⟨N, fun n hn x v => ?_⟩
  have hbound : meanSampleError (θ : Torus) n S c x v ≤
      (sampling (θ : Torus) n x v g).re := by
    calc
      _ ≤ (n : ℝ)⁻¹ * ∑ i : Fin n, (g (phase (θ : Torus) x v i.val)).re := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        exact Finset.sum_le_sum (fun i _ => hdom (phase (θ : Torus) x v i.val))
      _ = _ := by simp [sampling, mean, ← Complex.ofReal_natCast, ← Complex.ofReal_inv,
        Complex.re_sum, Complex.mul_re]
  have herr :=
    (Complex.re_le_norm (sampling (θ : Torus) n x v g - haarAverage g)).trans_lt (hN n hn x v)
  rw [Complex.sub_re] at herr
  linarith


/-- A fixed polynomial and its continuous error envelope give the exact
uniform same-word separation used in the cubic lower bound. -/
theorem eventual_word_separation_of_continuous_majorant (θ : ℝ) (hθ : Irrational θ)
    (S : Finset ℤ) (c : ℤ → ℂ) (g : C(Torus, ℂ)) (h1 : 1 ∈ S)
    (hc0 : (55 : ℝ) / 100 ≤ ‖c 1‖) (hc1 : ‖c 1‖ ≤ 1)
    (hdom : ∀ z, ‖sign (codingBit z) - trigPoly S c z‖ ≤ (g z).re)
    (hint : (haarAverage g).re ≤ (14 : ℝ) / 100) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x v x' v' : Torus,
      word (θ : Torus) n x v = word (θ : Torus) n x' v' → dist x x' < (10 : ℝ) / n :=
  eventual_separation_of_sample_approximation θ hθ S c h1 hc0 hc1
    (sample_error_of_continuous_majorant θ hθ S c g hdom hint)

end Manin.ParabolicFourier
