import ParabolicOffDiagonal
import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.Topology.Homeomorph.Lemmas

namespace Manin.ParabolicOrbit

open Manin.ParabolicFourier Manin.FourierInfrastructure Manin.UniformQuadraticWeyl
open UnitAddTorus MeasureTheory Set
open scoped BigOperators Topology

abbrev TwoTorus := UnitAddTorus (Fin 2)

local instance : IsProbabilityMeasure (volume : Measure UnitAddCircle) := by
  have h : (volume : Measure UnitAddCircle) = AddCircle.haarAddCircle := by
    simpa using (AddCircle.volume_eq_smul_haarAddCircle (T := (1 : ℝ)))
  rw [h]
  exact inferInstanceAs (IsProbabilityMeasure (AddCircle.haarAddCircle (T := (1 : ℝ))))


def orbit (θ : UnitAddCircle) (k : ℕ) : TwoTorus := ![2 • (k • θ), k^2 • θ]

noncomputable def orbitMean (θ : UnitAddCircle) (n : ℕ) (f : C(TwoTorus, ℂ)) : ℂ :=
  mean n (fun i => f (orbit θ i.val))

noncomputable def orbitHaar (f : C(TwoTorus, ℂ)) : ℂ :=
  ∫ z, f z

private theorem fourier_char (k : ℤ) (z : UnitAddCircle) :
    (@fourier 1 k) z = charExp (k • z) := by
  rw [fourier_apply]
  induction (k • z) using QuotientAddGroup.induction_on with
  | _ y =>
    rw [charExp_mk, ← fourier_one, fourier_coe_apply]
    push_cast
    ring_nf

private theorem orbitMean_character (θ : UnitAddCircle) (n : ℕ) (m : Fin 2 → ℤ) :
    orbitMean θ n (mFourier m) = meanRange (m 1 • θ) ((2*m 0 : ℤ) • θ) n := by
  unfold orbitMean meanRange mean
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [mFourier, ContinuousMap.coe_mk]
  dsimp only
  rw [Fin.prod_univ_two, fourier_char, fourier_char, ← charExp_add]
  congr 1
  unfold orbit quadratic
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one,
    ← natCast_zsmul, Int.natCast_pow]
  module

private theorem character_haar_zero (m : Fin 2 → ℤ) (hm : m ≠ 0) :
    orbitHaar (mFourier m) = 0 := by
  unfold orbitHaar
  simp only [mFourier, ContinuousMap.coe_mk, MeasureTheory.integral_fintype_prod_volume_eq_prod]
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hm
  apply Finset.prod_eq_zero (Finset.mem_univ i)
  exact integral_eq_zero_of_add_right_eq_neg (μ := (volume : Measure UnitAddCircle))
    (fourier_add_half_inv_index hi (by norm_num : 0 < (1 : ℝ)))

private theorem irrational_zsmul_nonzero (θ : ℝ) (hθ : Irrational θ) (a : ℤ) (ha : a ≠ 0) :
    a • (θ : UnitAddCircle) ≠ 0 := by
  intro hz
  have hzero : ((a • θ : ℝ) : UnitAddCircle) = 0 := by rwa [AddCircle.coe_zsmul]
  obtain ⟨j,hj⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).mp hzero
  exact (irrational_iff_ne_rational _).mp
    (irrational_intCast_mul_iff.mpr ⟨ha,hθ⟩) j 1 (by decide) (by simpa [zsmul_eq_mul] using hj.symm)

