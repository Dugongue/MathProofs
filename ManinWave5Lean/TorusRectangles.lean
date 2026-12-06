import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Group.Prod
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! The actual separated rectangle family in the probability Haar unit torus. -/

open Set MeasureTheory

namespace Manin.SymbolicLower

abbrev Circle := UnitAddCircle
abbrev Torus := Circle × Circle

/-- The standard measure of the product of two unit additive circles. -/
noncomputable def torusMeasure : Measure Torus := (volume : Measure Circle).prod volume

instance : IsProbabilityMeasure (volume : Measure Circle) where
  measure_univ := by simp [Circle]

instance : IsProbabilityMeasure torusMeasure := by
  unfold torusMeasure
  infer_instance

noncomputable def arc (a b : ℝ) : Set Circle := ((↑) : ℝ → Circle) '' Ioo a b

lemma isOpen_arc (a b : ℝ) : IsOpen (arc a b) := by
  exact QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo

private lemma arc_lift (a b : ℝ) (ha : 0 ≤ a) (hb : b ≤ 1) :
    ((↑) : ℝ → Circle) ⁻¹' arc a b ∩ Ioc 0 (0 + 1) = Ioo a b := by
  have sub (x : ℝ) (hx : x ∈ Ioo a b) : x ∈ Ioc 0 (0+1) :=
    ⟨ha.trans_lt hx.1, by simpa using hx.2.le.trans hb⟩
  ext x
  constructor
  · rintro ⟨⟨y, hy, he⟩, hx⟩
    have eq := (AddCircle.coe_eq_coe_iff_of_mem_Ioc (p := (1 : ℝ)) (a := 0) (sub y hy) hx).mp he
    exact eq ▸ hy
  · intro hx
    exact ⟨⟨x, hx, rfl⟩, sub x hx⟩

/-- Haar mass of a single lifted arc, with endpoints in the ambient fundamental interval. -/
theorem volume_arc (a b : ℝ) (ha : 0 ≤ a) (hb : b ≤ 1) :
    volume (arc a b) = ENNReal.ofReal (b - a) := by
  rw [AddCircle.add_projection_respects_measure 1 0 (isOpen_arc a b).measurableSet]
  rw [arc_lift a b ha hb, Real.volume_Ioo]

noncomputable def left (n : ℕ) (r : Fin (n/20)) : ℝ := 20 * r.val / n

noncomputable def right (n : ℕ) (r : Fin (n/20)) : ℝ := left n r + 1 / n

noncomputable def box (n : ℕ) (r : Fin (n/20)) : Set Torus :=
  arc (left n r) (right n r) ×ˢ arc 0 (1/4)

noncomputable def region (n : ℕ) : Set Torus := ⋃ r : Fin (n/20), box n r

lemma isOpen_box (n : ℕ) (r : Fin (n/20)) : IsOpen (box n r) :=
  (isOpen_arc _ _).prod (isOpen_arc _ _)

lemma isOpen_region (n : ℕ) : IsOpen (region n) := isOpen_iUnion (isOpen_box n)

private lemma left_nonneg (n : ℕ) (r : Fin (n/20)) : 0 ≤ left n r := by unfold left; positivity

private lemma right_bound (n : ℕ) (hn : 0 < n) (r : Fin (n/20)) :
    right n r ≤ 1 - 19 / (n : ℝ) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h : 20 * r.val + 20 ≤ n := by have := r.isLt; omega
  have h' : 20 * (r.val : ℝ) + 20 ≤ n := by exact_mod_cast h
  have hh : (20 * (r.val : ℝ) + 20) / n ≤ (n : ℝ) / n :=
    div_le_div_of_nonneg_right h' hn'.le
  rw [div_self hn'.ne', add_div] at hh
  unfold right left
  linarith [show (20 : ℝ) / n = 1 / n + 19 / n by ring]

private lemma horizontal_gap (n : ℕ) (hn : 0 < n) {r s : Fin (n/20)} (hrs : r < s) :
    right n r + 19 / (n : ℝ) ≤ left n s := by
  have h : 20 * r.val + 20 ≤ 20 * s.val := by have := hrs; omega
  have h' : 20 * (r.val : ℝ) + 20 ≤ 20 * (s.val : ℝ) := by exact_mod_cast h
  have hh := div_le_div_of_nonneg_right h' (show (0 : ℝ) ≤ n by positivity)
  rw [add_div] at hh
  unfold right left
  linarith [show (20 : ℝ) / n = 1 / n + 19 / n by ring]

