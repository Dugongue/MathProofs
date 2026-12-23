import Mathlib.Data.Nat.Log
import Mathlib.Logic.Function.Iterate

/-!
# Radix codes for finite queues

The front of a queue is the least significant digit. A leading digit 1
distinguishes a queue ending in zeros from a shorter queue. A production
can depend on the whole block removed from the front.
-/

namespace RadixQueue

variable {b : ℕ}

def payload : List (Fin b) → ℕ
  | [] => 0
  | d :: w => d.val + b * payload w

def code (w : List (Fin b)) : ℕ := payload w + b ^ w.length

theorem payload_lt (w : List (Fin b)) : payload w < b ^ w.length := by
  induction w with
  | nil => simp [payload]
  | cons d w ih =>
    rw [payload, List.length_cons, Nat.pow_succ']
    have h := Nat.mul_le_mul_left b ih
    rw [Nat.mul_succ] at h
    have := d.isLt
    omega

theorem code_pos (w : List (Fin b)) : 0 < code w := by
  have := payload_lt w
  unfold code
  omega

theorem log_code (hb : 2 ≤ b) (w : List (Fin b)) : Nat.log b (code w) = w.length := by
  apply Nat.log_eq_of_pow_le_of_lt_pow
  · exact Nat.le_add_left ..
  · rw [code, Nat.pow_succ']
    have h := Nat.mul_le_mul_right (b ^ w.length) hb
    rw [Nat.mul_comm 2, Nat.mul_two] at h
    have := payload_lt w
    omega

theorem code_cons (d : Fin b) (w : List (Fin b)) :
    code (d :: w) = d.val + b * code w := by
  simp only [code, payload, List.length_cons, Nat.pow_succ', Nat.mul_add, Nat.add_assoc]

theorem code_injective (hb : 2 ≤ b) : Function.Injective (@code b) := by
  intro u
  induction u with
  | nil =>
    intro v h
    have H := congrArg (Nat.log b) h
    simpa [log_code hb] using H.symm
  | cons d w ih =>
    intro v h
    cases v with
    | nil =>
      have H := congrArg (Nat.log b) h
      simp [log_code hb] at H
    | cons e v =>
      rw [code_cons, code_cons] at h
      have hd := congrArg (· % b) h
      simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt d.isLt,
        Nat.mod_eq_of_lt e.isLt] at hd
      have he : d = e := Fin.ext hd
      subst e
      have hv := ih (Nat.eq_of_mul_eq_mul_left (by omega : 0 < b) (Nat.add_left_cancel h))
      rw [hv]

theorem code_append (u v : List (Fin b)) :
    code (u ++ v) = payload u + b ^ u.length * code v := by
  induction u with
  | nil => simp [payload]
  | cons d u ih =>
    rw [List.cons_append, code_cons, ih, payload, List.length_cons,
      Nat.pow_succ', Nat.mul_add, Nat.mul_assoc, Nat.add_assoc]

theorem split (hb : 2 ≤ b) (u v : List (Fin b)) :
    code (u ++ v) / b ^ u.length = code v ∧
      code (u ++ v) % b ^ u.length = payload u := by
  rw [code_append, Nat.add_mul_div_left _ _ (Nat.pow_pos (by omega : 0 < b)),
    Nat.div_eq_of_lt (payload_lt u), Nat.zero_add, Nat.add_mul_mod_self_left,
    Nat.mod_eq_of_lt (payload_lt u)]
  exact ⟨rfl, rfl⟩

theorem append_arith (hb : 2 ≤ b) (v z : List (Fin b)) :
    code v + b ^ Nat.log b (code v) * (code z - 1) = code (v ++ z) := by
  rw [log_code hb, code_append, code, Nat.add_assoc]
  rw [Nat.add_comm (b ^ v.length), ← Nat.mul_succ, Nat.succ_eq_add_one,
    Nat.sub_add_cancel (code_pos z)]

def step (k : ℕ) (p : ℕ → List (Fin b)) (w : List (Fin b)) : List (Fin b) :=
  if k ≤ w.length then w.drop k ++ p (payload (w.take k)) else []

def arith (k : ℕ) (p : ℕ → List (Fin b)) (n : ℕ) : ℕ :=
  let q := n / b ^ k
  if q = 0 then 1 else q + b ^ Nat.log b q * (code (p (n % b ^ k)) - 1)

theorem arith_code (hb : 2 ≤ b) (k : ℕ) (p : ℕ → List (Fin b)) (w : List (Fin b)) :
    arith k p (code w) = code (step k p w) := by
  unfold arith step
  dsimp only
  by_cases hk : k ≤ w.length
  · have H := split hb (w.take k) (w.drop k)
    rw [List.take_append_drop, List.length_take, min_eq_left hk] at H
    rw [if_pos hk, H.1, H.2, if_neg (code_pos _).ne', append_arith hb]
  · have h := Nat.lt_pow_succ_log_self (show 1 < b from hb) (code w)
    rw [log_code hb] at h
    have h' := h.trans_le (Nat.pow_le_pow_right (by omega : 0 < b) (by omega : w.length.succ ≤ k))
    rw [if_neg hk, Nat.div_eq_of_lt h', if_pos rfl]
    rfl

theorem iterate_code (hb : 2 ≤ b) (k : ℕ) (p : ℕ → List (Fin b))
    (w : List (Fin b)) (t : ℕ) :
    (arith k p)^[t] (code w) = code ((step k p)^[t] w) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, arith_code hb]

end RadixQueue
