import RootedGraphonCut
import Mathlib.Combinatorics.SimpleGraph.Operations
import Mathlib.MeasureTheory.Measure.Prod

/-!
# Two rooted graphon norm results

For independent roots, the input cut bound controls the rooted L¹ difference.
For the two roots of a single edge, a null row and column can alter the density
at a fixed tuple even when the input cut difference is zero.
-/

open Function MeasureTheory Set

namespace RootedGraphonSupplement

open OMA.S_mo_407316
open RootedCounting (Factorable weighted_count)

private theorem interval_prob : IsProbabilityMeasure intervalMeasure :=
  ⟨by simp [intervalMeasure, Real.volume_Icc]⟩

private noncomputable abbrev piμ (V : Type) [Fintype V] : Measure (V → ℝ) :=
  Measure.pi fun _ => intervalMeasure

private lemma measurable_edge {V : Type} (W : Kernel) (e : Sym2 V) :
    Measurable fun x : V → ℝ => edgeFactor W x e := by
  induction e using Sym2.ind with
  | _ a b => exact W.measurable_value.comp ((measurable_pi_apply a).prodMk (measurable_pi_apply b))

private lemma edge_abs {V : Type} (W : Kernel) (e : Sym2 V) (x : V → ℝ) :
    |edgeFactor W x e| ≤ 1 := by
  induction e using Sym2.ind with
  | _ a b => exact W.abs_value_le_one _

private lemma prod_abs {ι X : Type} (E : Finset ι) (f : ι → X → ℝ)
    (h : ∀ e ∈ E, ∀ x, |f e x| ≤ 1) (x : X) : |∏ e ∈ E, f e x| ≤ 1 := by
  rw [Finset.abs_prod]
  exact Finset.prod_le_one (fun _ _ => abs_nonneg _) (fun e he => h e he x)

private lemma bounded_integrable {X : Type} [MeasurableSpace X] (μ : Measure X)
    [IsFiniteMeasure μ] {f : X → ℝ} (hm : Measurable f)
    {C : ℝ} (hb : ∀ x, |f x| ≤ C) : Integrable f μ :=
  (integrable_const C).mono' hm.aestronglyMeasurable
    (ae_of_all _ (fun x => by simpa only [Real.norm_eq_abs] using hb x))

private lemma product_measurable {V : Type} (E : Finset (Sym2 V)) (G : Sym2 V → Kernel) :
    Measurable fun x : V → ℝ => ∏ e ∈ E, edgeFactor (G e) x e :=
  Finset.measurable_prod _ fun e _ => measurable_edge (G e) e

private lemma product_abs {V : Type} (E : Finset (Sym2 V)) (G : Sym2 V → Kernel) (x : V → ℝ) :
    |∏ e ∈ E, edgeFactor (G e) x e| ≤ 1 :=
  prod_abs E (fun e x => edgeFactor (G e) x e) (fun e _ x => edge_abs (G e) e x) x

variable {V : Type} [Fintype V] [DecidableEq V]

private lemma weighted_integrable (E : Finset (Sym2 V)) (G : Sym2 V → Kernel)
    {T : (V → ℝ) → ℝ} (hTm : Measurable T) (hT : ∀ x, |T x| ≤ 1) :
    Integrable (fun x => T x * ∏ e ∈ E, edgeFactor (G e) x e) (piμ V) := by
  let _ : IsProbabilityMeasure intervalMeasure := interval_prob
  let _ : IsProbabilityMeasure (piμ V) :=
    inferInstanceAs (IsProbabilityMeasure (Measure.pi (fun _ : V => intervalMeasure)))
  refine bounded_integrable _ (hTm.mul (product_measurable E G)) (C := 1) fun x => ?_
  rw [abs_mul]
  calc |T x| * |∏ e ∈ E, edgeFactor (G e) x e| ≤ 1 * 1 :=
          mul_le_mul (hT x) (product_abs E G x) (abs_nonneg _) zero_le_one
       _ = 1 := by norm_num

private noncomputable def weighted (E : Finset (Sym2 V)) (G : Sym2 V → Kernel)
    (T : (V → ℝ) → ℝ) : ℝ :=
  ∫ x, T x * ∏ e ∈ E, edgeFactor (G e) x e ∂piμ V

