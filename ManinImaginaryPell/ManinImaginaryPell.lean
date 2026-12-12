import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Detecting integers in imaginary quadratic orders with two Pell equations

For a negative integer d, work in the order with basis 1, √d. The norm
form is positive definite. Every solution of X² − 3Y² = 1 in this order
already has rational integer coordinates. Two such solutions let us
force a candidate integer into a rational congruence class with a modulus
strictly larger than the absolute value of its imaginary coefficient.
-/

namespace ManinKP.ImaginaryOrder

private theorem three_nonsquare (n : ℤ) : (3 : ℤ) ≠ n * n := by
  intro h
  rcases show n ≤ -2 ∨ n = -1 ∨ n = 0 ∨ n = 1 ∨ 2 ≤ n by omega with
    h' | rfl | rfl | rfl | h' <;> nlinarith

private theorem no_negative_unit (s t : ℤ) : s*s - 3*t*t ≠ -1 := by
  intro h
  have hz := congrArg (fun a : ℤ => (a : ZMod 3)) h
  have h3 : (3 : ZMod 3) = 0 := by decide
  have hx : (s : ZMod 3) * s = -1 := by simpa [h3] using hz
  exact (show ∀ z : ZMod 3, z*z ≠ -1 by decide) _ hx

private theorem real_aux {d r s t u : ℤ} (hd : d < 0)
    (hr : r*r + d*s*s - 3*(t*t + d*u*u) = 1) (hi : r*s = 3*t*u) :
    s = 0 ∧ u = 0 := by
  let b := s*s - 3*u*u
  have he : b - d*b*b = -(3 * (r*u - s*t)^2) := by
    dsimp [b]
    linear_combination -(s*s - 3*u*u) * hr + (r*s - 3*t*u) * hi
  have hb : b + b*b ≤ 0 := by
    nlinarith only [he, sq_nonneg (r*u-s*t),
      mul_nonneg (show 0 ≤ -d-1 by omega) (mul_self_nonneg b)]
  have hz : b = 0 := by
    have h1 := show b ≠ -1 from no_negative_unit s u
    by_contra h
    rcases show b ≤ -2 ∨ 1 ≤ b by omega with h' | h' <;> nlinarith
  have heq : (⟨s,u⟩ : Zsqrtd 3) = 0 :=
    (Zsqrtd.norm_eq_zero three_nonsquare _).mp hz
  exact Zsqrtd.ext_iff.mp heq

theorem pell_real {d : ℤ} (hd : d < 0) {x y : Zsqrtd d}
    (h : x*x - 3*y*y = 1) : x.im = 0 ∧ y.im = 0 := by
  have hr := congrArg Zsqrtd.re h
  have hi := congrArg Zsqrtd.im h
  simp at hr hi
  exact real_aux (r := x.re) (t := y.re) hd (by linarith) (by linarith)

theorem guard_ne_zero {d : ℤ} (hd : d < 0) {a b c : Zsqrtd d}
    (h : (2*b-1)*(3*b-1) = c*a) : a ≠ 0 := by
  intro ha
  rw [ha, mul_zero] at h
  have hn := congrArg Zsqrtd.norm h
  rw [Zsqrtd.norm_mul, Zsqrtd.norm_zero] at hn
  rcases mul_eq_zero.mp hn with h' | h'
  · have he := congrArg Zsqrtd.re ((Zsqrtd.norm_eq_zero_iff hd _).mp h')
    simp at he
    omega
  · have he := congrArg Zsqrtd.re ((Zsqrtd.norm_eq_zero_iff hd _).mp h')
    simp at he
    omega

theorem small_residue {d : ℤ} (hd : d < 0) {z w : Zsqrtd d} {m : ℤ} (hm : m ≠ 0)
    (hw : (m : Zsqrtd d) = 2*(z+1)*w) (hz : m ∣ z.im) : z.im = 0 := by
  have hn := congrArg Zsqrtd.norm hw
  have two : Zsqrtd.norm (2 : Zsqrtd d) = 4 := by norm_num [Zsqrtd.norm_def]
  rw [Zsqrtd.norm_intCast, Zsqrtd.norm_mul, Zsqrtd.norm_mul, two] at hn
  have hw' : w.norm ≠ 0 := by
    intro he
    rw [he,mul_zero] at hn
    exact hm (eq_zero_of_mul_self_eq_zero hn)
  have hw1 : 1 ≤ w.norm := by
    have := Zsqrtd.norm_nonneg hd.le w
    omega
  have hl : z.im * z.im ≤ (z+1).norm := by
    simp [Zsqrtd.norm_def]
    nlinarith only [sq_nonneg (z.re+1),
      mul_nonneg (show 0 ≤ -d-1 by omega) (mul_self_nonneg z.im)]
  by_contra h
  obtain ⟨k,hk⟩ := hz
  have hk' : k ≠ 0 := by intro h0; rw [h0,mul_zero] at hk; exact h hk
  have h1 : m*m ≤ z.im*z.im := by
    rw [hk]
    have one : 1 ≤ k*k := by
      rcases lt_or_gt_of_ne hk' with h' | h' <;> nlinarith
    nlinarith only [mul_le_mul_of_nonneg_left one (mul_self_nonneg m)]
  have ht := mul_le_mul_of_nonneg_left hw1 (Zsqrtd.norm_nonneg hd.le (z+1))
  nlinarith only [hn, h1, hl, ht, mul_self_pos.mpr hm]

/-- Eight witnesses and five equations suffice for the test. -/
def Test {R : Type*} [CommRing R] (z : R) : Prop :=
  ∃ a b x y r s t w : R, a*a - 3*b*b = 1 ∧ x*x - 3*y*y = 1 ∧
    (2*r-1)*(3*r-1) = s*b ∧ y = b*(z+(a-1)*t) ∧ a-1 = 2*(z+1)*w

theorem sound {d : ℤ} (hd : d < 0) {z : Zsqrtd d} (hz : Test z) :
    ∃ m : ℤ, (m : Zsqrtd d) = z := by
  obtain ⟨a,b,x,y,r,s,t,w,hab,hxy,hg,hy,hw⟩ := hz
  obtain ⟨ha,hb⟩ := pell_real hd hab
  have hy0 := (pell_real hd hxy).2
  have hb0 : b.re ≠ 0 := by
    intro h
    exact guard_ne_zero hd hg (Zsqrtd.ext_iff.mpr ⟨h,hb⟩)
  have hm : a.re - 1 ≠ 0 := by
    have he := congrArg Zsqrtd.re hab
    simp [ha,hb] at he
    intro hm
    rw [sub_eq_zero.mp hm] at he
    nlinarith [mul_self_pos.mpr hb0]
  have hi' : b.re * (z.im + (a.re-1)*t.im) = 0 := by
    simpa [hy0,ha,hb] using (congrArg Zsqrtd.im hy).symm
  have hdvd : a.re - 1 ∣ z.im := by
    refine ⟨-t.im, ?_⟩
    linarith [(mul_eq_zero.mp hi').resolve_left hb0]
  have he : ((a.re - 1 : ℤ) : Zsqrtd d) = 2*(z+1)*w := by
    rw [← hw, Int.cast_sub, Int.cast_one]
    have h : (a.re : Zsqrtd d) = a := by
      apply Zsqrtd.ext_iff.mpr
      simp [ha]
    rw [h]
  refine ⟨z.re, Zsqrtd.ext_iff.mpr ?_⟩
  simp [small_residue hd hm he hdvd]

end ManinKP.ImaginaryOrder
