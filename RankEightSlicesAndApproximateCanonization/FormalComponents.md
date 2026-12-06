# Lean proofs of mathematical components

## OneRowEstimateComponents

```lean
namespace OneRowEstimateComponents

theorem gap_separates
    (short long factor estimate : Nat)
    (gap : factor * (factor * short) < long)
    (long_bound : long ≤ factor * estimate) :
    factor * short < estimate := by
  apply Nat.lt_of_not_ge
  intro small
  have upper : factor * estimate ≤ factor * (factor * short) :=
    Nat.mul_le_mul_left factor small
  exact (Nat.not_lt_of_ge (Nat.le_trans long_bound upper)) gap

theorem exact_support_short
    (short long bound answer : Nat)
    (possible : answer = short ∨ answer = long)
    (clock : bound < long)
    (output_bound : answer ≤ bound) :
    answer = short := by
  rcases possible with short_eq | long_eq
  · exact short_eq
  · rw [long_eq] at output_bound
    exact False.elim ((Nat.not_lt_of_ge output_bound) clock)

def row (a b c : Bool) : Bool := (a || b || c) && !(b && c)

theorem readout (a : Bool) : row a false false = a := by
  cases a <;> rfl

theorem equality (a b c : Bool) :
    row a b c = false → b = c := by
  cases a <;> cases b <;> cases c <;> decide

end OneRowEstimateComponents
```

