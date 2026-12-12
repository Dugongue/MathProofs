import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# A phase transition for two tripartite resources

Each pair of terminals shares one bit with its relay, priced by the
half-perimeter rule in OpenAI, *Euclidean geometry in the asymptotic
spectrum of tensors*, Introduction. Charge the wire between the relays
at a tariff `t` per unit length. This is a weighted design problem.
Only `t = 1` corresponds to the unmodified Euclidean wire price.

The rectangle has half-sides `x ≥ y > 0`. All pairings and relay positions
are allowed. Above the threshold `x / √(x² + y²)`, the center works.
Below it, separating the relays strictly improves on the center.
-/

namespace TensorGeometry.Phase

noncomputable def len (x y : ℝ) : ℝ := Real.sqrt (x^2 + y^2)

/-- Half the terminal separation is `s`. The relay distances are `u` and `v`. -/
noncomputable def triangle (s u v : ℝ) : ℝ := s + (u+v)/2

noncomputable def columns (t x y a b c d : ℝ) : ℝ :=
  triangle y (len (x-a) (y-b)) (len (x-a) (y+b)) +
  triangle y (len (x+c) (y-d)) (len (x+c) (y+d)) + t * len (a-c) (b-d)

noncomputable def rows (t x y a b c d : ℝ) : ℝ :=
  columns t y x b a d c

noncomputable def diagonals (t x y a b c d : ℝ) : ℝ :=
  triangle (len x y) (len (x-a) (y-b)) (len (x+a) (y+b)) +
  triangle (len x y) (len (x-c) (y+d)) (len (x+c) (y-d)) + t * len (a-c) (b-d)

/-- The specified symmetric layout attains the global minimum `m`. -/
def Best (t x y u m : ℝ) : Prop :=
  columns t x y u 0 (-u) 0 = m ∧
  ∀ a b c d, m ≤ columns t x y a b c d ∧
    m ≤ rows t x y a b c d ∧ m ≤ diagonals t x y a b c d

private lemma nn (x y : ℝ) : 0 ≤ len x y := Real.sqrt_nonneg _

private lemma lensq (x y : ℝ) : len x y ^ 2 = x^2 + y^2 :=
  Real.sq_sqrt (add_nonneg (sq_nonneg _) (sq_nonneg _))

private lemma flip (x y : ℝ) : len y x = len x y := by
  unfold len
  rw [add_comm]

private lemma horiz (x y : ℝ) : x ≤ len x y := by
  nlinarith only [lensq x y, sq_nonneg y, nn x y]

private lemma project (x y u v : ℝ) :
    x*u + y*v ≤ len x y * len u v := by
  have hi : (x*u+y*v)^2 + (x*v-y*u)^2 = (len x y * len u v)^2 := by
    rw [mul_pow, lensq, lensq]
    ring
  nlinarith only [hi, sq_nonneg (x*v-y*u), mul_nonneg (nn x y) (nn u v)]


private lemma cols (r s t x y a b c d : ℝ) (hr : 0 ≤ r) (hc : r ≤ t * len r s) :
    2*y*len r s + 2*(r*x + s*y) ≤ len r s * columns t x y a b c d := by
  unfold columns triangle
  linarith only [project r s (x-a) (y-b), project r s (x-a) (y+b),
    project r s (x+c) (y-d), project r s (x+c) (y+d),
    mul_le_mul_of_nonneg_left (horiz (a-c) (b-d)) hr,
    mul_le_mul_of_nonneg_right hc (nn (a-c) (b-d))]

private lemma lower (r s t x y m : ℝ) (hx : y ≤ x) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (hp : 0 < len r s) (hc : r ≤ t * len r s)
    (hm : m * len r s = 2*y*len r s + 2*(r*x + s*y)) :
    ∀ a b c d, m ≤ columns t x y a b c d ∧
      m ≤ rows t x y a b c d ∧ m ≤ diagonals t x y a b c d := by
  intro a b c d
  refine ⟨?_, ?_, ?_⟩
  · apply le_of_mul_le_mul_left _ hp
    linarith only [hm, cols r s t x y a b c d hr hc]
  · apply le_of_mul_le_mul_left _ hp
    unfold rows
    linarith only [hm, cols r s t y x b a d c hr hc,
      mul_nonneg (sub_nonneg.mpr hx) (sub_nonneg.mpr (horiz r s)), mul_le_mul_of_nonneg_left hx hs]
  · apply le_of_mul_le_mul_left _ hp
    unfold diagonals triangle
    have ht : 0 ≤ t * len r s := hr.trans hc
    linarith only [hm, project r s (x-a) (y-b), project r s (x+a) (y+b),
      project r s (x-c) (y+d), project r s (x+c) (y-d),
      mul_nonneg ht (nn (a-c) (b-d)),
      mul_le_mul_of_nonneg_left (hx.trans (horiz x y)) hp.le]

