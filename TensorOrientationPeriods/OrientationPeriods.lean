import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Abel

namespace OrientationPeriods

theorem prime_shift_criterion {G C : Type*} [Group G] [Finite G] (c : G → C) :
    (∀ g : G, (∀ x, c (x * g) = c x) → g = 1) ↔
      ∀ g : G, (orderOf g).Prime → ∃ x, c (x * g) ≠ c x := by
  classical
  constructor
  · intro exactness g prime
    by_contra! blind
    have hg := exactness g blind
    subst g
    exact prime.ne_one (orderOf_one)
  · intro separates g blind
    by_contra nontrivial
    have horder : orderOf g ≠ 1 := fun h => nontrivial (orderOf_eq_one_iff.mp h)
    obtain ⟨p, hp, hd⟩ := Nat.exists_prime_and_dvd horder
    have everyPower (k : ℕ) : ∀ x, c (x * g ^ k) = c x := by
      induction k with
      | zero => simp
      | succ k ih =>
        intro x
        rw [pow_succ, ← mul_assoc, blind, ih]
    have primePower : (orderOf (g ^ (orderOf g / p))).Prime := by
      rw [orderOf_pow_orderOf_div (orderOf_pos g).ne' hd]
      exact hp
    obtain ⟨x, hx⟩ := separates _ primePower
    exact hx (everyPower _ x)

theorem sandwich_weights_surjective {A : Type*} [AddCommGroup A] (a b c : A) :
    ∃ x y u : A, x - y + u = a ∧ y = b ∧ -x - (u + u) = c := by
  refine ⟨a + b - (-(a + b + c)), b, -(a + b + c), ?_, rfl, ?_⟩ <;> abel

end OrientationPeriods
