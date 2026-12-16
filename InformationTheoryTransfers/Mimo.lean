import Mathlib.InformationTheory.Hamming
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# Sharp simultaneous approximation of block and metric Bayes risks

The simultaneous bit and block objectives in anadim's work on Gaussian MIMO
detection motivate a distribution-free question at finite block length.
For block factor `1 + B`, where `0 < B ≤ 1`, the optimal metric factor is
`1 / B` for a deterministic decision and `1 + (1 - B)^2 / (4 * B)` with
randomization. The upper bounds use only the triangle inequality and two
Bayes actions. The lower bounds use ordinary unweighted binary Hamming loss.
All risks may use unnormalized posterior weights.
-/

noncomputable section
open Finset
namespace DetectionTransfer

section Upper
variable {α : Type*} [Fintype α] (p : α → ℝ) (d : α → α → ℝ)

def cost (a : α) : ℝ := ∑ x, p x * d a x

def miss (a : α) : ℝ := (∑ x, p x) - p a

structure Geometry : Prop where
  nonneg : ∀ x y, 0 ≤ d x y
  self : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  triangle : ∀ x y z, d x z ≤ d x y + d y z

private theorem compareCosts (hp : ∀ x, 0 ≤ p x) (hd : Geometry d) (m a : α) :
    0 ≤ miss p m ∧ p m * d m a ≤ cost p d a ∧
    cost p d m ≤ cost p d a + (miss p m - p m) * d m a := by
  classical
  let s := (univ : Finset α).erase m
  have he : miss p m = ∑ x ∈ s, p x := by
    unfold miss
    exact sub_eq_of_eq_add (sum_erase_add _ _ (mem_univ m)).symm
  have hs (y : α) : cost p d y = (∑ x ∈ s, p x * d y x) + p m * d y m :=
    (sum_erase_add _ (fun x => p x * d y x) (mem_univ m)).symm
  rw [he, hs a, hs m, hd.self m, hd.symm a m]
  have h := sum_le_sum (s := s) (fun x _ =>
    mul_le_mul_of_nonneg_left (hd.triangle m a x) (hp x))
  simp only [mul_add, sum_add_distrib, ← sum_mul] at h
  refine ⟨sum_nonneg (fun x _ => hp x), ?_, ?_⟩
  · exact le_add_of_nonneg_left (sum_nonneg (fun x _ => mul_nonneg (hp x) (hd.nonneg a x)))
  · linarith