private lemma symmetric (t x y u : ℝ) (hu : 0 ≤ u) :
    columns t x y u 0 (-u) 0 = 2*y + 2*len (x-u) y + 2*t*u := by
  have hh : len (u - -u) 0 = u - -u := by
    unfold len
    rw [zero_pow (by decide : 2 ≠ 0), add_zero, Real.sqrt_sq (by linarith)]
  unfold columns triangle
  simp only [sub_zero, add_zero, ← sub_eq_add_neg, hh]
  ring

theorem optimal (t x y : ℝ) (ht : 0 ≤ t) (hy : 0 < y) (hx : y ≤ x) :
    (x ≤ t * len x y → Best t x y 0 (2*y + 2*len x y)) ∧
    (t * len x y < x →
      let z := Real.sqrt (1-t^2)
      let u := x - t * (y / z)
      let m := 2*y + 2*(t*x + z*y)
      0 < z ∧ 0 < u ∧ m < 2*y + 2*len x y ∧ Best t x y u m) := by
  have hx0 := hy.trans_le hx
  have hd : 0 < len x y := hx0.trans_le (horiz x y)
  constructor
  · intro h
    refine ⟨?_, lower x y t x y _ hx hx0.le hy.le hd h ?_⟩
    · rw [symmetric t x y 0 le_rfl, sub_zero, mul_zero, add_zero]
    · linarith only [lensq x y]
  · intro h
    let z := Real.sqrt (1-t^2)
    let w := y / z
    have ht1 : t < 1 := by
      by_contra! hn
      nlinarith only [hn, h, hd, horiz x y]
    have hz : 0 < z := Real.sqrt_pos.mpr (by nlinarith)
    have hzs : z^2 = 1-t^2 := Real.sq_sqrt (by nlinarith)
    have hl : len t z = 1 := by
      nlinarith only [lensq t z, hzs, nn t z]
    have hw : 0 < w := div_pos hy hz
    have hwz : w*z = y := div_mul_cancel₀ y hz.ne'
    have hsep : t*y < z*x := by
      have hid : (z*x)^2 - (t*y)^2 = x^2 - (t * len x y)^2 := by
        rw [mul_pow, mul_pow, mul_pow, lensq, hzs]
        ring
      have hh : (t * len x y)^2 < x^2 := by nlinarith only [h, mul_nonneg ht hd.le]
      nlinarith only [hh, hid, mul_nonneg hz.le hx0.le]
    have hu : 0 < x - t*w := by
      apply pos_of_mul_pos_left _ hz.le
      linarith only [hsep, congrArg (fun v : ℝ => t*v) hwz]
    have hlt : t*x + z*y < len x y := by
      have hid : (t*x + z*y)^2 + (z*x - t*y)^2 = (len x y)^2 := by
        linear_combination (x^2+y^2)*hzs - lensq x y
      nlinarith only [hid, sq_pos_of_pos (sub_pos.mpr hsep), hd]
    have ha : len (t*w) y = w := by
      have he : (len (t*w) y)^2 = w^2 := by
        rw [lensq, ← hwz, mul_pow, mul_pow, hzs]
        ring
      nlinarith only [he, nn (t*w) y, hw]
    change 0 < z ∧ 0 < x - t*w ∧ 2*y + 2*(t*x + z*y) < 2*y + 2*len x y ∧
      Best t x y (x - t*w) (2*y + 2*(t*x + z*y))
    refine ⟨hz, hu, by linarith only [hlt], ?_, lower t z t x y _ hx ht hz.le
      (by rw [hl]; norm_num) (by rw [hl, mul_one]) (by rw [hl]; ring)⟩
    rw [symmetric t x y _ hu.le, show x - (x - t*w) = t*w by ring, ha]
    linear_combination -2*w*hzs + 2*z*hwz

end TensorGeometry.Phase
