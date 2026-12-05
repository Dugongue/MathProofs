# Column elimination and separable coefficients in Lean

The first theorem tests universal correctness of a folded column. The second proves that anchored separable tables realize exactly the solutions of a given finite system of natural-number arithmetic constraints.

```lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Basic

namespace ColumnInterpolation

theorem fold_iff {R J : Type*} [Fintype J] (a : R → J → ℤ)
    (c : R → ℤ) (w : J → ℤ) :
    (∀ (r : R) (b : J → ℤ) (t : ℤ),
      (∑ j, a r j * (b j + w j * t)) = (∑ j, a r j * b j) + c r * t) ↔
      ∀ r, (∑ j, a r j * w j) = c r := by
  constructor
  · intro h r
    simpa using h r (fun _ => 0) 1
  · intro h r b t
    simp only [mul_add, ← mul_assoc, Finset.sum_add_distrib, ← Finset.sum_mul, h]

inductive Gate (I : Type*) where
  | lit (i : I) (n : ℕ)
  | eqv (i j : I)
  | plus (i j k : I)
  | times (i j k : I)

def Holds {I : Type*} (z : I → ℕ) : Gate I → Prop
  | .lit i n => z i = n
  | .eqv i j => z i = z j
  | .plus i j k => z i + z j = z k
  | .times i j k => z i * z j = z k

def Row {I : Type*} (w : Option I → Option I → ℕ) : Gate I → Prop
  | .lit i n => w (some i) none = n
  | .eqv i j => w (some i) none = w (some j) none
  | .plus i j k => w (some i) none + w (some j) none = w (some k) none
  | .times i j k => w (some i) (some j) = w (some k) none

def extend {I : Type*} (z : I → ℕ) : Option I → ℕ
  | none => 1
  | some i => z i

theorem anchored_iff {I : Type*} (gates : List (Gate I)) :
    (∃ z : I → ℕ, ∀ g ∈ gates, Holds z g) ↔
      ∃ u v : Option I → ℕ, u none * v none = 1 ∧
        (∀ i, u (some i) * v none = u none * v (some i)) ∧
        ∀ g ∈ gates, Row (fun i j => u i * v j) g := by
  constructor
  · rintro ⟨z, hz⟩
    refine ⟨extend z, extend z, rfl, ?_, ?_⟩
    · intro i
      simp [extend]
    · intro g hg
      have h := hz g hg
      cases g <;> simpa [Row, Holds, extend] using h
  · rintro ⟨u, v, hunit, hcopy, hrow⟩
    have hone : u none = 1 ∧ v none = 1 :=
      ⟨Nat.eq_one_of_mul_eq_one_right hunit, Nat.eq_one_of_mul_eq_one_left hunit⟩
    have heq (i : I) : v (some i) = u (some i) := by
      simpa [hone.1, hone.2] using (hcopy i).symm
    refine ⟨fun i => u (some i), ?_⟩
    intro g hg
    have h := hrow g hg
    cases g <;> simpa [Holds, Row, hone.1, hone.2, heq] using h

end ColumnInterpolation
```
