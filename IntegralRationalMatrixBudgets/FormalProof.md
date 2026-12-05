# Residue thresholds for tensor-power exponents

Once a positive exponent is feasible, adding it preserves feasibility. In each residue class the theorem produces either an empty class or a least feasible quotient and its entire tail.

```lean
import Mathlib.Data.Nat.Find
import Mathlib.Data.Fin.Basic

namespace TensorPowerBudgets

theorem residue_thresholds (P : ℕ → Prop)
    (closed : ∀ {a b}, P a → P b → P (a + b)) (p : ℕ) (hp : P p) :
    ∃ threshold : Fin p → Option ℕ, ∀ (i : Fin p) (q : ℕ),
      P (i.val + q * p) ↔ ∃ a, threshold i = some a ∧ a ≤ q := by
  classical
  let threshold (i : Fin p) : Option ℕ :=
    if h : ∃ q : ℕ, P (i.val + q * p) then some (Nat.find h) else none
  have grow (i : Fin p) (a t : ℕ) (ha : P (i.val + a * p)) :
      P (i.val + (a + t) * p) := by
    induction t with
    | zero => simpa using ha
    | succ t ih =>
      rw [Nat.add_succ, Nat.succ_mul, ← Nat.add_assoc]
      exact closed ih hp
  refine ⟨threshold, ?_⟩
  intro i q
  by_cases h : ∃ v : ℕ, P (i.val + v * p)
  · constructor
    · intro hq
      refine ⟨Nat.find h, ?_, Nat.find_min' h hq⟩
      simp [threshold, h]
    · rintro ⟨a, ht, hle⟩
      have eq : Nat.find h = a := by simpa [threshold, h] using ht
      subst a
      obtain ⟨t, ht⟩ := Nat.exists_eq_add_of_le hle
      rw [ht]
      exact grow i (Nat.find h) t (Nat.find_spec h)
  · constructor
    · intro hq
      exact (h ⟨q, hq⟩).elim
    · rintro ⟨a, ht, _⟩
      simp [threshold, h] at ht

end TensorPowerBudgets
```
