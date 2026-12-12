import Mathproof.TensorGeometry.NetworkCuts
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# What extra power do higher-dimensional wire prices have?

A binary wire between two sites costs their Euclidean distance in OpenAI,
*Euclidean geometry in the asymptotic spectrum of tensors*, Introduction.
For two products of independent wires, a signed sum of distances therefore
measures the difference of their prices.

We prove an equivalence for every finite-dimensional nontrivial real inner
product space. Every violated wire inequality yields a violated binary cut
obtained by slicing the same placement with an affine hyperplane. The proof
averages absolute projections with a compactly supported radial density.
The result concerns prices of wire products, without any converse assertion
about the existence of tensor restrictions.
-/

namespace TensorGeometry.Projection

open MeasureTheory Finset
open scoped RealInnerProductSpace

section
variable {V E X : Type} [Fintype E] [DecidableEq V]
  [NormedAddCommGroup X] [InnerProductSpace ℝ X]

noncomputable def price (a b : E → V) (w : E → ℝ) (p : V → X) : ℝ :=
  ∑ i, w i * ‖p (a i) - p (b i)‖

def endpoints (a b : E → V) (i : E) : Finset V := {a i, b i}

end

section
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
  [FiniteDimensional ℝ X] [MeasurableSpace X] [BorelSpace X]

private noncomputable def ray (v u : X) : ℝ :=
  |⟪v, u⟫| * max (2 - ‖u‖) 0

omit [FiniteDimensional ℝ X] [MeasurableSpace X] [BorelSpace X] in
private lemma rayCont (v : X) : Continuous (ray v) := by
  unfold ray
  fun_prop

omit [MeasurableSpace X] [BorelSpace X] in
private lemma rayCompact (v : X) : HasCompactSupport (ray v) := by
  refine HasCompactSupport.of_support_subset_isCompact (isCompact_closedBall (0 : X) 2) ?_
  intro u hu
  rw [Metric.mem_closedBall, dist_zero_right]
  by_contra! h
  exact hu (by simp [ray, max_eq_right (sub_nonpos.mpr h.le)])

private lemma rayPos (e : X) (he : ‖e‖ = 1) : 0 < ∫ u, ray e u := by
  apply (rayCont e).integral_pos_of_hasCompactSupport_nonneg_nonzero (x := e)
    (rayCompact e) (fun u => mul_nonneg (abs_nonneg _) (le_max_right _ _))
  simp [ray, he]
  norm_num

private lemma rayRotate (v w : X) (h : ‖v‖ = ‖w‖) :
    (∫ u, ray v u) = ∫ u, ray w u := by
  let R := Submodule.reflection (ℝ ∙ (v - w))ᗮ
  have hr : R v = w := Submodule.reflection_sub h
  rw [← R.measurePreserving.integral_comp R.toMeasurableEquiv.measurableEmbedding (ray w)]
  simp only [← hr, ray, R.inner_map_map, R.norm_map]

private lemma rayScale (v e : X) (he : ‖e‖ = 1) :
    (∫ u, ray v u) = ‖v‖ * ∫ u, ray e u := by
  have heq : ‖v‖ = ‖‖v‖ • e‖ := by simp [norm_smul, he]
  rw [rayRotate _ _ heq, ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with u
  simp [ray, real_inner_smul_left, abs_mul, mul_assoc]

variable {V E : Type} [Fintype E]

private lemma negativeProjection (e : X) (he : ‖e‖ = 1) (a b : E → V)
    (w : E → ℝ) (p : V → X) (hp : price a b w p < 0) :
    ∃ u, (∑ i, w i * |⟪p (a i) - p (b i), u⟫|) < 0 := by
  by_contra! hn
  have h : 0 ≤ ∫ u, ∑ i, w i * ray (p (a i) - p (b i)) u := by
    apply integral_nonneg
    intro u
    simp only [ray, ← mul_assoc, ← Finset.sum_mul]
    exact mul_nonneg (hn u) (le_max_right _ _)
  rw [integral_finsetSum] at h
  · have hscale (i : E) := rayScale (p (a i) - p (b i)) e he
    simp_rw [integral_const_mul, hscale, ← mul_assoc, ← Finset.sum_mul] at h
    exact (mul_neg_of_neg_of_pos hp (rayPos e he)).not_ge h
  · intro i _
    exact ((rayCont _).integrable_of_hasCompactSupport (rayCompact _)).const_mul _

end

section
variable {V E : Type} [Fintype E] [DecidableEq V] (a b : E → V)

omit [Fintype E] in
private lemma inhabitedEdges (i : E) : (endpoints a b i).Nonempty :=
  Finset.insert_nonempty _ _

private lemma edgeLine (w : E → ℝ) (x : V → ℝ) :
    Cuts.line (endpoints a b) (inhabitedEdges a b) w x =
      ∑ i, w i * |x (a i) - x (b i)| := by
  unfold Cuts.line
  apply Finset.sum_congr rfl
  intro i _
  unfold endpoints
  rw [Finset.sup'_insert (Finset.singleton_nonempty _),
    Finset.inf'_insert (Finset.singleton_nonempty _), Finset.sup'_singleton,
    Finset.inf'_singleton, max_sub_min_eq_abs, abs_sub_comm]

end

theorem optimal {V E X : Type} [Fintype E] [DecidableEq V]
    [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    [FiniteDimensional ℝ X] [Nontrivial X] (a b : E → V) (w : E → ℝ) :
    ((∀ p : V → X, 0 ≤ price a b w p) ↔
      (∀ A, 0 ≤ TensorGeometry.Cuts.cut (endpoints a b) w A)) ∧
    ∀ p : V → X, price a b w p < 0 →
      ∃ (u : X) (t : ℝ), TensorGeometry.Cuts.cut (endpoints a b) w {v | t ≤ ⟪p v, u⟫} < 0 := by
  let _ : MeasurableSpace X := borel X
  have _ : BorelSpace X := ⟨rfl⟩
  obtain ⟨e,he⟩ := exists_norm_eq X (show (0 : ℝ) ≤ 1 by norm_num)
  obtain ⟨hequiv,hsep⟩ := Cuts.optimal (endpoints a b) (inhabitedEdges a b) w
  have separate (p : V → X) (hp : price a b w p < 0) :
      ∃ (u : X) (t : ℝ), Cuts.cut (endpoints a b) w {v | t ≤ ⟪p v, u⟫} < 0 := by
    obtain ⟨u, hu⟩ := negativeProjection e he a b w p hp
    refine ⟨u, (hsep (fun v => ⟪p v, u⟫)).2 ?_⟩
    rw [edgeLine]
    simpa only [inner_sub_left] using hu
  refine ⟨⟨?_, ?_⟩, separate⟩
  · intro hp
    apply hequiv.mp
    intro x
    rw [edgeLine]
    simpa only [price, ← sub_smul, norm_smul, he, mul_one, Real.norm_eq_abs]
      using hp (fun v => x v • e)
  · intro hc p
    by_contra! h
    obtain ⟨u,t,hu⟩ := separate p h
    exact hu.not_ge (hc _)

end TensorGeometry.Projection
