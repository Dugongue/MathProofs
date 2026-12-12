import Mathlib.Data.Nat.Find
import Mathlib.Tactic.Ring

namespace ManinClock

/-- A signed base-four countdown forces recurrent visits to marked states.
    A block ending with counter zero determines its starting value exactly. -/
theorem clockRecurrence (mark : ℕ → Prop) (c : ℕ → ℤ)
    (step : ∀ i, ¬ mark i → ¬ mark (i+1) → c i = 4 * c (i+1) + 1) :
    (∀ start, ∃ j, start ≤ j ∧ j ≤ start + (c start).natAbs + 1 ∧ mark j) ∧
    (∀ start n, (∀ k, k < n → ¬ mark (start+k) ∧ ¬ mark (start+k+1)) →
      3 * c start + 1 = (4 : ℤ)^n * (3 * c (start+n) + 1)) := by
  constructor
  · intro start
    by_contra miss
    have avoid : ∀ k, k ≤ (c start).natAbs + 1 → ¬ mark (start+k) := by
      intro k hk h
      exact miss ⟨start+k, by omega, by omega, h⟩
    have drop : ∀ k, k ≤ (c start).natAbs + 1 →
        (c (start+k)).natAbs + k ≤ (c start).natAbs := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        intro hk
        have prev := ih (by omega)
        have eq := step (start+k) (avoid k (by omega)) (avoid (k+1) hk)
        have strict : (c (start+k+1)).natAbs < (c (start+k)).natAbs := by omega
        change (c (start+k+1)).natAbs + (k+1) ≤ (c start).natAbs
        clear eq
        omega
    have bad := drop ((c start).natAbs+1) (by omega)
    omega
  · intro start n
    induction n with
    | zero => intro; simp
    | succ n ih =>
      intro h
      have old := ih (fun k hk => h k (by omega))
      obtain ⟨ha,hb⟩ := h n (by omega)
      rw [old, step (start+n) ha hb, pow_succ, ← Nat.add_assoc]
      ring

end ManinClock

