import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.Ring

namespace LensSynchronous

def appendBit (p : ℕ) (b : Bool) : ℕ :=
  2 * p + if b then 1 else 0

def buffer (p : ℕ) : List Bool → ℕ
  | [] => p
  | b :: rest => buffer (appendBit p b) rest

theorem buffer_append (p : ℕ) (first second : List Bool) :
    buffer p (first ++ second) = buffer (buffer p first) second := by
  induction first generalizing p with
  | nil => rfl
  | cons b rest ih =>
      exact ih (appendBit p b)

theorem buffer_interval (p : ℕ) (tail : List Bool) :
    p * 2 ^ tail.length ≤ buffer p tail ∧
      buffer p tail < (p + 1) * 2 ^ tail.length := by
  induction tail generalizing p with
  | nil => simp [buffer]
  | cons b rest ih =>
      have hlow : 2 * p ≤ appendBit p b := by
        cases b <;> simp [appendBit]
      have hhigh : appendBit p b + 1 ≤ 2 * (p + 1) := by
        cases b <;> simp [appendBit] <;> omega
      have h := ih (appendBit p b)
      constructor
      · calc
          p * 2 ^ (b :: rest).length = (2 * p) * 2 ^ rest.length := by
            simp only [List.length_cons, pow_succ]
            ring
          _ ≤ appendBit p b * 2 ^ rest.length := Nat.mul_le_mul_right _ hlow
          _ ≤ buffer p (b :: rest) := h.1
      · calc
          buffer p (b :: rest) < (appendBit p b + 1) * 2 ^ rest.length := h.2
          _ ≤ (2 * (p + 1)) * 2 ^ rest.length := Nat.mul_le_mul_right _ hhigh
          _ = (p + 1) * 2 ^ (b :: rest).length := by
            simp only [List.length_cons, pow_succ]
            ring

theorem recover_buffer_at_prefix (p : ℕ) (first second : List Bool) :
    buffer p (first ++ second) / 2 ^ second.length = buffer p first := by
  rw [buffer_append]
  have h := buffer_interval (buffer p first) second
  exact Nat.div_eq_of_lt_le h.1 h.2

def PointedFiber {X Y : Type*} (C : X → Y → Prop) (x : X) :=
  Unit ⊕ ({y // C x y} × (ℕ → Bool))

theorem subsingleton_pointedFiber_iff {X Y : Type*} (C : X → Y → Prop) (x : X) :
    Subsingleton (PointedFiber C x) ↔ ¬ ∃ y, C x y := by
  constructor
  · intro h
    rintro ⟨y, hy⟩
    let z : PointedFiber C x := Sum.inr (⟨y, hy⟩, fun _ => false)
    have he : (Sum.inl () : PointedFiber C x) = z := @Subsingleton.elim _ h _ _
    change (Sum.inl () : Unit ⊕ ({u // C x u} × (ℕ → Bool))) =
      Sum.inr (⟨y, hy⟩, fun _ => false) at he
    cases he
  · intro h
    refine ⟨?_⟩
    intro a b
    cases a with
    | inl ua =>
      cases b with
      | inl ub => cases ua; cases ub; rfl
      | inr w => exact (h ⟨w.1.val, w.1.property⟩).elim
    | inr w => exact (h ⟨w.1.val, w.1.property⟩).elim

end LensSynchronous
