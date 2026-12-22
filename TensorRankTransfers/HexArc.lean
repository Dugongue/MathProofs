import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Quantitative tangent estimate for the overlap functional of Alman, Conner,
Michałek and Vassilevska Williams, *The sharp universal exponent for
asymptotic tensor rank*, Hexagon 2612.05793v1, §5, equations (5.5) onward.
We isolate the moment argument and improve the upper bound on the loss
from A to A/2. The radial integration by parts estimate is an explicit input.
-/
namespace HexArc

noncomputable section

open MeasureTheory

def loss (r m t M : ℝ) : ℝ := M * (r*m - r*t^2)^2 / (1+r^2*t^2)

def budget (r T t M : ℝ) : ℝ :=
  M * (1-r*t^2) * (1+r*t^2) / ((1+t^2)*(1+r^2*t^2)) * (T-t)^2

def slope (r m : ℝ) : ℝ := r*(1-r*m)/(1+r)

/-- A pointwise affine majorant in the squared radius. -/
theorem majorant {r m T t M C : ℝ}
    (hr : 0 ≤ r) (hr' : r ≤ 1) (hm : 0 ≤ m) (hd : m < T^2)
    (hT : r*T^2 ≤ 1) (ht : t^2 ≤ T^2)
    (hM : 0 ≤ M) (hc : 0 ≤ (M-C)*(m-t^2)) :
    2*(T^2-m)*(loss r m t M + slope r m*C*(m-t^2)) ≤
      (1+r^2*m)*m*budget r T t M := by
  have hrt := (mul_le_mul_of_nonneg_left ht hr).trans hT
  have hrm := (mul_le_mul_of_nonneg_left hd.le hr).trans hT
  have hs : 0 ≤ slope r m := div_nonneg (mul_nonneg hr (sub_nonneg.mpr hrm)) (by positivity)
  have hD : 0 < T^2-m := sub_pos.mpr hd
  have hq : 2*r*(1+t^2) ≤ (1+r)*(1+r*t^2) := by
    linarith [mul_nonneg (sub_nonneg.mpr hr') (sub_nonneg.mpr hrt)]
  have hsq : (T^2-m)*(m-t^2) ≤ m*(T-t)^2 := by
    linarith [sq_nonneg (m-T*t)]
  have hprod := (mul_le_mul_of_nonneg_left hsq (show 0 ≤ 2*r*(1+t^2) by positivity)).trans
    (mul_le_mul_of_nonneg_right hq (show 0 ≤ m*(T-t)^2 by positivity))
  let B := (1+r^2*m)*M*(1-r*t^2)/((1+r)*(1+t^2)*(1+r^2*t^2))
  have hb : 0 ≤ B := by
    have := sub_nonneg.mpr hrt
    unfold B
    positivity
  calc
    _ ≤ 2*(T^2-m)*(loss r m t M + slope r m*M*(m-t^2)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      linarith only [mul_nonneg hs hc]
    _ = B * (2*r*(1+t^2)*((T^2-m)*(m-t^2))) := by
      unfold B loss slope
      field_simp
      ring
    _ ≤ B * ((1+r)*(1+r*t^2)*(m*(T-t)^2)) := mul_le_mul_of_nonneg_left hprod hb
    _ = _ := by
      unfold B budget
      field_simp


/-- For any probability law satisfying the radial budget bound, the
normalized second variation A − L in (5.5) is at least A/2. Only a
single crossing of M about the second moment is needed. -/
theorem half_curvature {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {r m T C : ℝ} {M : ℝ → ℝ}
    (hr : 0 ≤ r) (hr' : r ≤ 1) (hm : 0 ≤ m) (hd : m < T^2)
    (hT : r*T^2 ≤ 1)
    (hs : ∀ᵐ t ∂μ, t^2 ≤ T^2 ∧ 0 ≤ M t ∧ 0 ≤ (M t-C)*(m-t^2))
    (hi : Integrable (fun t : ℝ => t^2) μ)
    (he : ∫ t, t^2 ∂μ = m)
    (hl : Integrable (fun t => loss r m t (M t)) μ)
    (hb : Integrable (fun t => budget r T t (M t)) μ)
    (hB : ∫ t, budget r T t (M t) ∂μ ≤ T^2-m) :
    (m+(r*m)^2)/2 ≤ m+(r*m)^2 - ∫ t, loss r m t (M t) ∂μ := by
  have hi' : Integrable (fun t : ℝ => m - t^2) μ := (integrable_const (μ := μ) m).sub hi
  have h := integral_mono_ae
    ((hl.add (hi'.const_mul (slope r m*C))).const_mul (2*(T^2-m)))
    (hb.const_mul ((1+r^2*m)*m))
    (hs.mono fun t h => majorant hr hr' hm hd hT h.1 h.2.1 h.2.2)
  rw [integral_const_mul, integral_const_mul] at h
  rw [integral_add' hl (hi'.const_mul (slope r m*C)), integral_const_mul,
    integral_sub (integrable_const m) hi, he, integral_const] at h
  simp only [probReal_univ, one_smul, sub_self, mul_zero, add_zero] at h
  have h' := h.trans (mul_le_mul_of_nonneg_left hB (by positivity))
  apply le_of_mul_le_mul_left _ (sub_pos.mpr hd)
  linarith only [h']


/-- Sharpness for the moment hypotheses. Take r = T = 1, and atoms s, 1
with relative weights 1, s. The three identities give the second moment,
the saturated radial budget and the loss, respectively. -/
theorem two_atom {s : ℝ} (hs : 0 < s) (hs' : s < 1) :
    let C := (1+s^2)/(1-s)^2
    (s^2+s)/(1+s) = s ∧
    (budget 1 1 s C + s * budget 1 1 1 C)/(1+s) = 1-s ∧
    (loss 1 s s C + s * loss 1 s 1 C)/(1+s) = (s+s^2)/2 := by
  have : 0 < 1-s := sub_pos.mpr hs'
  dsimp only [budget, loss]
  constructor
  · field_simp
    ring
  constructor <;> field_simp <;> ring

end
end HexArc