/-- Both directions around the circle have length at least this gap. -/
theorem circle_gap {x y d : ℝ} (hlo : d ≤ y - x) (hhi : y - x ≤ 1-d) :
    d ≤ dist (x : Circle) (y : Circle) := by
  rw [dist_comm, dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq]
  let r := round (y - x)
  change d ≤ |y - x - (r : ℝ)|
  by_cases hr : r ≤ 0
  · have hr' : (r : ℝ) ≤ 0 := by exact_mod_cast hr
    exact (show d ≤ y-x-(r : ℝ) by linarith).trans (le_abs_self _)
  · have h1 : 1 ≤ r := by omega
    have h1' : (1 : ℝ) ≤ (r : ℝ) := by exact_mod_cast h1
    exact (show d ≤ -(y-x-(r : ℝ)) by linarith).trans (neg_le_abs _)

/-- Horizontal projections of different rectangles are separated through the seam as well. -/
theorem boxes_separated (n : ℕ) (hn : 0 < n) {r s : Fin (n/20)} (hrs : r ≠ s)
    {p q : Torus} (hp : p ∈ box n r) (hq : q ∈ box n s) :
    19 / (n : ℝ) ≤ dist p.1 q.1 := by
  have proofOrdered {i j : Fin (n/20)} (hij : i < j) {u v : Torus}
      (hu : u ∈ box n i) (hv : v ∈ box n j) : 19 / (n : ℝ) ≤ dist u.1 v.1 := by
    obtain ⟨x, hx, hxe⟩ := hu.1
    obtain ⟨y, hy, hye⟩ := hv.1
    rw [← hxe, ← hye]
    exact circle_gap (by linarith [hx.2, hy.1, horizontal_gap n hn hij])
      (by linarith [hx.1, hy.2, right_bound n hn j, left_nonneg n i])
  rcases hrs.lt_or_gt with hlt | hgt
  · exact proofOrdered hlt hp hq
  · rw [dist_comm]
    exact proofOrdered hgt hq hp

lemma boxes_disjoint (n : ℕ) (hn : 0 < n) : Pairwise fun r s => Disjoint (box n r) (box n s) := by
  intro r s hrs
  refine Set.disjoint_left.mpr fun p hp hq => ?_
  have := boxes_separated n hn hrs hp hq
  rw [dist_self] at this
  exact (not_le_of_gt (show 0 < 19 / (n : ℝ) by positivity)) this

