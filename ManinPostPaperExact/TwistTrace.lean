/-
Copyright (c) 2026 The PaperLib contributors. All rights reserved.
Released under the Apache License, Version 2.0.
The affine count lemma is adapted from PaperLib/FieldTheory/Finite/QuadraticCharacter.lean
at https://github.com/google-deepmind/formal-papers/tree/642cfe616ff9cac7357068d0bb3f4043ef4a7be6.
This file ports that lemma to the compatible Mathlib API and adds the short-model twist proofs.
-/
import Mathlib.NumberTheory.LegendreSymbol.Basic
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ManinFormalNext.TwistTrace

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- The affine square-root count, adapted from PaperLib. -/
theorem affine_count (hF : ringChar F ≠ 2) (f : F → F) :
    (Fintype.card {p : F × F // p.2 ^ 2 = f p.1} : ℤ) =
      (Fintype.card F : ℤ) + ∑ x : F, quadraticChar F (f x) := by
  rw [Fintype.card_congr (Equiv.subtypeProdEquivSigmaSubtype fun x y ↦ y ^ 2 = f x),
    Fintype.card_sigma, Nat.cast_sum]
  have hfib (x : F) : (Fintype.card {y : F // y ^ 2 = f x} : ℤ) = 1 + quadraticChar F (f x) := by
    have hcard := quadraticChar_card_sqrts hF (f x)
    rw [Set.toFinset_card] at hcard
    change (Fintype.card {y : F // y ^ 2 = f x} : ℤ) = quadraticChar F (f x) + 1 at hcard
    rw [hcard, add_comm]
  simp_rw [hfib]
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_one]

/-- The number of projective points of the short cubic, including its one point at infinity. -/
def projectiveCount (a b : F) : ℤ :=
  (Fintype.card {p : F × F // p.2 ^ 2 = p.1 ^ 3 + a * p.1 + b} : ℤ) + 1

/-- The point-count trace for the short model, Frobenius trace when the curve is smooth. -/
def pointTrace (a b : F) : ℤ :=
  (Fintype.card F : ℤ) + 1 - projectiveCount a b

theorem pointTrace_eq_neg_sum (hF : ringChar F ≠ 2) (a b : F) :
    pointTrace a b = -(∑ x : F, quadraticChar F (x ^ 3 + a * x + b)) := by
  unfold pointTrace projectiveCount
  rw [affine_count hF (fun x => x ^ 3 + a * x + b)]
  ring

/-- For every odd finite field, the quadratic twist by a nonzero D changes
the point-count trace by precisely the quadratic character of D. -/
theorem pointTrace_twist (hF : ringChar F ≠ 2) (a b D : F) (hD : D ≠ 0) :
    pointTrace (D ^ 2 * a) (D ^ 3 * b) = quadraticChar F D * pointTrace a b := by
  rw [pointTrace_eq_neg_sum hF, pointTrace_eq_neg_sum hF]
  let e := Equiv.mulLeft₀ D hD
  have hr := Equiv.sum_comp e (fun x : F => quadraticChar F (x ^ 3 + (D ^ 2 * a) * x + D ^ 3 * b))
  change (∑ x : F, quadraticChar F ((D*x)^3 + (D^2*a)*(D*x) + D^3*b)) = _ at hr
  rw [← hr]
  have hχ : quadraticChar F (D ^ 3) = quadraticChar F D := by
    rw [show D ^ 3 = D ^ 2 * D by ring, map_mul, quadraticChar_sq_one' hD, one_mul]
  have hp (x : F) : (D*x)^3 + (D^2*a)*(D*x) + D^3*b = D^3*(x^3+a*x+b) := by ring
  simp only [hp, map_mul, hχ]
  rw [← Finset.mul_sum, mul_neg]

theorem signed_twins_trace {p : ℕ} [Fact p.Prime] (hp : p ≠ 2) :
    pointTrace (0 : ZMod p) 2 = legendreSym p (-1) * pointTrace (0 : ZMod p) (-2) := by
  have hF : ringChar (ZMod p) ≠ 2 := by rwa [ZMod.ringChar_zmod_n]
  have h := pointTrace_twist hF (0 : ZMod p) (-2) (-1) (neg_ne_zero.mpr one_ne_zero)
  simpa [legendreSym, pow_succ] using h

theorem signed_twins_count_of_three_mod_four {p : ℕ} [Fact p.Prime] (hp : p ≠ 2)
    (hmod : p % 4 = 3) :
    projectiveCount (0 : ZMod p) 2 + projectiveCount (0 : ZMod p) (-2) =
      2 * ((p : ℤ) + 1) := by
  have h := signed_twins_trace hp
  rw [legendreSym.at_neg_one hp, ZMod.χ₄_nat_three_mod_four hmod] at h
  unfold pointTrace at h
  rw [ZMod.card] at h
  omega

end ManinFormalNext.TwistTrace

