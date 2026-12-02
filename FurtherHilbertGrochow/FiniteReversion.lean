import Mathlib.Algebra.Polynomial.Div
import Mathlib.Tactic.LinearCombination

namespace HilbertAnalytic

open Polynomial

/-- Polynomial approximants to the inverse of the change of variable
    X ↦ X + X² p(X), evaluated in a nilpotent ring. -/
noncomputable def revert {R : Type*} [CommRing R] (p : Polynomial R) :
    ℕ → Polynomial R
  | 0 => 0
  | n + 1 => X - (revert p n)^2 * p.comp (revert p n)

theorem revert_dvd_error {R : Type*} [CommRing R] (p : Polynomial R)
    (x : R) (n : ℕ) :
    x ^ (n + 1) ∣ (revert p n).eval (x + x ^ 2 * p.eval x) - x := by
  induction n with
  | zero =>
    refine ⟨-1, ?_⟩
    simp [revert]
  | succ n ih =>
    let y := x + x ^ 2 * p.eval x
    let s := (revert p n).eval y
    change x ^ (n + 1) ∣ s - x at ih
    obtain ⟨b, hb⟩ := ih
    have hsdiv : x ∣ s := by
      refine ⟨1 + x ^ n * b, ?_⟩
      rw [pow_succ'] at hb
      linear_combination hb
    obtain ⟨v, hv⟩ := hsdiv
    obtain ⟨c, hc⟩ := Polynomial.sub_dvd_eval_sub s x p
    have hstep : ((revert p (n + 1)).eval y - x) =
        x ^ 2 * p.eval x - s ^ 2 * p.eval s := by
      simp [revert, s, y]
      ring
    change x ^ (n + 1 + 1) ∣ (revert p (n + 1)).eval y - x
    refine ⟨b * (-x * c - (v + 1) * p.eval s), ?_⟩
    rw [hstep]
    calc
      _ = (s - x) * (-x ^ 2 * c - (s + x) * p.eval s) := by
        linear_combination -(x ^ 2) * hc
      _ = _ := by
        rw [hb, hv, pow_succ x (n + 1)]
        ring

theorem revert_at_nilpotent {R : Type*} [CommRing R] (p : Polynomial R)
    (x : R) (d : ℕ) (hx : x ^ d = 0) :
    (revert p d).eval (x + x ^ 2 * p.eval x) = x := by
  obtain ⟨b, hb⟩ := revert_dvd_error p x d
  rw [pow_succ x d, hx, zero_mul, zero_mul] at hb
  exact sub_eq_zero.mp hb

theorem endpoint_interpolation {R : Type*} [CommRing R] (a b t : R) :
    ((a * t, b * t) : R × R) ^ 2 -
      (b * t, b * t) * (a * t, b * t) = (a * (a - b) * t ^ 2, 0) := by
  apply Prod.ext
  · simp [pow_two]
    ring
  · simp [pow_two]

end HilbertAnalytic
