import ParabolicFourierSeparation
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Topology.UrysohnsLemma

open MeasureTheory Metric Set
open scoped BigOperators

namespace Manin.SquareWave

open Manin.ParabolicFourier

noncomputable def squareWave (z : Torus) : ℂ := sign (codingBit z)

theorem squareWave_coe (x : ℝ) (hx : x ∈ Ico (0 : ℝ) 1) :
    squareWave (x : Torus) = if 1/2 ≤ x then (-1 : ℂ) else 1 := by
  classical
  have hrep := AddCircle.equivIco_coe_eq (p := (1 : ℝ)) (a := 0) (x := x)
    (by simpa only [zero_add] using hx)
  simp [squareWave, codingBit, sign, hrep]

theorem norm_squareWave (z : Torus) : ‖squareWave z‖ = 1 := by
  unfold squareWave sign
  split <;> simp

theorem haar_eq_volume : (AddCircle.haarAddCircle : Measure Torus) = volume := by
  symm
  simpa using (AddCircle.volume_eq_smul_haarAddCircle (T := (1 : ℝ)))

private noncomputable def plusArc : Set Torus :=
  (fun r : ℝ => (r : Torus)) '' Icc (1/200 : ℝ) (1/2 - 1/200)

private noncomputable def minusArc : Set Torus :=
  (fun r : ℝ => (r : Torus)) '' Icc (1/2 + 1/200 : ℝ) (1 - 1/200)

private theorem arcs_disjoint : Disjoint plusArc minusArc := by
  rw [Set.disjoint_left]
  rintro z ⟨r, hr, rfl⟩ ⟨s, hs, he⟩
  have hr' : r ∈ Ico (0 : ℝ) (0 + 1) := ⟨by linarith [hr.1], by linarith [hr.2]⟩
  have hs' : s ∈ Ico (0 : ℝ) (0 + 1) := ⟨by linarith [hs.1], by linarith [hs.2]⟩
  have hrs := (AddCircle.coe_eq_coe_iff_of_mem_Ico hr' hs').mp he.symm
  linarith [hr.2, hs.1]

private noncomputable def tent (a : Torus) (z : Torus) : ℝ :=
  max 0 (min 1 (3 - 400 * dist z a))

private theorem continuous_tent (a : Torus) : Continuous (tent a) := by
  unfold tent
  fun_prop

private theorem tent_nonneg (a z : Torus) : 0 ≤ tent a z := le_max_left _ _

private theorem tent_le_one (a z : Torus) : tent a z ≤ 1 :=
  max_le (by norm_num) (min_le_left _ _)

private theorem tent_eq_one (a z : Torus) (hd : dist z a ≤ 1/200) :
    tent a z = 1 := by
  unfold tent
  rw [min_eq_left (by linarith), max_eq_right (by norm_num)]

private theorem tent_eq_zero (a z : Torus) (hd : 3/400 ≤ dist z a) :
    tent a z = 0 := by
  unfold tent
  exact max_eq_left ((min_le_right _ _).trans (by linarith))

private noncomputable def half : Torus := ((1/2 : ℝ) : Torus)

private noncomputable def tents (z : Torus) : ℝ := 2 * max (tent 0 z) (tent half z)

private theorem continuous_tents : Continuous tents :=
  continuous_const.mul <| (continuous_tent 0).max (continuous_tent half)

private theorem dist_coe_le (r s : ℝ) (hrs : |r-s| ≤ 1/200) :
    dist (r : Torus) (s : Torus) ≤ 1/200 := by
  rw [dist_eq_norm, ← AddCircle.coe_sub]
  have hsmall : |r-s| ≤ |(1 : ℝ)|/2 := by norm_num; linarith
  rw [(AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) (by norm_num)).mpr hsmall]
  exact hrs

private theorem tents_ge_two (z : Torus) (hplus : z ∉ plusArc) (hminus : z ∉ minusArc) :
    2 ≤ tents z := by
  let r : ℝ := (AddCircle.equivIco (1 : ℝ) 0 z).val
  have hr : r ∈ Ico (0 : ℝ) 1 := by
    simpa only [zero_add] using (AddCircle.equivIco (1 : ℝ) 0 z).property
  have hz : (r : Torus) = z := AddCircle.coe_equivIco
  have hp : ¬ r ∈ Icc (1/200 : ℝ) (1/2 - 1/200) := fun he => hplus ⟨r, he, hz⟩
  have hm : ¬ r ∈ Icc (1/2 + 1/200 : ℝ) (1 - 1/200) := fun he => hminus ⟨r, he, hz⟩
  simp only [mem_Icc, not_and_or, not_le] at hp hm
  have hnear : dist z 0 ≤ 1/200 ∨ dist z half ≤ 1/200 := by
    rcases hp with hl | hu
    · left
      have h := dist_coe_le r 0 (by rw [sub_zero, abs_of_nonneg hr.1]; exact hl.le)
      simpa [hz] using h
    · rcases hm with hv | hv
      · right
        rw [← hz]
        exact dist_coe_le _ _ (abs_le.mpr (by constructor <;> linarith))
      · left
        have h := dist_coe_le r 1 (abs_le.mpr (by constructor <;> linarith [hr.2]))
        simpa [hz, AddCircle.coe_period] using h
  unfold tents
  rcases hnear with h | h
  · rw [tent_eq_one 0 z h]
    have hmax := le_max_left (1 : ℝ) (tent half z)
    linarith
  · rw [tent_eq_one half z h]
    have hmax := le_max_right (tent 0 z) (1 : ℝ)
    linarith