private theorem linear_mean_small (a : UnitAddCircle) (ha : a ≠ 0) (ε : ℝ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ‖meanRange 0 a n‖ < ε := by
  let C : ℝ := 1 / (2 * ‖a‖)
  obtain ⟨N, hN⟩ := exists_nat_gt (max 1 (C/ε))
  refine ⟨N, fun n hn => ?_⟩
  simp only [meanRange_eq, zero_sub, nsmul_zero, sub_zero, norm_mul, norm_charExp, one_mul]
  have hC : C / ε < (n : ℝ) := (le_max_right _ _).trans_lt (hN.trans_le (Nat.cast_le.mpr hn))
  have hnR : (0 : ℝ) < n := zero_lt_one.trans <|
    (le_max_left _ _).trans_lt (hN.trans_le (Nat.cast_le.mpr hn))
  unfold meanIcc
  simp only [quadratic, smul_zero, add_zero, natCast_zsmul, norm_mul, norm_inv, Complex.norm_natCast]
  calc
    _ ≤ (n : ℝ)⁻¹ * C :=
      mul_le_mul_of_nonneg_left ((norm_sum_charExp_nsmul_le _ _).2 ha) (by positivity)
    _ < ε := by
      rw [← div_eq_inv_mul]
      exact (div_lt_iff₀ hnR).mpr (by linarith [(div_lt_iff₀ hε).mp hC])

private theorem mean_character_small (θ : ℝ) (hθ : Irrational θ)
    (m : Fin 2 → ℤ) (hm : m ≠ 0) (ε : ℝ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ‖orbitMean (θ : UnitAddCircle) n (mFourier m)‖ < ε := by
  by_cases h : m 1 = 0
  · have h0 : m 0 ≠ 0 := by
      intro hz
      apply hm
      funext i
      fin_cases i <;> assumption
    obtain ⟨N,hN⟩ := linear_mean_small ((2 * m 0 : ℤ) • (θ : UnitAddCircle))
      (irrational_zsmul_nonzero θ hθ _ (mul_ne_zero (by decide) h0)) ε hε
    refine ⟨N, fun n hn => ?_⟩
    simpa only [orbitMean_character, h, zero_zsmul] using hN n hn
  · have hθ' := irrational_intCast_mul_iff.mpr ⟨h,hθ⟩
    obtain ⟨N,hN⟩ := uniform_range ((m 1 : ℝ) * θ) hθ' ε hε
    refine ⟨N, fun n hn => ?_⟩
    have hcast : ((((m 1 : ℤ) : ℝ) * θ : ℝ) : UnitAddCircle) = m 1 • (θ : UnitAddCircle) := by
      rw [← AddCircle.coe_zsmul,zsmul_eq_mul]
    simpa only [orbitMean_character, hcast] using hN n hn ((2*m 0 : ℤ) • (θ : UnitAddCircle))

private theorem orbitHaar_int (f : C(TwoTorus, ℂ)) : Integrable f :=
  f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

theorem orbitMean_converges (θ : ℝ) (hθ : Irrational θ)
    (f : C(TwoTorus, ℂ)) (ε : ℝ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ‖orbitMean (θ : UnitAddCircle) n f - orbitHaar f‖ < ε := by
  let P (f : C(TwoTorus, ℂ)) : Prop :=
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
      ‖orbitMean (θ : UnitAddCircle) n f - orbitHaar f‖ < ε
  have meanAdd (n : ℕ) (g h : C(TwoTorus, ℂ)) :
      orbitMean (θ : UnitAddCircle) n (g+h) = orbitMean (θ : UnitAddCircle) n g + orbitMean (θ : UnitAddCircle) n h := by
    simp [orbitMean, mean, Finset.sum_add_distrib, mul_add]
  have meanSmul (n : ℕ) (c : ℂ) (g : C(TwoTorus, ℂ)) :
      orbitMean (θ : UnitAddCircle) n (c • g) = c • orbitMean (θ : UnitAddCircle) n g := by
    simp only [orbitMean, mean, ContinuousMap.coe_smul, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]
    ring
  have haarAdd (g h : C(TwoTorus, ℂ)) : orbitHaar (g+h) = orbitHaar g + orbitHaar h :=
    integral_add (orbitHaar_int g) (orbitHaar_int h)
  have haarSmul (c : ℂ) (g : C(TwoTorus, ℂ)) : orbitHaar (c • g) = c • orbitHaar g :=
    integral_smul c _
  have meanLe (n : ℕ) (hn : n ≠ 0) (g : C(TwoTorus, ℂ)) :
      ‖orbitMean (θ : UnitAddCircle) n g‖ ≤ ‖g‖ := by
    unfold orbitMean mean
    rw [norm_mul,norm_inv,Complex.norm_natCast]
    calc
      _ ≤ (n : ℝ)⁻¹ * ∑ i : Fin n, ‖g‖ :=
        mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans
          (Finset.sum_le_sum (fun _ _ => ContinuousMap.norm_coe_le_norm _ _))) (by positivity)
      _ = _ := by
        simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        rw [← mul_assoc, inv_mul_cancel₀ (Nat.cast_ne_zero.mpr hn), one_mul]
  have haarLe (g : C(TwoTorus, ℂ)) : ‖orbitHaar g‖ ≤ ‖g‖ := by
    simpa [orbitHaar, Measure.real] using
      norm_integral_le_of_norm_le_const (μ := (volume : Measure TwoTorus))
        (Filter.Eventually.of_forall (fun x => ContinuousMap.norm_coe_le_norm g x))
  have hspan (g : C(TwoTorus, ℂ))
      (hg : g ∈ Submodule.span ℂ (range (mFourier (d := Fin 2)))) : P g := by
    induction hg using Submodule.span_induction with
    | mem g hg =>
      obtain ⟨m,rfl⟩ := hg
      intro t ht
      by_cases hz : m = 0
      · subst m
        refine ⟨1, fun n hn => ?_⟩
        have hc : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
        simp [mFourier_zero, orbitMean, mean, orbitHaar, hc, ht]
      · rw [character_haar_zero m hz]
        simpa only [sub_zero] using mean_character_small θ hθ m hz t ht
    | zero =>
      exact fun t ht => ⟨0, fun _ _ => by simpa [orbitMean, mean, orbitHaar] using ht⟩
    | add g h _ _ hg hh =>
      intro t ht
      obtain ⟨N,hN⟩ := hg (t/2) (by positivity)
      obtain ⟨M,hM⟩ := hh (t/2) (by positivity)
      refine ⟨max N M, fun n hn => ?_⟩
      rw [meanAdd,haarAdd,add_sub_add_comm]
      have ha := hN n ((le_max_left _ _).trans hn)
      have hb := hM n ((le_max_right _ _).trans hn)
      exact (norm_add_le _ _).trans_lt (by linarith)
    | smul c g _ hg =>
      intro t ht
      obtain ⟨N,hN⟩ := hg (t/(‖c‖+1)) (by positivity)
      refine ⟨N, fun n hn => ?_⟩
      rw [meanSmul,haarSmul,← smul_sub,norm_smul]
      have hc : 0 < ‖c‖+1 := by positivity
      have ht' := (lt_div_iff₀ hc).mp (hN n hn)
      nlinarith [norm_nonneg (orbitMean (θ : UnitAddCircle) n g - orbitHaar g)]
  have hdense : Dense (Submodule.span ℂ (range (mFourier (d := Fin 2))) : Set C(TwoTorus, ℂ)) :=
    fun y => by
      change y ∈ (Submodule.span ℂ (range (mFourier (d := Fin 2)))).topologicalClosure
      rw [span_mFourier_closure_eq_top]
      trivial
  obtain ⟨g,hg,hfg⟩ := Metric.mem_closure_iff.mp (hdense f) (ε/3) (by positivity)
  have hnorm : ‖f-g‖ < ε/3 := by simpa [dist_eq_norm,dist_comm] using hfg
  obtain ⟨N,hN⟩ := hspan g hg (ε/3) (by positivity)
  refine ⟨max 1 N, fun n hn => ?_⟩
  have hm : orbitMean (θ : UnitAddCircle) n f =
      orbitMean (θ : UnitAddCircle) n (f-g) + orbitMean (θ : UnitAddCircle) n g := by rw [← meanAdd,sub_add_cancel]
  have hh : orbitHaar f = orbitHaar (f-g) + orbitHaar g := by rw [← haarAdd,sub_add_cancel]
  rw [hm,hh,add_sub_add_comm]
  exact (norm_add_le _ _).trans_lt (by
    have he := (norm_sub_le _ _).trans (add_le_add (meanLe n (by omega) (f-g)) (haarLe (f-g)))
    linarith [hN n ((le_max_right _ _).trans hn)])

theorem denseRange_orbit (θ : ℝ) (hθ : Irrational θ) : DenseRange (orbit (θ : UnitAddCircle)) := by
  intro y
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  by_contra! hno
  let g (z : TwoTorus) : ℝ := max 0 (ε - dist y z)
  have hcg : Continuous g := by
    unfold g
    fun_prop
  have higg : Integrable g :=
    hcg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hpos : 0 < ∫ z, g z :=
    integral_pos_of_integrable_nonneg_nonzero (x := y) hcg higg
      (fun _ => le_max_left _ _) (by simpa [g,max_eq_right hε.le] using hε.ne')
  let f : C(TwoTorus, ℂ) := ⟨fun z => (g z : ℂ), Complex.continuous_ofReal.comp hcg⟩
  have hzero (k : ℕ) : f (orbit (θ : UnitAddCircle) k) = 0 := by
    have hn := hno (orbit (θ : UnitAddCircle) k) (mem_range_self k)
    have hh : ε - dist y (orbit (θ : UnitAddCircle) k) ≤ 0 := by linarith
    simp only [f,g,ContinuousMap.coe_mk,max_eq_left hh,Complex.ofReal_zero]
  have hnH : ‖orbitHaar f‖ = ∫ z, g z := by
    unfold orbitHaar
    change ‖∫ z : TwoTorus, (g z : ℂ)‖ = _
    rw [integral_complex_ofReal, Complex.norm_real, Real.norm_of_nonneg hpos.le]
  obtain ⟨N,hN⟩ := orbitMean_converges θ hθ f (∫ z, g z) hpos
  have h := hN N le_rfl
  simp only [orbitMean,mean,hzero,Finset.sum_const_zero,mul_zero,zero_sub,norm_neg,hnH] at h
  exact (lt_irrefl _ h)

theorem denseRange_normalizedOrbit (θ : ℝ) (hθ : Irrational θ) :
    DenseRange (fun k : ℕ => (2 • (k • (θ : UnitAddCircle)), k^2 • (θ : UnitAddCircle))) := by
  let e := Homeomorph.piFinTwo (fun _ : Fin 2 => UnitAddCircle)
  exact e.surjective.denseRange.comp (denseRange_orbit θ hθ) e.continuous

end Manin.ParabolicOrbit
