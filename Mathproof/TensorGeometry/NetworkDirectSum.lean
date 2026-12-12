import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Exact dimensional separation for a sum of three wires

On three sites take one wire of dimension q on each pair, repeating the
first summand m times. OpenAI, *Euclidean geometry in the asymptotic
spectrum of tensors*, Introduction, gives the normalized spectral value
of the direct sum as m q^x + q^y + q^z. Here x, y and z are the three
distances divided by the semiperimeter. Set m = q^r. We solve the formula
for all real q > 1 and r ≥ 0, including the integral resource cases.

A nonzero triangle has normalized side sum 2 with each side in [0,1].
A line placement has a side equal to 1, and a two-site placement has a
side equal to 0. Minimizers below are given by their normalized sides.
This computes price tests, without asserting their sufficiency for a
restriction.
-/

namespace TensorGeometry.DirectSum

def Triangle (x y z : ℝ) : Prop :=
  x+y+z = 2 ∧ 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ x ≤ 1 ∧ y ≤ 1 ∧ z ≤ 1

def Line (x y z : ℝ) : Prop := Triangle x y z ∧ (x = 1 ∨ y = 1 ∨ z = 1)

def Cut (x y z : ℝ) : Prop := Triangle x y z ∧ (x = 0 ∨ y = 0 ∨ z = 0)

noncomputable def score (q r x y z : ℝ) := q ^ (r+x) + q ^ y + q ^ z

def Best (q r : ℝ) (P : ℝ → ℝ → ℝ → Prop) (x y z m : ℝ) : Prop :=
  P x y z ∧ score q r x y z = m ∧ ∀ a b c, P a b c → m ≤ score q r a b c

section
variable {q r : ℝ}

private lemma tangent (hq : 1 < q) (s t : ℝ) :
    q^t * (Real.log q * (s-t) + 1) ≤ q^s := by
  have hp : 0 < q := by linarith
  have h := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (Real.log q * (s-t)))
    (Real.rpow_pos_of_pos hp t).le
  rwa [← Real.rpow_def_of_pos hp, ← Real.rpow_add hp, add_sub_cancel] at h