private theorem integral_tents_le :
    (∫ z, tents z ∂(AddCircle.haarAddCircle : Measure Torus)) ≤ 6/100 := by
  rw [haar_eq_volume]
  let U := closedBall (0 : Torus) (3/400) ∪ closedBall half (3/400)
  have hu : MeasurableSet U := isClosed_closedBall.measurableSet.union isClosed_closedBall.measurableSet
  have hvolume : volume U ≤ ENNReal.ofReal (3/100 : ℝ) := by
    refine (measure_union_le _ _).trans ?_
    rw [AddCircle.volume_closedBall, AddCircle.volume_closedBall]
    norm_num [min_def, ← ENNReal.ofReal_add]
  have hdom (z : Torus) : tents z ≤ U.indicator (fun _ => (2 : ℝ)) z := by
    by_cases hz : z ∈ U
    · rw [Set.indicator_of_mem hz]
      have h : max (tent 0 z) (tent half z) ≤ 1 := max_le (tent_le_one _ _) (tent_le_one _ _)
      unfold tents
      linarith
    · rw [Set.indicator_of_notMem hz]
      have hh : z ∉ closedBall (0 : Torus) (3/400) ∧ z ∉ closedBall half (3/400) := by simpa [U] using hz
      unfold tents
      rw [tent_eq_zero _ _ (by exact (lt_of_not_ge hh.1).le),
        tent_eq_zero _ _ (by exact (lt_of_not_ge hh.2).le)]
      norm_num
  have hfi : Integrable tents (volume : Measure Torus) := by
    refine (integrable_const (2 : ℝ)).mono' continuous_tents.measurable.aestronglyMeasurable ?_
    refine Filter.Eventually.of_forall (fun z => ?_)
    have hn : 0 ≤ tents z := mul_nonneg (by norm_num : (0 : ℝ) ≤ 2)
      ((tent_nonneg 0 z).trans (le_max_left _ _))
    rw [Real.norm_of_nonneg hn]
    have hb := max_le (tent_le_one 0 z) (tent_le_one half z)
    unfold tents
    linarith
  have hi := integral_mono hfi
    ((integrable_const (2 : ℝ)).indicator hu) hdom
  rw [integral_indicator hu, setIntegral_const, smul_eq_mul] at hi
  exact hi.trans (by
    have hh := ENNReal.toReal_mono (ENNReal.ofReal_ne_top) hvolume
    norm_num at hh
    change volume.real U ≤ 3/100 at hh
    linarith)

theorem exists_squareWave_smoothing :
    ∃ g h : C(Torus, ℂ),
      (∀ z, ‖squareWave z - g z‖ ≤ (h z).re) ∧
      (∫ z, h z ∂(AddCircle.haarAddCircle : Measure Torus)).re ≤ 7/100 := by
  have ha : IsClosed plusArc :=
    (isCompact_Icc.image (AddCircle.continuous_mk' (1 : ℝ))).isClosed
  have hb : IsClosed minusArc :=
    (isCompact_Icc.image (AddCircle.continuous_mk' (1 : ℝ))).isClosed
  obtain ⟨u, hup, hum, hu⟩ := exists_continuous_zero_one_of_isClosed ha hb arcs_disjoint
  let g : C(Torus, ℂ) := ⟨fun z => ((1-2*u z : ℝ) : ℂ),
    Complex.continuous_ofReal.comp (continuous_const.sub (continuous_const.mul u.continuous))⟩
  let h : C(Torus, ℂ) := ⟨fun z => (tents z : ℂ), Complex.continuous_ofReal.comp continuous_tents⟩
  refine ⟨g, h, ?_, ?_⟩
  · intro z
    change ‖squareWave z - (↑(1 - 2 * u z) : ℂ)‖ ≤ tents z
    have ht : 0 ≤ tents z := mul_nonneg (by norm_num) ((tent_nonneg 0 z).trans (le_max_left _ _))
    by_cases hz : z ∈ plusArc
    · have hu0 : u z = 0 := hup hz
      rcases hz with ⟨r, hr, rfl⟩
      have hr' : r ∈ Ico (0 : ℝ) 1 := ⟨by linarith [hr.1], by linarith [hr.2]⟩
      rw [squareWave_coe r hr', if_neg (by linarith [hr.2]), hu0]
      simpa using ht
    · by_cases hy : z ∈ minusArc
      · have hu1 : u z = 1 := hum hy
        rcases hy with ⟨r, hr, rfl⟩
        have hr' : r ∈ Ico (0 : ℝ) 1 := ⟨by linarith [hr.1], by linarith [hr.2]⟩
        rw [squareWave_coe r hr', if_pos (by linarith [hr.1]), hu1]
        norm_num
        exact ht
      · have hg : ‖(↑(1 - 2 * u z) : ℂ)‖ ≤ 1 := by
          rw [Complex.norm_real, Real.norm_eq_abs, abs_le]
          exact ⟨by linarith [(hu z).2], by linarith [(hu z).1]⟩
        exact (norm_sub_le _ _).trans (by rw [norm_squareWave]; linarith [tents_ge_two z hz hy])
  · change (∫ z, (tents z : ℂ) ∂(AddCircle.haarAddCircle : Measure Torus)).re ≤ 7/100
    rw [integral_complex_ofReal, Complex.ofReal_re]
    linarith [integral_tents_le]

end Manin.SquareWave