/-- Each actual torus rectangle has the prescribed Euclidean area. -/
theorem measure_box (n : ℕ) (hn : 0 < n) (r : Fin (n/20)) :
    torusMeasure (box n r) = ENNReal.ofReal (1 / (4 * (n : ℝ))) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  unfold torusMeasure box
  have hr : right n r ≤ 1 := by linarith [right_bound n hn r, (show 0 ≤ 19 / (n : ℝ) by positivity)]
  rw [Measure.prod_prod, volume_arc _ _ (left_nonneg n r) hr,
    volume_arc 0 (1/4) (by norm_num) (by norm_num)]
  have hw : right n r - left n r = 1 / n := by unfold right; ring
  rw [hw, sub_zero, ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  ring

/-- Exact Haar mass of the whole finite family used in the crossing argument. -/
theorem measure_region (n : ℕ) (hn : 0 < n) :
    torusMeasure.real (region n) = ((n / 20 : ℕ) : ℝ) / (4 * (n : ℝ)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  unfold Measure.real region
  rw [measure_iUnion (boxes_disjoint n hn) fun r => (isOpen_box n r).measurableSet]
  simp only [measure_box n hn, tsum_fintype, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, ENNReal.toReal_mul, ENNReal.toReal_natCast]
  rw [ENNReal.toReal_ofReal (by positivity)]
  ring

/-- The real lift of the translated rectangle, with no assumption about crossing a seam. -/
noncomputable def realBox (n : ℕ) (r : Fin (n/20)) (t : ℝ × ℝ) : Set (ℝ × ℝ) :=
  Ioo (t.1 + left n r) (t.1 + right n r) ×ˢ Ioo t.2 (t.2 + 1/4)

def qmap (t : ℝ × ℝ) : Torus := ((t.1 : Circle), (t.2 : Circle))

lemma qmap_sub (p q : ℝ × ℝ) : qmap (p-q) = qmap p - qmap q := by
  exact Prod.ext (AddCircle.coe_sub 1 p.1 q.1) (AddCircle.coe_sub 1 p.2 q.2)

lemma qmap_add (p q : ℝ × ℝ) : qmap (p+q) = qmap p + qmap q := by
  exact Prod.ext (AddCircle.coe_add 1 p.1 q.1) (AddCircle.coe_add 1 p.2 q.2)

lemma isOpen_realBox (n : ℕ) (r : Fin (n/20)) (t : ℝ × ℝ) : IsOpen (realBox n r t) :=
  isOpen_Ioo.prod isOpen_Ioo

lemma mem_realBox_iff_sub (n : ℕ) (r : Fin (n/20)) {p t : ℝ × ℝ} :
    p ∈ realBox n r t ↔ p-t ∈ Ioo (left n r) (right n r) ×ˢ Ioo 0 (1/4) := by
  change ((t.1 + left n r < p.1 ∧ p.1 < t.1 + right n r) ∧ (t.2 < p.2 ∧ p.2 < t.2 + 1/4)) ↔
    ((left n r < p.1 - t.1 ∧ p.1 - t.1 < right n r) ∧ (0 < p.2 - t.2 ∧ p.2 - t.2 < 1/4))
  constructor
  · rintro ⟨⟨h1,h2⟩,⟨h3,h4⟩⟩
    exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  · rintro ⟨⟨h1,h2⟩,⟨h3,h4⟩⟩
    exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩

theorem image_realBox (n : ℕ) (r : Fin (n/20)) (t : ℝ × ℝ) :
    qmap '' realBox n r t = {p | p - qmap t ∈ box n r} := by
  ext p
  constructor
  · rintro ⟨q, hq, rfl⟩
    obtain ⟨hx,hy⟩ := (mem_realBox_iff_sub n r).mp hq
    change qmap q - qmap t ∈ box n r
    rw [← qmap_sub]
    exact ⟨⟨_, hx, rfl⟩, ⟨_, hy, rfl⟩⟩
  · intro hp
    have hp' : p - qmap t ∈ box n r := hp
    obtain ⟨⟨x,hx,he⟩,⟨y,hy,he'⟩⟩ := hp'
    let u : ℝ × ℝ := (x,y)
    refine ⟨u + t, (mem_realBox_iff_sub n r).mpr (by simpa using And.intro hx hy), ?_⟩
    rw [qmap_add, show qmap u = p - qmap t from Prod.ext he he', sub_add_cancel]

lemma injective_realBox (n : ℕ) (hn : 0 < n) (r : Fin (n/20)) (t : ℝ × ℝ) :
    InjOn qmap (realBox n r t) := by
  intro p hp q hq h
  have hdiv : 1 / (n : ℝ) ≤ 1 := by
    rw [div_le_iff₀ (by positivity : 0 < (n : ℝ)), one_mul]
    exact_mod_cast hn
  have hx (z : ℝ × ℝ) (hz : z ∈ realBox n r t) :
      z.1 ∈ Ioc (t.1+left n r) (t.1+left n r+1) :=
    ⟨hz.1.1, by have hh := hz.1.2; unfold right at hh; linarith⟩
  have hy (z : ℝ × ℝ) (hz : z ∈ realBox n r t) : z.2 ∈ Ioc t.2 (t.2+1) :=
    ⟨hz.2.1, by linarith [hz.2.2]⟩
  exact Prod.ext ((AddCircle.coe_eq_coe_iff_of_mem_Ioc (hx p hp) (hx q hq)).mp (congrArg Prod.fst h))
    ((AddCircle.coe_eq_coe_iff_of_mem_Ioc (hy p hp) (hy q hq)).mp (congrArg Prod.snd h))

theorem torusMeasure_sub_left (p : Torus) :
    MeasurePreserving (fun τ : Torus => p - τ) torusMeasure torusMeasure := by
  unfold torusMeasure
  exact (volume.measurePreserving_sub_left p.1).prod (volume.measurePreserving_sub_left p.2)

end Manin.SymbolicLower

#print axioms Manin.SymbolicLower.volume_arc
#print axioms Manin.SymbolicLower.circle_gap
#print axioms Manin.SymbolicLower.boxes_separated
#print axioms Manin.SymbolicLower.measure_region
#print axioms Manin.SymbolicLower.image_realBox
#print axioms Manin.SymbolicLower.injective_realBox
#print axioms Manin.SymbolicLower.torusMeasure_sub_left