private lemma rootMeasurePreserving (R : Finset V) :
    MeasurePreserving
      ((MeasurableEquiv.piEquivPiSubtypeProd (fun _ : V => ℝ) (fun v => v ∈ R)).symm)
      ((piμ {v // v ∈ R}).prod (piμ {v // v ∉ R})) (piμ V) := by
  let _ : IsProbabilityMeasure intervalMeasure := interval_prob
  let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : V => ℝ) (fun v => v ∈ R)
  have hm : MeasurePreserving e.symm ((piμ {v // v ∈ R}).prod (piμ {v // v ∉ R})) (piμ V) := by
    apply MeasurePreserving.symm e
    have hR : (@Measure.pi {v : V // v ∈ R} (fun _ => ℝ)
        (Subtype.fintype (fun v : V => v ∈ R)) (fun _ => inferInstance) (fun _ => intervalMeasure))
        = piμ {v // v ∈ R} := by
      congr 1
      exact Subsingleton.elim _ _
    have hC : (@Measure.pi {v : V // v ∉ R} (fun _ => ℝ)
        (Subtype.fintype (fun v : V => v ∉ R)) (fun _ => inferInstance) (fun _ => intervalMeasure))
        = piμ {v // v ∉ R} := by
      congr 1
    have hp := measurePreserving_piEquivPiSubtypeProd (fun _ : V => intervalMeasure) (fun v => v ∈ R)
    change MeasurePreserving e (piμ V)
      ((@Measure.pi {v : V // v ∈ R} (fun _ => ℝ)
          (Subtype.fintype (fun v : V => v ∈ R)) (fun _ => inferInstance) (fun _ => intervalMeasure)).prod
       (@Measure.pi {v : V // v ∉ R} (fun _ => ℝ)
          (Subtype.fintype (fun v : V => v ∉ R)) (fun _ => inferInstance) (fun _ => intervalMeasure))) at hp
    rw [hR, hC] at hp
    exact hp
  exact hm

private lemma rootedMeasurable (F : SimpleGraph V) [Fintype F.edgeSet] (R : Finset V) (W : Kernel) :
    Measurable (rootedDensity F R W) := by
  let _ : IsProbabilityMeasure intervalMeasure := interval_prob
  let _ : IsProbabilityMeasure (piμ {v // v ∉ R}) :=
    inferInstanceAs (IsProbabilityMeasure (Measure.pi (fun _ : {v // v ∉ R} => intervalMeasure)))
  let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : V => ℝ) (fun v => v ∈ R)
  have hm : Measurable (fun p => ∏ a ∈ F.edgeFinset, edgeFactor W (e.symm p) a) :=
    (product_measurable F.edgeFinset (fun _ => W)).comp e.symm.measurable
  exact (hm.stronglyMeasurable.integral_prod_right' (ν := piμ {v // v ∉ R})).measurable

private lemma rootedAbs (F : SimpleGraph V) [Fintype F.edgeSet] (R : Finset V) (W : Kernel)
    (x : {v // v ∈ R} → ℝ) : |rootedDensity F R W x| ≤ 1 := by
  let _ : IsProbabilityMeasure intervalMeasure := interval_prob
  let _ : IsProbabilityMeasure (piμ {v // v ∉ R}) :=
    inferInstanceAs (IsProbabilityMeasure (Measure.pi (fun _ : {v // v ∉ R} => intervalMeasure)))
  let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : V => ℝ) (fun v => v ∈ R)
  let f : ({v // v ∉ R} → ℝ) → ℝ := fun y =>
    ∏ a ∈ F.edgeFinset, edgeFactor W (e.symm (x,y)) a
  change |∫ y, f y ∂piμ {v // v ∉ R}| ≤ 1
  have hb : ∀ y, ‖f y‖ ≤ 1 := fun y => by
    simpa only [f, Real.norm_eq_abs] using
      product_abs F.edgeFinset (fun _ => W) (e.symm (x,y))
  simpa [Real.norm_eq_abs, measureReal_def] using
    (norm_integral_le_of_norm_le_const (μ := piμ {v // v ∉ R}) (ae_of_all _ hb))

/-- Lift a test of the roots to a weight on all vertices. -/
private def liftRoot (R : Finset V) (ψ : ({v // v ∈ R} → ℝ) → ℝ)
    (x : V → ℝ) : ℝ :=
  ψ (fun r => x r.val)

private lemma liftRoot_measurable (R : Finset V) {ψ : ({v // v ∈ R} → ℝ) → ℝ}
    (hψ : Measurable ψ) : Measurable (liftRoot R ψ) :=
  hψ.comp (measurable_pi_lambda _ fun r => measurable_pi_apply r.val)

private lemma liftRoot_factor (E : Finset (Sym2 V)) (R : Finset V)
    (hR : ∀ a b : V, s(a,b) ∈ E → a ∉ R ∨ b ∉ R)
    {ψ : ({v // v ∈ R} → ℝ) → ℝ} (hψm : Measurable ψ) (hψ : ∀ x, |ψ x| ≤ 1) :
    Factorable E (liftRoot R ψ) := by
  intro a b hab he z
  let T := liftRoot R ψ
  have hTm : Measurable T := liftRoot_measurable R hψm
  rcases hR a b he with hna | hnb
  · refine ⟨fun _ => 1, fun t => T (update z b t), measurable_const,
      hTm.comp (measurable_update z), fun _ => by norm_num, fun t => hψ _, ?_⟩
    intro u t
    simp only [T, liftRoot, one_mul]
    congr 1
    funext r
    have hra : r.val ≠ a := fun h => hna (h ▸ r.prop)
    by_cases hrb : r.val = b
    · rw [hrb, update_self, update_self]
    · rw [update_of_ne hrb, update_of_ne hrb, update_of_ne hra]
  · refine ⟨fun u => T (update z a u), fun _ => 1, hTm.comp (measurable_update z),
      measurable_const, fun u => hψ _, fun _ => by norm_num, ?_⟩
    intro u t
    simp only [T, liftRoot, mul_one]
    congr 1
    funext r
    have hrb : r.val ≠ b := fun h => hnb (h ▸ r.prop)
    exact update_of_ne hrb _ _

private lemma weighted_root_integral (F : SimpleGraph V) [Fintype F.edgeSet]
    (R : Finset V) {ψ : ({v // v ∈ R} → ℝ) → ℝ}
    (hψm : Measurable ψ) (hψ : ∀ x, |ψ x| ≤ 1) (W : Kernel) :
    weighted F.edgeFinset (fun _ => W) (liftRoot R ψ) =
      ∫ x, ψ x * rootedDensity F R W x ∂piμ {v // v ∈ R} := by
  let _ : IsProbabilityMeasure intervalMeasure := interval_prob
  let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : V => ℝ) (fun v => v ∈ R)
  have hm : MeasurePreserving e.symm ((piμ {v // v ∈ R}).prod (piμ {v // v ∉ R})) (piμ V) :=
    rootMeasurePreserving R
  let f (x : V → ℝ) := liftRoot R ψ x * ∏ e ∈ F.edgeFinset, edgeFactor W x e
  have hi : Integrable f (piμ V) :=
    weighted_integrable _ _ (liftRoot_measurable R hψm) (fun x => hψ _)
  have hprod := hm.integrable_comp_of_integrable hi
  change (∫ x, f x ∂piμ V) = _
  rw [← hm.integral_comp' f, integral_prod (fun z => f (e.symm z))
    (by simpa only [Function.comp_def] using hprod)]
  apply integral_congr_ae
  exact ae_of_all _ fun x => by
    have hin (y : {v // v ∉ R} → ℝ) : (fun r : {v // v ∈ R} => e.symm (x,y) r.val) = x := by
      change (e (e.symm (x,y))).1 = x
      rw [e.apply_symm_apply]
    simp only [f, liftRoot, hin, integral_const_mul, rootedDensity] <;> rfl

/-- The rooted cut-to-L¹ estimate when every edge has an unlabelled endpoint. -/
theorem rooted_Lone_bound (F : SimpleGraph V) [Fintype F.edgeSet] (R : Finset V)
    (hR : ∀ a b : V, F.Adj a b → a ∉ R ∨ b ∉ R)
    (U W : Kernel) {c : ℝ} (hc : rectBound (fun z => U.value z - W.value z) c) :
    (∫ x, |rootedDensity F R U x - rootedDensity F R W x|
      ∂Measure.pi (fun _ => intervalMeasure)) ≤ 4 * F.edgeFinset.card * c := by
  let _ : IsProbabilityMeasure intervalMeasure := interval_prob
  let _ : IsProbabilityMeasure (piμ {v // v ∈ R}) :=
    inferInstanceAs (IsProbabilityMeasure (Measure.pi (fun _ : {v // v ∈ R} => intervalMeasure)))
  let ψ (x : {v // v ∈ R} → ℝ) :=
    if 0 ≤ rootedDensity F R U x - rootedDensity F R W x then (1 : ℝ) else -1
  have hψm : Measurable ψ :=
    Measurable.ite (measurableSet_le measurable_const ((rootedMeasurable F R U).sub
      (rootedMeasurable F R W))) measurable_const measurable_const
  have hψ (x : {v // v ∈ R} → ℝ) : |ψ x| ≤ 1 := by
    unfold ψ
    split <;> norm_num
  have hfac : Factorable F.edgeFinset (liftRoot R ψ) :=
    liftRoot_factor _ _ (fun a b he => by
      have hmem : s(a,b) ∈ F.edgeSet := SimpleGraph.mem_edgeFinset.mp he
      exact hR a b (by simpa only [SimpleGraph.mem_edgeSet] using hmem)) hψm hψ
  have h := weighted_count F.edgeFinset (fun _ he => SimpleGraph.not_isDiag_of_mem_edgeFinset he)
    U W hc (liftRoot_measurable R hψm) (fun x => hψ _) hfac
  change |weighted F.edgeFinset (fun _ => U) (liftRoot R ψ) -
    weighted F.edgeFinset (fun _ => W) (liftRoot R ψ)| ≤ 4 * F.edgeFinset.card * c at h
  rw [weighted_root_integral F R hψm hψ U, weighted_root_integral F R hψm hψ W] at h
  have hInt (K : Kernel) : Integrable (fun x => ψ x * rootedDensity F R K x)
      (piμ {v // v ∈ R}) :=
    bounded_integrable _ (hψm.mul (rootedMeasurable F R K)) (C := 1) fun x => by
      rw [abs_mul]
      exact (mul_le_mul (hψ x) (rootedAbs F R K x) (abs_nonneg _) zero_le_one).trans_eq
        (by norm_num)
  rw [← integral_sub (hInt U) (hInt W)] at h
  have hfun : (fun x => ψ x * rootedDensity F R U x - ψ x * rootedDensity F R W x) =
      fun x => |rootedDensity F R U x - rootedDensity F R W x| := by
    funext x
    rw [← mul_sub]
    by_cases h0 : 0 ≤ rootedDensity F R U x - rootedDensity F R W x
    · rw [show ψ x = 1 from if_pos h0, one_mul, abs_of_nonneg h0]
    · rw [show ψ x = -1 from if_neg h0, neg_one_mul, abs_of_neg (lt_of_not_ge h0)]
  rw [hfun] at h
  exact (le_abs_self _).trans h

end RootedGraphonSupplement

open MeasureTheory Set

namespace RootedFixedPoint

open OMA.S_mo_407316

noncomputable def constantOne : Kernel where
  value := fun _ => 1
  measurable_value := measurable_const
  symmetric_value _ _ := rfl
  abs_value_le_one _ := by norm_num

noncomputable def erasedAxes : Kernel where
  value := fun z => if z.1 = 0 ∨ z.2 = 0 then 0 else 1
  measurable_value := by
    apply Measurable.ite _ measurable_const measurable_const
    exact (measurableSet_eq_fun measurable_fst measurable_const).union
      (measurableSet_eq_fun measurable_snd measurable_const)
  symmetric_value x y := by by_cases hx : x = 0 <;> by_cases hy : y = 0 <;> simp [hx, hy]
  abs_value_le_one z := by split <;> norm_num

theorem erase_null :
    erasedAxes.value =ᵐ[intervalMeasure.prod intervalMeasure] constantOne.value := by
  letI : IsProbabilityMeasure intervalMeasure := ⟨by simp [intervalMeasure, Real.volume_Icc]⟩
  have h0 : intervalMeasure ({0} : Set ℝ) = 0 := by
    rw [intervalMeasure, Measure.restrict_apply (measurableSet_singleton _)]
    simp
  have hleft : intervalMeasure.prod intervalMeasure (({0} : Set ℝ) ×ˢ Set.univ) = 0 := by
    rw [Measure.prod_prod, h0, zero_mul]
  have hright : intervalMeasure.prod intervalMeasure (Set.univ ×ˢ ({0} : Set ℝ)) = 0 := by
    rw [Measure.prod_prod, h0, mul_zero]
  have hl : ∀ᵐ z ∂intervalMeasure.prod intervalMeasure,
      z ∉ (({0} : Set ℝ) ×ˢ Set.univ) := ae_iff.2 (by simpa only [not_not, Set.setOf_mem_eq] using hleft)
  have hr : ∀ᵐ z ∂intervalMeasure.prod intervalMeasure,
      z ∉ (Set.univ ×ˢ ({0} : Set ℝ)) := ae_iff.2 (by simpa only [not_not, Set.setOf_mem_eq] using hright)
  filter_upwards [hl, hr] with z hz hz'
  have hl' : z.1 ≠ 0 := by simpa using hz
  have hr' : z.2 ≠ 0 := by simpa using hz'
  simp [erasedAxes, constantOne, hl', hr']

theorem zero_cut_difference :
    rectBound (fun z => erasedAxes.value z - constantOne.value z) 0 := by
  intro S T hS hT
  have h : (fun z => erasedAxes.value z - constantOne.value z) =ᵐ[
      (intervalMeasure.prod intervalMeasure).restrict (S ×ˢ T)] fun _ => (0 : ℝ) :=
    (erase_null.filter_mono ae_restrict_le).mono fun _ hz => sub_eq_zero.mpr hz
  rw [integral_congr_ae h]
  simp

theorem fixed_point_error :
    ∃ U W : Kernel, rectBound (fun z => U.value z - W.value z) 0 ∧
      U.value (0, 1) ≠ W.value (0, 1) := by
  exact ⟨erasedAxes, constantOne, zero_cut_difference, by simp [erasedAxes, constantOne]⟩

end RootedFixedPoint

open MeasureTheory Set

namespace RootedFixedPoint

open OMA.S_mo_407316

private abbrev completeTwo : SimpleGraph (Fin 2) :=
  SimpleGraph.edge 0 1

private lemma completeTwo_edges :
    completeTwo.edgeFinset = {s((0 : Fin 2), (1 : Fin 2))} := by
  ext e
  rw [SimpleGraph.mem_edgeFinset, SimpleGraph.edgeSet_edge_of_ne (show (0 : Fin 2) ≠ 1 by decide)]
  simp

private def twoTuple (i : {v : Fin 2 // v ∈ (Finset.univ : Finset (Fin 2))}) : ℝ :=
  if i.val = 0 then 0 else 1

private lemma completeTwo_density (W : Kernel) :
    rootedDensity completeTwo Finset.univ W twoTuple = W.value (0,1) := by
  let _ : IsProbabilityMeasure intervalMeasure := ⟨by simp [intervalMeasure, Real.volume_Icc]⟩
  unfold rootedDensity
  simp only [completeTwo_edges, Finset.prod_singleton]
  have hconstant : (fun y : ({v : Fin 2 // v ∉ (Finset.univ : Finset (Fin 2))} → ℝ) =>
      edgeFactor W ((MeasurableEquiv.piEquivPiSubtypeProd (fun _ : Fin 2 => ℝ)
        (fun v => v ∈ (Finset.univ : Finset (Fin 2)))).symm (twoTuple,y)) s((0 : Fin 2),(1 : Fin 2))) =
      fun _ => W.value (0,1) := by
    funext y
    let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : Fin 2 => ℝ)
      (fun v => v ∈ (Finset.univ : Finset (Fin 2)))
    have hx (v : Fin 2) : e.symm (twoTuple,y) v = twoTuple ⟨v, Finset.mem_univ v⟩ := by
      have h : (e (e.symm (twoTuple,y))).1 = twoTuple := by rw [e.apply_symm_apply]
      exact congrFun h ⟨v, Finset.mem_univ v⟩
    change W.value (e.symm (twoTuple,y) 0, e.symm (twoTuple,y) 1) = W.value (0,1)
    rw [hx, hx]
    congr 1 <;> simp [twoTuple]
  rw [hconstant, integral_const]
  simp [measureReal_def]

/-- Cut distance zero can change the actual two-labelled K₂ density at the tuple (0,1). -/
theorem rooted_k2_discontinuity :
    ∃ U W : Kernel, rectBound (fun z => U.value z - W.value z) 0 ∧
      rootedDensity completeTwo Finset.univ U twoTuple ≠
        rootedDensity completeTwo Finset.univ W twoTuple := by
  obtain ⟨U,W,hc,hd⟩ := fixed_point_error
  exact ⟨U,W,hc,by simpa only [completeTwo_density] using hd⟩

end RootedFixedPoint
