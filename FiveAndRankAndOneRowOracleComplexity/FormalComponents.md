# Lean proofs of mathematical components

## FiveAndCanonComponents

```lean
namespace FiveAndCanonComponents

def row (a b c : Bool) : Bool := (a || b || c) && !(b && c)

theorem one_pin (a b c t : Bool) :
    (row a b c = true ∧ row t b c = false) → a = true := by
  cases a <;> cases b <;> cases c <;> cases t <;> decide

theorem zero_pin (d b c e f t : Bool) :
    (row d b c = true ∧ row b e f = true ∧ row t e f = false) → c = false := by
  cases d <;> cases b <;> cases c <;> cases e <;> cases f <;> cases t <;> decide

theorem readout (a : Bool) : row a false false = a := by
  cases a <;> rfl

theorem transcript_no_better
    {Query : Type}
    (actual trial : Nat → Bool)
    (query : (Nat → Bool) → Nat → Query)
    (satisfiable : Query → Prop)
    (i : Nat)
    (causal : (∀ j, j < i → trial j = actual j) → query trial i = query actual i)
    (prefix_eq : ∀ j, j < i → trial j = actual j)
    (correct_no : actual i = false → ¬ satisfiable (query actual i))
    (feasible_yes : trial i = true → satisfiable (query trial i))
    (no_answer : actual i = false) :
    trial i = false := by
  cases h : trial i with
  | false => rfl
  | true =>
      have sat : satisfiable (query trial i) := feasible_yes h
      rw [causal prefix_eq] at sat
      exact False.elim (correct_no no_answer sat)

theorem first_different_bit
    (target other : Nat → Bool) (i : Nat)
    (prefix_eq : ∀ j, j < i → target j = other j)
    (target_bit : target i = true) (other_bit : other i = false) :
    (∀ j, j < i → (!target j) = (!other j)) ∧
      ((!target i) = false ∧ (!other i) = true) := by
  constructor
  · intro j hj
    rw [prefix_eq j hj]
  · rw [target_bit, other_bit]
    exact ⟨rfl, rfl⟩

end FiveAndCanonComponents
```

