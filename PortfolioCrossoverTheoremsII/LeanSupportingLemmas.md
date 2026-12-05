# Supporting Lean lemmas

## Positive clocks and exact fiber counts

~~~lean
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace SecondPortfolioRound

theorem boundedClockDenominator (θ t : ℝ) (h : θ < 1) :
    0 < (1 - t) ^ 2 + (t - θ * t) ^ 2 := by
  by_contra! hn
  have ha : (1 - t) ^ 2 = 0 := le_antisymm
    (by nlinarith [sq_nonneg (t - θ * t)]) (sq_nonneg _)
  have hb : (t - θ * t) ^ 2 = 0 := le_antisymm
    (by nlinarith [sq_nonneg (1 - t)]) (sq_nonneg _)
  have ht : t = 1 := by
    have hz : 1 - t = 0 := (pow_eq_zero_iff (by decide : 2 ≠ 0)).mp ha
    linarith
  rw [ht, mul_one] at hb
  have hz : 1 - θ = 0 := (pow_eq_zero_iff (by decide : 2 ≠ 0)).mp hb
  linarith

theorem normalizedGap (r : ℝ) (hr : 1 / 100 < r) :
    0 < (r - 1 / 100) / (1 + r) := by
  exact div_pos (sub_pos.mpr hr) (by linarith)

theorem exactFiberRemainder {α β : Type*} [Fintype α] [Fintype β]
    [DecidableEq β] (f : α → β) (hf : Function.Injective f) :
    ((Finset.univ.image f)ᶜ).card = Fintype.card β - Fintype.card α := by
  rw [Finset.card_compl, Finset.card_image_of_injective _ hf, Finset.card_univ]

end SecondPortfolioRound
~~~

## Phase visibility and multipartite concurrence

~~~lean
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QuantumRoundTwoIdentities

theorem positionsAccumulateGap (position : ℕ → ℕ) (gap steps : ℕ)
    (spacing : ∀ i < steps, position i + gap ≤ position (i + 1)) :
    steps * gap ≤ position steps := by
  induction steps with
  | zero => simp
  | succ steps ih =>
    rw [Nat.succ_mul]
    have hprefix : ∀ i < steps, position i + gap ≤ position (i + 1) :=
      fun i hi => spacing i (Nat.lt_trans hi (Nat.lt_succ_self steps))
    exact (Nat.add_le_add_right (ih hprefix) gap).trans
      (spacing steps (Nat.lt_succ_self steps))

private theorem countBelowDimension {d len count : ℕ} (hd : 0 < d)
    (horizon : len < (d - 1) * (d - 1) + 1)
    (spacing : 0 < count → (count - 1) * (d - 1) + 1 ≤ len) :
    count < d := by
  by_contra! hn
  have hmul := Nat.mul_le_mul_right (d - 1) (show d - 1 ≤ count - 1 by omega)
  have hlen := (Nat.add_le_add_right hmul 1).trans (spacing (by omega))
  omega

theorem shortcutCountsEqualBelowHorizon {d len left right : ℕ} (hd : 0 < d)
    (horizon : len < (d - 1) * (d - 1) + 1)
    (spacingLeft : 0 < left → (left - 1) * (d - 1) + 1 ≤ len)
    (spacingRight : 0 < right → (right - 1) * (d - 1) + 1 ≤ len)
    (endpoints : left % d = right % d) :
    left = right := by
  simpa only [Nat.mod_eq_of_lt (countBelowDimension hd horizon spacingLeft),
    Nat.mod_eq_of_lt (countBelowDimension hd horizon spacingRight)] using endpoints

theorem firstWitnessHasSameEndpoint (dimension : ℤ) :
    (dimension - 1)^2 + 1 - 2 = dimension * (dimension - 2) := by
  ring

theorem lastSiteMinimizesConcurrence (p q overlapSquare : ℝ)
    (h : 0 ≤ overlapSquare) :
    2 * Real.sqrt (p * q - overlapSquare) ≤ 2 * Real.sqrt (p * q) := by
  exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (sub_le_self _ h)) (by norm_num)

theorem concurrenceAtArithmeticScore (score : ℝ) :
    max 0 ((3 * (1 / 3 + score / 6) - 1) / 2) = max 0 score / 4 := by
  have heq : (3 * (1 / 3 + score / 6) - 1) / 2 = score / 4 := by ring
  rw [heq]
  by_cases h : 0 ≤ score
  · rw [max_eq_right (div_nonneg h (by norm_num)), max_eq_right h]
  · have hh : score ≤ 0 := le_of_lt (lt_of_not_ge h)
    rw [max_eq_left (div_nonpos_of_nonpos_of_nonneg hh (by norm_num)), max_eq_left hh]
    norm_num

end QuantumRoundTwoIdentities
~~~

## Positive Markov embeddings and Nil pivot identities

~~~lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace PositiveMarkovAndNil

theorem signed_pair {R : Type*} [CommRing R] (a h x : R) (hh : h+h=1) :
    (h*a)*x + (-h*a)*(-x) = a*x := by
  calc
    (h*a)*x + (-h*a)*(-x) = (h+h)*a*x := by ring
    _ = a*x := by rw [hh, one_mul]

theorem damped_derivative_negative (b c s : ℝ) (h : c^2+s^2=1)
    (hb : 2 ≤ b) : c-s-b < 0 := by
  nlinarith [sq_nonneg (c-1), sq_nonneg (s+1)]

theorem normalized_annihilator {R I : Type*} [CommRing R] [Fintype I]
    (s p q wp wq : I → R) (a b wa wb : R)
    (ha : a + Finset.univ.sum (fun i : I => p i * s i) = 0)
    (hb : b + Finset.univ.sum (fun i : I => q i * s i) = 0) :
    a * wa + b * wb + Finset.univ.sum (fun i : I => p i * wp i + q i * wq i) =
      Finset.univ.sum (fun i : I => p i * (wp i - s i * wa) + q i * (wq i - s i * wb)) := by
  calc
    a * wa + b * wb + Finset.univ.sum (fun i : I => p i * wp i + q i * wq i) =
        (a + Finset.univ.sum (fun i : I => p i * s i)) * wa +
        (b + Finset.univ.sum (fun i : I => q i * s i)) * wb +
        Finset.univ.sum (fun i : I => p i * (wp i - s i * wa) + q i * (wq i - s i * wb)) := by
      simp only [mul_sub, add_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib,
        Finset.sum_mul, mul_assoc]
      ring
    _ = _ := by simp [ha, hb]

theorem normalized_pivot_system {R I : Type*} [Ring R] (c : I → R) :
    ∃! x : I → R, ∀ i, c i - x i = 0 := by
  refine ⟨c, by simp, ?_⟩
  intro x hx
  funext i
  exact (sub_eq_zero.mp (hx i)).symm

end PositiveMarkovAndNil
~~~

## Determinant of the biquadratic sign action

~~~lean
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Ring

namespace BiquadraticPencil

theorem evenSignDet {R : Type*} [CommRing R] (e f : R)
    (he : e * e = 1) (hf : f * f = 1) :
    (Matrix.diagonal (![1, e, f, e * f] : Fin 4 → R)).det = 1 := by
  rw [Matrix.det_diagonal, Fin.prod_univ_four]
  change 1 * e * f * (e * f) = 1
  calc
    1 * e * f * (e * f) = (e * e) * (f * f) := by ring
    _ = 1 := by rw [he, hf, one_mul]

end BiquadraticPencil
~~~
