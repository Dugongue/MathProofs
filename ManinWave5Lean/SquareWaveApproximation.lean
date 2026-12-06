import ContinuousSampling
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! Finite Fourier approximation and the constants for half-circle coding. -/

open Set MeasureTheory
open scoped BigOperators Topology

namespace Manin.SquareWave

open Manin.FourierInfrastructure Manin.ParabolicFourier

local instance : Fact (0 < (1 : ℝ)) := ⟨by norm_num⟩

noncomputable def squareSign (z : Torus) : ℂ := sign (codingBit z)

noncomputable def firstCoefficient (f : Torus → ℂ) : ℂ :=
  ∫ z, charExp (-z) * f z ∂AddCircle.haarAddCircle

private theorem fourier_as_char (k : ℤ) (z : Torus) :
    (@fourier 1 k) z = charExp (k • z) := by
  rw [fourier_apply]
  induction (k • z) using QuotientAddGroup.induction_on with
  | _ y =>
    rw [charExp_mk, ← fourier_one, fourier_coe_apply]
    push_cast
    ring_nf

private theorem trig_approx (g : C(Torus, ℂ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (S : Finset ℤ) (c : ℤ → ℂ) (P : C(Torus, ℂ)), 1 ∈ S ∧
      (∀ z, P z = trigPoly S c z) ∧ ∀ z, ‖g z-P z‖ ≤ ε := by
  classical
  have hdense : Dense (Submodule.span ℂ (Set.range (@fourier 1)) : Set C(Torus, ℂ)) :=
    fun y => by
      change y ∈ (Submodule.span ℂ (Set.range (@fourier 1))).topologicalClosure
      rw [span_fourier_closure_eq_top]
      trivial
  obtain ⟨P, hP, hclose⟩ := Metric.mem_closure_iff.mp (hdense g) ε hε
  obtain ⟨c, hc⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp hP
  refine ⟨insert 1 c.support, c, P, Finset.mem_insert_self _ _, ?_, ?_⟩
  · intro z
    rw [← hc]
    simp only [Finsupp.sum, ContinuousMap.sum_apply, ContinuousMap.coe_smul, Pi.smul_apply,
      smul_eq_mul, fourier_as_char, trigPoly]
    apply Finset.sum_subset (Finset.subset_insert _ _)
    intro k _ hk
    rw [Finsupp.notMem_support_iff.mp hk, zero_mul]
  · intro z
    have hnorm : ‖g-P‖ < ε := by simpa [dist_eq_norm, dist_comm] using hclose
    exact (ContinuousMap.norm_coe_le_norm (g-P) z).trans hnorm.le

private theorem coeff_character (k : ℤ) :
    firstCoefficient (fun z => charExp (k • z)) = if k = 1 then 1 else 0 := by
  classical
  have heq : (fun z : Torus => charExp (-z) * charExp (k • z)) =
      ((@fourier 1 (k-1)) : Torus → ℂ) := by
    funext z
    rw [← charExp_add, fourier_as_char]
    congr 1
    rw [sub_zsmul, one_zsmul, add_comm]
  rw [firstCoefficient, heq]
  by_cases hk : k = 1
  · subst k
    rw [sub_self]
    have hf : ((@fourier 1 0) : Torus → ℂ) = fun _ => 1 :=
      funext fun _ => fourier_zero
    rw [hf]
    simp
  · rw [if_neg hk]
    exact integral_eq_zero_of_add_right_eq_neg (μ := AddCircle.haarAddCircle)
      (fourier_add_half_inv_index (sub_ne_zero.mpr hk) (by norm_num : 0 < (1 : ℝ)))

private theorem continuous_char (k : ℤ) :
    Continuous (fun z : Torus => charExp (k • z)) := by
  simpa only [← fourier_as_char] using (@fourier 1 k).continuous

private theorem continuous_antichar : Continuous (fun z : Torus => charExp (-z)) := by
  simpa only [neg_one_zsmul] using continuous_char (-1)

set_option maxHeartbeats 800000 in
private theorem coeff_trig (S : Finset ℤ) (c : ℤ → ℂ) (h1 : 1 ∈ S) :
    firstCoefficient (trigPoly S c) = c 1 := by
  classical
  unfold firstCoefficient trigPoly
  simp_rw [Finset.mul_sum, mul_left_comm (charExp (-_)) (c _)]
  rw [integral_finsetSum]
  · simp_rw [integral_const_mul]
    change (∑ r ∈ S, c r * firstCoefficient (fun z => charExp (r • z))) = _
    simp_rw [coeff_character, mul_ite, mul_one, mul_zero]
    simp [h1]
  · intro r hr
    have hc : Continuous (fun z : Torus => c r * (charExp (-z) * charExp (r • z))) :=
      continuous_const.mul (continuous_antichar.mul (continuous_char r))
    exact hc.integrable_of_hasCompactSupport (μ := AddCircle.haarAddCircle)
      (HasCompactSupport.of_compactSpace _)

private theorem coeff_error (f p : Torus → ℂ) (g : C(Torus, ℂ))
    (hf : Integrable f AddCircle.haarAddCircle)
    (hp : Integrable p AddCircle.haarAddCircle)
    (hdom : ∀ z, ‖f z-p z‖ ≤ (g z).re) :
    ‖firstCoefficient f-firstCoefficient p‖ ≤ (haarAverage g).re := by
  have hchar := continuous_antichar.aestronglyMeasurable
    (μ := (AddCircle.haarAddCircle : Measure Torus))
  have hc : ∀ᶠ z : Torus in ae AddCircle.haarAddCircle, ‖charExp (-z)‖ ≤ (1 : ℝ) :=
    Filter.Eventually.of_forall fun z => (norm_charExp (-z)).le
  have hfi := hf.bdd_mul hchar hc
  have hpi := hp.bdd_mul hchar hc
  have hg := g.continuous.integrable_of_hasCompactSupport
    (μ := (AddCircle.haarAddCircle : Measure Torus)) (HasCompactSupport.of_compactSpace _)
  rw [firstCoefficient, firstCoefficient, ← integral_sub hfi hpi, haarAverage]
  have hre : (∫ z, (g z).re ∂(AddCircle.haarAddCircle : Measure Torus)) =
      (∫ z, g z ∂(AddCircle.haarAddCircle : Measure Torus)).re := integral_re hg
  rw [← hre]
  apply norm_integral_le_of_norm_le hg.re
  exact Filter.Eventually.of_forall fun z => by
    rw [← mul_sub, norm_mul, norm_charExp, one_mul]
    exact hdom z

/-- An envelope of mass at most 0.07 and the first square-wave coefficient
give the exact finite approximation required by the separation argument. -/
theorem exists_finite_square_wave_approximation
    (hw : Integrable squareSign AddCircle.haarAddCircle)
    (hcl : (63 : ℝ)/100 ≤ ‖firstCoefficient squareSign‖)
    (hcu : ‖firstCoefficient squareSign‖ ≤ (90 : ℝ)/100)
    (g h : C(Torus, ℂ))
    (hg : ∀ z, ‖squareSign z-g z‖ ≤ (h z).re)
    (hh : (haarAverage h).re ≤ (7 : ℝ)/100) :
    ∃ (S : Finset ℤ) (c : ℤ → ℂ) (G : C(Torus, ℂ)), 1 ∈ S ∧
      (55 : ℝ)/100 ≤ ‖c 1‖ ∧ ‖c 1‖ ≤ 1 ∧
      (∀ z, ‖squareSign z-trigPoly S c z‖ ≤ (G z).re) ∧
      (haarAverage G).re ≤ (8 : ℝ)/100 := by
  obtain ⟨S,c,P,h1,hP,herr⟩ := trig_approx g (ε := 1/100) (by norm_num)
  let G := h + ContinuousMap.const Torus ((1/100 : ℝ) : ℂ)
  have hdom (z : Torus) : ‖squareSign z-trigPoly S c z‖ ≤ (G z).re := by
    rw [← hP]
    have ht : squareSign z-P z = (squareSign z-g z)+(g z-P z) := by ring
    rw [ht]
    refine (norm_add_le _ _).trans ?_
    have e := hg z
    have j := herr z
    change _ ≤ (h z + ((1/100 : ℝ) : ℂ)).re
    simp only [Complex.add_re,Complex.ofReal_re]
    linarith
  have hm : (haarAverage G).re ≤ (8 : ℝ)/100 := by
    unfold G haarAverage
    rw [ContinuousMap.coe_add, Pi.add_def, integral_add]
    · simp
      dsimp [haarAverage] at hh
      linarith
    · exact h.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    · exact integrable_const _
  have hp : Integrable (trigPoly S c) AddCircle.haarAddCircle := by
    have heq : trigPoly S c = (P : Torus → ℂ) := funext fun z => (hP z).symm
    rw [heq]
    exact P.continuous.integrable_of_hasCompactSupport
      (μ := (AddCircle.haarAddCircle : Measure Torus)) (HasCompactSupport.of_compactSpace _)
  have hc := coeff_error squareSign (trigPoly S c) G hw hp hdom
  rw [coeff_trig S c h1] at hc
  have h1lo : ‖firstCoefficient squareSign‖ ≤ ‖firstCoefficient squareSign-c 1‖+‖c 1‖ :=
    by simpa only [add_comm] using norm_le_insert' (firstCoefficient squareSign) (c 1)
  have h1hi : ‖c 1‖ ≤ ‖firstCoefficient squareSign-c 1‖+‖firstCoefficient squareSign‖ := by
    simpa [norm_sub_rev, add_comm] using norm_le_insert' (c 1) (firstCoefficient squareSign)
  exact ⟨S,c,G,h1,by linarith,by linarith,hdom,hm⟩

end Manin.SquareWave
