# Coefficient elimination and the flag threshold

Lean 4.33.0 checks these supporting statements. The geometric and computability arguments are written in the paper. The first lemma uses propositional extensionality and quotient soundness. The second also uses classical choice.

```lean
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Tactic.Abel
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith

theorem three_polynomial_factors {V W : Type*} [AddCommGroup V] [AddCommGroup W]
    (B : V →+ V →+ W) (c : W) :
    (∃ a b v : V, b + v = 0 ∧ (∀ x, B a x + B v x = 0) ∧
      B v v + (B v b + B v b) = -c) ↔ ∃ v, B v v = c := by
  constructor
  · rintro ⟨a, b, v, hb, _, hz⟩
    obtain rfl : b = -v := eq_neg_of_add_eq_zero_left hb
    refine ⟨v, ?_⟩
    simp only [map_neg] at hz
    have he : -(B v v) = -c := by
      calc
        -(B v v) = B v v + (-(B v v) + -(B v v)) := by abel
        _ = -c := hz
    exact neg_injective he
  · rintro ⟨v, rfl⟩
    refine ⟨-v, -v, v, neg_add_cancel v, ?_, ?_⟩
    · intro x
      simp
    · simp only [map_neg]
      abel

theorem flag_threshold {a b h : ℝ} (hh : 0 < h)
    (hprod : a * b ≤ h * h) : a ≤ h ∨ b ≤ h := by
  by_contra! hn
  have hb : 0 < b := lt_trans hh hn.2
  have h₁ := mul_lt_mul_of_pos_right hn.1 hb
  have h₂ := mul_lt_mul_of_pos_left hn.2 hh
  linarith
```