private lemma tangentStrict (hq : 1 < q) {s t : ℝ} (hne : s ≠ t) :
    q^t * (Real.log q * (s-t) + 1) < q^s := by
  have hp : 0 < q := by linarith
  have h := mul_lt_mul_of_pos_left (Real.add_one_lt_exp
    (mul_ne_zero (Real.log_pos hq).ne' (sub_ne_zero.mpr hne))) (Real.rpow_pos_of_pos hp t)
  rwa [← Real.rpow_def_of_pos hp, ← Real.rpow_add hp, add_sub_cancel] at h

private lemma exchange (hq : 1 < q) (hr : 0 ≤ r) (x y z : ℝ) (hxy : x ≤ y) :
    score q r x y z ≤ score q r y x z := by
  have hp : 0 < q := by linarith
  have hm : 1 ≤ q^r := by
    simpa using Real.rpow_le_rpow_of_exponent_le hq.le hr
  have hd := Real.rpow_le_rpow_of_exponent_le hq.le hxy
  unfold score
  rw [Real.rpow_add hp, Real.rpow_add hp]
  linarith only [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hd)]

private lemma binary (hq : 1 < q) (hr : 0 ≤ r) :
    Best q r Cut 0 1 1 (q^r + 2*q) := by
  have hb : score q r 0 1 1 = q^r + 2*q := by
    simp [score]
    ring
  refine ⟨by norm_num [Cut, Triangle], hb, ?_⟩
  rintro a b c ⟨⟨he,_,_,_,ha,hb',hc⟩,h⟩
  rw [← hb]
  rcases h with h | h | h
  · rw [h, show b = 1 by linarith, show c = 1 by linarith]
  · rw [h, show a = 1 by linarith, show c = 1 by linarith]
    exact exchange hq hr 0 1 1 zero_le_one
  · rw [h, show a = 1 by linarith, show b = 1 by linarith]
    unfold score
    exact le_trans (exchange hq hr 0 1 1 zero_le_one) (by unfold score; linarith)

private lemma balancedLine (hq : 1 < q) (hr : 0 ≤ r) (v : ℝ) (hv : 2*v = 1+r)
    (a b c : ℝ) (hl : Line a b c) : q + 2*q^v ≤ score q r a b c := by
  have aux (x y : ℝ) (h : x + y = 1) : q + 2*q^v ≤ score q r x 1 y := by
    unfold score
    rw [Real.rpow_one]
    linarith only [tangent hq (r+x) v, tangent hq y v,
      congrArg (fun t => q^v * Real.log q * t) (show r+x+y = 2*v by linarith)]
  rcases hl with ⟨⟨he,_,_,_,_,hb,_⟩,h|h|h⟩
  · subst a
    exact (aux b c (by linarith)).trans (exchange hq hr b 1 c hb)
  · subst b
    exact aux a c (by linarith)
  · subst c
    convert aux a b (by linarith) using 1
    unfold score
    ring

private lemma collapsed (hq : 1 < q) (hr : 1 ≤ r) :
    Best q r Triangle 0 1 1 (q^r + 2*q) := by
  have h := binary hq (show 0 ≤ r by linarith)
  refine ⟨h.1.1,h.2.1,?_⟩
  rintro a b c ⟨he,ha,_⟩
  have hm := Real.rpow_le_rpow_of_exponent_le hq.le hr
  have hb := tangent hq b 1
  have hc := tangent hq c 1
  rw [Real.rpow_one] at hm hb hc
  unfold score
  linarith only [hb, hc, tangent hq (r+a) r,
    mul_nonneg (sub_nonneg.mpr hm) (mul_nonneg (Real.log_pos hq).le ha),
    congrArg (fun t => q * Real.log q * t) he]

end

theorem optimal (q r : ℝ) (hq : 1 < q) (hr : 0 ≤ r) :
    Best q r Cut 0 1 1 (q^r + 2*q) ∧
    (r < 1 →
      let u := (2+r)/3
      let v := (1+r)/2
      Best q r Triangle (u-r) u u (3*q^u) ∧
      Best q r Line (v-r) 1 v (q + 2*q^v) ∧
      3*q^u < q + 2*q^v ∧ q + 2*q^v < q^r + 2*q) ∧
    (1 ≤ r → Best q r Triangle 0 1 1 (q^r + 2*q) ∧
      Best q r Line 0 1 1 (q^r + 2*q)) := by
  have hcut := binary hq hr
  refine ⟨hcut, ?_, ?_⟩
  · intro h
    dsimp only
    let u := (2+r)/3
    let v := (1+r)/2
    have hu : 3*u = 2+r := by unfold u; ring
    have hv : 2*v = 1+r := by unfold v; ring
    change Best q r Triangle (u-r) u u (3*q^u) ∧ Best q r Line (v-r) 1 v (q+2*q^v) ∧
      3*q^u < q+2*q^v ∧ q+2*q^v < q^r+2*q
    refine ⟨⟨?_,?_,?_⟩, ⟨?_,?_,balancedLine hq hr v hv⟩, ?_, ?_⟩
    · unfold Triangle
      exact ⟨by linarith, by linarith, by linarith, by linarith,
        by linarith, by linarith, by linarith⟩
    · unfold score
      rw [show r + (u-r) = u by ring]
      ring
    · rintro a b c ⟨he,_⟩
      unfold score
      linarith only [tangent hq (r+a) u, tangent hq b u, tangent hq c u,
        congrArg (fun t => q^u * Real.log q * t) (show r+a+b+c = 3*u by linarith)]
    · exact ⟨⟨by linarith, by linarith, by linarith, by linarith,
        by linarith, by linarith, by linarith⟩, Or.inr (Or.inl rfl)⟩
    · unfold score
      rw [show r + (v-r) = v by ring, Real.rpow_one]
      ring
    · have hl := tangentStrict hq (show (1:ℝ) ≠ u by linarith)
      rw [Real.rpow_one] at hl
      linarith only [hl, tangent hq v u,
        congrArg (fun t => q^u * Real.log q * t) (show 1+2*v = 3*u by linarith)]
    · have hl := tangentStrict hq (show (1:ℝ) ≠ v by linarith)
      rw [Real.rpow_one] at hl
      linarith only [hl, tangent hq r v, congrArg (fun t => q^v * Real.log q * t) hv]
  · intro h
    have hc := collapsed hq h
    exact ⟨hc, ⟨hc.1,Or.inr (Or.inl rfl)⟩,hc.2.1,fun a b c hl => hc.2.2 a b c hl.1⟩

end TensorGeometry.DirectSum
