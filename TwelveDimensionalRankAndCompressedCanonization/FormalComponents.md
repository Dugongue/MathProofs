# Lean proofs of mathematical components

## GrammarClockComponents

```lean
namespace GrammarClockComponents

theorem growth_bound (lengthAfter : Nat → Nat)
    (start : lengthAfter 0 ≤ 1)
    (step : ∀ i, lengthAfter (i + 1) ≤ 2 * lengthAfter i) :
    ∀ i, lengthAfter i ≤ 2 ^ i := by
  intro i
  induction i with
  | zero => exact start
  | succ i ih =>
    have hi := Nat.le_trans (step i) (Nat.mul_le_mul_left 2 ih)
    simpa only [Nat.pow_succ, Nat.mul_comm] using hi

theorem alphabet_test (x : Bool) :
    ((x || false || false) && !(false && false)) = x := by
  cases x <;> rfl

theorem clock_support
    (rules shortBudget shortLog longLog : Nat)
    (output_fits : rules ≤ shortBudget)
    (clock : shortBudget < longLog)
    (choices : shortLog ≤ rules ∨ longLog ≤ rules) :
    shortLog ≤ rules := by
  rcases choices with hs | hl
  · exact hs
  · exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hl output_fits) clock)

end GrammarClockComponents
```

