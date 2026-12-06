import Mathlib.NumberTheory.JacobiSum.Basic
import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ManinFormalNext.MixedJacobi

variable {F C : Type*} [Field F] [Fintype F] [DecidableEq F] [Field C]

/-- Summing a function after squaring amounts to weighting it by the exact
number of square roots. -/
theorem sum_squares (hF : ringChar F ≠ 2) (g : F → C) :
    (∑ t : F, g (t ^ 2)) = ∑ a : F, (1 + (quadraticChar F a : C)) * g a := by
  let e : F ≃ (Σ a : F, {t : F // t ^ 2 = a}) :=
    { toFun := fun t => ⟨t ^ 2, ⟨t, rfl⟩⟩
      invFun := fun z => z.2.val
      left_inv := fun _ => rfl
      right_inv := fun ⟨a, t, ht⟩ => by subst a; rfl }
  calc
    (∑ t : F, g (t ^ 2)) = ∑ z : (Σ a : F, {t : F // t ^ 2 = a}), g z.1 :=
      Equiv.sum_comp e (fun z : (Σ a : F, {t : F // t ^ 2 = a}) => g z.1)
    _ = _ := by
      rw [Fintype.sum_sigma]
      apply Finset.sum_congr rfl
      intro x _
      have hcard := quadraticChar_card_sqrts hF x
      rw [Set.toFinset_card] at hcard
      change (Fintype.card {t : F // t ^ 2 = x} : ℤ) = quadraticChar F x + 1 at hcard
      have hcast := congrArg (fun m : ℤ => (m : C)) hcard
      push_cast at hcast
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      rw [hcast, add_comm]

/-- The mixed Jacobi sum identity used to evaluate the ordinary cubic trace.
It applies to every nontrivial multiplicative character. -/
theorem jacobiSum_quadratic_left (hF : ringChar F ≠ 2) (h2 : (2 : F) ≠ 0)
    (χ : MulChar F C) (hχ : χ ≠ 1) :
    jacobiSum ((quadraticChar F).ringHomComp (Int.castRingHom C)) χ =
      χ (4 : F) * jacobiSum χ χ := by
  have hs : (∑ x : F, χ (1 - x)) = 0 := by
    change (∑ x : F, χ ((Equiv.subLeft 1) x)) = 0
    rw [Equiv.sum_comp]
    exact MulChar.sum_eq_zero_of_ne_one hχ
  have hweight := sum_squares hF (fun x : F => χ (1-x))
  simp only [add_mul, one_mul, Finset.sum_add_distrib, hs, zero_add] at hweight
  have hreindex := Equiv.sum_comp ((Equiv.mulLeft₀ (2 : F) h2).trans (Equiv.subLeft 1))
    (fun t : F => χ (1 - t ^ 2))
  change (∑ x : F, χ (1 - (1 - 2 * x)^2)) = _ at hreindex
  calc
    jacobiSum ((quadraticChar F).ringHomComp (Int.castRingHom C)) χ =
      ∑ x : F, (quadraticChar F x : C) * χ (1-x) := rfl
    _ = ∑ t : F, χ (1 - t ^ 2) := hweight.symm
    _ = ∑ x : F, χ (1 - (1 - 2 * x)^2) := hreindex.symm
    _ = χ (4 : F) * jacobiSum χ χ := by
      have h (x : F) : 1 - (1 - 2 * x)^2 = 4 * (x * (1 - x)) := by ring
      simp_rw [h, map_mul]
      rw [jacobiSum, Finset.mul_sum]

/-- For a cubic character the factor χ(2) in the trace computation cancels
exactly with the factor χ(4) in the mixed Jacobi sum. -/
theorem cubic_mixed_cancellation (hF : ringChar F ≠ 2) (h2 : (2 : F) ≠ 0)
    (χ : MulChar F C) (hχ : χ ≠ 1) (hcubic : χ (2 : F)^3 = 1) :
    χ (2 : F) * jacobiSum ((quadraticChar F).ringHomComp (Int.castRingHom C)) χ =
      jacobiSum χ χ := by
  rw [jacobiSum_quadratic_left hF h2 χ hχ, ← mul_assoc]
  rw [show (4 : F) = 2 * 2 by ring, map_mul]
  rw [show χ (2 : F) * (χ (2 : F) * χ (2 : F)) = χ (2 : F)^3 by ring, hcubic, one_mul]

end ManinFormalNext.MixedJacobi