/-- Choose a metric Bayes action when the mode is light, otherwise the mode. -/
theorem deterministic (hp : ∀ x, 0 ≤ p x) (hd : Geometry d)
    (m a : α) {B : ℝ} (hb : 0 < B) (hb' : B ≤ 1) :
    ∃ y, miss p y ≤ (1 + B) * miss p m ∧ cost p d y ≤ (1 / B) * cost p d a := by
  obtain ⟨hq, ha, hm⟩ := compareCosts p d hp hd m a
  have h0 := (mul_nonneg (hp m) (hd.nonneg m a)).trans ha
  by_cases h : p m ≤ B * miss p m
  · refine ⟨a, ?_, ?_⟩
    · unfold miss at *
      linarith [hp a]
    · rw [div_mul_eq_mul_div, le_div_iff₀ hb]
      nlinarith
  · refine ⟨m, by nlinarith, ?_⟩
    rw [div_mul_eq_mul_div, le_div_iff₀ hb]
    linarith only [mul_le_mul_of_nonneg_right hm hb.le,
      mul_le_mul_of_nonneg_right ha (sub_nonneg.mpr hb'),
      mul_le_mul_of_nonneg_right (le_of_not_ge h) (hd.nonneg m a)]

/-- Mix the mode with a metric Bayes action. The coin depends only on the
posterior mass of the mode and the requested block factor. -/
theorem randomized (hp : ∀ x, 0 ≤ p x) (hd : Geometry d)
    (m a : α) {B : ℝ} (hb : 0 < B) :
    ∃ w : ℝ, 0 ≤ w ∧ w ≤ 1 ∧
      w * miss p m + (1 - w) * miss p a ≤ (1 + B) * miss p m ∧
      w * cost p d m + (1 - w) * cost p d a ≤
        (1 + (1 - B)^2 / (4 * B)) * cost p d a := by
  obtain ⟨hq, ha, hm⟩ := compareCosts p d hp hd m a
  let H := (1 - B)^2 / (4 * B)
  have hH : 0 ≤ H := by unfold H; positivity
  have h0 := (mul_nonneg (hp m) (hd.nonneg m a)).trans ha
  by_cases h : p m ≤ B * miss p m
  · refine ⟨0, le_rfl, zero_le_one, ?_, ?_⟩
    · unfold miss at *
      linarith [hp a]
    · linarith [mul_nonneg hH h0]
  let w := (p m - B * miss p m) / p m
  have hpos : 0 < p m := lt_of_le_of_lt (mul_nonneg hb.le hq) (lt_of_not_ge h)
  have hw : w * p m = p m - B * miss p m := div_mul_cancel₀ _ hpos.ne'
  have hw0 : 0 ≤ w := div_nonneg (sub_nonneg.mpr (le_of_not_ge h)) hpos.le
  have hw1 : w ≤ 1 := (div_le_iff₀ hpos).mpr (by nlinarith)
  refine ⟨w, hw0, hw1, ?_, ?_⟩
  · have hex : miss p a = miss p m + p m - p a := by unfold miss; ring
    rw [hex]
    linarith only [hw, mul_nonneg (sub_nonneg.mpr hw1) (hp a)]
  · have ht : w * (miss p m - p m) ≤ H * p m := by
      apply le_of_mul_le_mul_right _ hpos
      rw [show w * (miss p m - p m) * p m = w * p m * (miss p m - p m) by ring, hw]
      unfold H
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ (by positivity : 0 < 4 * B)]
      linarith only [sq_nonneg (2 * B * miss p m - (1 + B) * p m)]
    linarith only [mul_le_mul_of_nonneg_left hm hw0,
      mul_le_mul_of_nonneg_right ht (hd.nonneg m a), mul_le_mul_of_nonneg_left ha hH]

theorem hammingGeometry (n : ℕ) :
    Geometry (fun x y : Fin n → Bool => (hammingDist x y : ℝ)) where
  nonneg _ _ := Nat.cast_nonneg _
  self _ := by simp
  symm x y := by rw [hammingDist_comm x y]
  triangle x y z := by exact_mod_cast hammingDist_triangle x y z

end Upper

section Sharpness

abbrev Word (n : ℕ) := Fin n → Bool
variable {n : ℕ}

def ones : Word n := fun _ => true
def zeros : Word n := fun _ => false
def spike (i : Fin n) : Word n := fun j => decide (j = i)
def ham (z y : Word n) : ℝ := hammingDist z y

/-- Give the all-ones word weight n and each singleton weight r.
Scaling all masses by the same number leaves the approximation factors unchanged. -/
def cloudCost (r : ℝ) (z : Word n) : ℝ :=
  n * ham z ones + r * ∑ i : Fin n, ham z (spike i)

def cloudMiss (r : ℝ) (z : Word n) : ℝ :=
  n + (n : ℝ) * r - (if z = ones then (n : ℝ) else 0) -
    (if ∃ i, z = spike i then r else 0)

private theorem zero_one : ham (zeros : Word n) ones = n := by
  simp [ham, zeros, ones, hammingDist]

private theorem zero_spike (i : Fin n) : ham zeros (spike i) = 1 := by
  simp [ham, zeros, spike, hammingDist]
  rw [show (univ.filter fun j => j = i) = {i} by ext; simp, card_singleton]

private theorem zero_cost (r : ℝ) :
    cloudCost r (zeros : Word n) = (n : ℝ) * (n + r) := by
  simp only [cloudCost, zero_one, zero_spike, sum_const, card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  ring

private theorem one_miss {r : ℝ} (hr : 1 ≤ r) :
    cloudMiss r (ones : Word n) ≤ (n : ℝ) * r := by
  unfold cloudMiss
  rw [if_pos rfl]
  split <;> linarith

private theorem other_miss {r : ℝ} (hr : 1 ≤ r) (z : Word n) (hz : z ≠ ones) :
    n + (n : ℝ) * r - r ≤ cloudMiss r z := by
  unfold cloudMiss
  rw [if_neg hz]
  split <;> linarith

private theorem mass_sum (z : Word n) :
    (n : ℝ) * (n - 1) ≤ n * ham z ones + ∑ i : Fin n, ham z (spike i) := by
  have hd : Geometry (@ham n) := hammingGeometry n
  have h (i : Fin n) : (n : ℝ) - 1 ≤ ham z ones + ham z (spike i) := by
    linarith only [hd.triangle zeros (spike i) ones, hd.triangle (spike i) z ones,
      hd.symm (spike i) z, zero_spike i, @zero_one n]
  have hs := sum_le_sum (s := univ) (fun i _ => h i)
  simpa only [sum_add_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] using hs

private theorem one_cost {r : ℝ} (hr : 1 ≤ r) :
    r * ((n : ℝ) * (n - 1)) ≤ cloudCost r (ones : Word n) := by
  have h := mul_le_mul_of_nonneg_left (mass_sum (ones : Word n)) (by linarith : 0 ≤ r)
  have hd : Geometry (@ham n) := hammingGeometry n
  simpa only [cloudCost, hd.self, mul_zero, zero_add] using h

/-- A supporting line valid for every binary output, including outputs of zero mass. -/
theorem cloud_support {r : ℝ} (hr : 1 ≤ r) (hn : 1 < (n : ℝ)) (z : Word n) :
    (n : ℝ) * (n - 1) * r^2 ≤ cloudCost r z + n * (r - 1) * cloudMiss r z := by
  have hc : 0 ≤ (n : ℝ) * (r - 1) := mul_nonneg (Nat.cast_nonneg _) (by linarith)
  by_cases hz : z = ones
  · subst z
    have he : ¬ ∃ i : Fin n, (ones : Word n) = spike i := by
      rintro ⟨i, hi⟩
      have h := zero_spike i
      rw [← hi, zero_one] at h
      linarith
    have h := one_cost (n := n) hr
    unfold cloudMiss
    rw [if_pos rfl, if_neg he]
    linarith only [h, mul_nonneg hc (by linarith : 0 ≤ r)]
  · have hd : Geometry (@ham n) := hammingGeometry n
    have hs : 0 ≤ ∑ i : Fin n, ham z (spike i) := sum_nonneg (fun i _ => hd.nonneg _ _)
    unfold cloudCost
    linarith only [mass_sum z, mul_le_mul_of_nonneg_left (other_miss hr z hz) hc,
      mul_nonneg (sub_nonneg.mpr hr) hs, hc]

/-- Every smaller deterministic factor fails in some dimension, even comparing
to the specific competitors consisting entirely of ones and entirely of zeros. -/
theorem deterministic_sharp {B K : ℝ} (hb : 0 < B) (hk : 1 ≤ K) (hlt : K < 1 / B) :
    ∃ (n : ℕ) (r : ℝ), 1 ≤ r ∧ 1 < (n : ℝ) ∧ ∀ z : Word n,
      cloudMiss r z ≤ (1 + B) * cloudMiss r (ones : Word n) →
      K * cloudCost r (zeros : Word n) < cloudCost r z := by
  obtain ⟨r, hkr, hrb⟩ := exists_between hlt
  have hr := hk.trans hkr.le
  have hpos : 0 < 1 - r * B := sub_pos.mpr ((lt_div_iff₀ hb).mp hrb)
  obtain ⟨n, hn⟩ := exists_nat_gt (max 1 (max (r / (1 - r * B)) ((r + K*r) / (r - K))))
  obtain ⟨hn1, hn2⟩ := max_lt_iff.mp hn
  obtain ⟨h1, h2⟩ := max_lt_iff.mp hn2
  have ht := (div_lt_iff₀ hpos).mp h1
  have hs := (div_lt_iff₀ (sub_pos.mpr hkr)).mp h2
  refine ⟨n, r, hr, hn1, ?_⟩
  intro z hz
  have hm := hz.trans (mul_le_mul_of_nonneg_left (one_miss hr) (by linarith))
  have he : z = ones := by
    by_contra h
    linarith only [ht, hm, other_miss hr z h]
  rw [he, zero_cost]
  linarith only [one_cost (n := n) hr, mul_lt_mul_of_pos_left hs (by linarith : 0 < (n : ℝ))]

/-- The randomized lower bound allows an arbitrary distribution on all binary outputs. -/
theorem randomized_sharp {B K : ℝ} (hb : 0 < B) (hb' : B ≤ 1)
    (hlt : K < 1 + (1 - B)^2 / (4 * B)) :
    ∃ (n : ℕ) (r : ℝ), 1 ≤ r ∧ 1 < (n : ℝ) ∧ ∀ q : Word n → ℝ,
      (∀ z, 0 ≤ q z) → (∑ z, q z) = 1 →
      (∑ z, q z * cloudMiss r z) ≤ (1 + B) * cloudMiss r (ones : Word n) →
      K * cloudCost r (zeros : Word n) < ∑ z, q z * cloudCost r z := by
  let r := (1 + B) / (2 * B)
  have hr : 1 ≤ r := (le_div_iff₀ (by positivity : 0 < 2 * B)).mpr (by linarith)
  have hi : r^2 - (r - 1) * (1 + B) * r = 1 + (1 - B)^2 / (4 * B) := by
    unfold r
    field_simp
    ring
  have hpos : 0 < r^2 - (r - 1) * (1 + B) * r - K := by linarith
  obtain ⟨n, hn⟩ := exists_nat_gt (max 1 ((r^2 + K*r) / (r^2 - (r - 1) * (1+B) * r - K)))
  obtain ⟨hn1, hn2⟩ := max_lt_iff.mp hn
  have ht := (div_lt_iff₀ hpos).mp hn2
  refine ⟨n, r, hr, hn1, ?_⟩
  intro q hq hsum hblock
  have hc : 0 ≤ (n : ℝ) * (r - 1) := mul_nonneg (Nat.cast_nonneg _) (by linarith)
  have hm := hblock.trans (mul_le_mul_of_nonneg_left (one_miss hr) (by linarith))
  have hs := sum_le_sum (s := univ) (fun z _ =>
    mul_le_mul_of_nonneg_left (cloud_support hr hn1 z) (hq z))
  have he (z : Word n) : q z * ((n : ℝ) * (r - 1) * cloudMiss r z) =
      (n : ℝ) * (r - 1) * (q z * cloudMiss r z) := by ring
  simp only [mul_add, he,
    sum_add_distrib, ← sum_mul, ← mul_sum, hsum, one_mul] at hs
  rw [zero_cost]
  linarith only [hs, mul_le_mul_of_nonneg_left hm hc,
    mul_lt_mul_of_pos_left ht (by linarith : 0 < (n : ℝ))]

end Sharpness

end DetectionTransfer
