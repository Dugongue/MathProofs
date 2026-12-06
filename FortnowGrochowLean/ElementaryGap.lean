import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace FortnowGrochow

private theorem square_le_two_pow (n : ℕ) (hn : 4 ≤ n) : n^2 ≤ 2^n := by
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    have h : (n+1)^2 ≤ 2*n^2 := by
      have h' := Nat.mul_le_mul_left n (show 2 ≤ n by omega)
      nlinarith
    calc
      _ ≤ 2*n^2 := h
      _ ≤ 2*2^n := Nat.mul_le_mul_left _ ih
      _ = _ := by rw [pow_succ, Nat.mul_comm]

/-- A single padding exponent dominates the output-length bound at every input size. -/
theorem exists_padding_gap (C e k a : ℕ) :
    ∃ d : ℕ, 0 < d ∧ ∀ n : ℕ,
      C * (d + a)^k * (n + 2)^(e*k) < (n + 2)^d := by
  let s := C + e*k + k + a + 4
  let d := 2^s
  have hs4 : 4 ≤ s := by dsimp [s]; omega
  have hsk : k + 3 ≤ s := by dsimp [s]; omega
  have hsa : a ≤ s := by dsimp [s]; omega
  have hsC : C + e*k ≤ s := by dsimp [s]; omega
  have hsd : s < d := Nat.lt_two_pow_self
  have hexp : C + e*k + (s+1)*k < d := by
    have hprod : s*k + 3*s ≤ s*s := by
      simpa only [Nat.mul_add, Nat.mul_comm s 3] using Nat.mul_le_mul_left s hsk
    have hsq : C + e*k + (s+1)*k < s^2 := by
      rw [Nat.add_mul, one_mul, pow_two]
      omega
    exact hsq.trans_le (square_le_two_pow s hs4)
  have hed : e*k ≤ d := by omega
  have hda : d+a ≤ 2^(s+1) := by
    rw [pow_succ]
    dsimp [d] at *
    omega
  have hnat : C * (d+a)^k * 2^(e*k) < 2^d := by
    calc
      _ ≤ 2^C * (2^(s+1))^k * 2^(e*k) :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul (Nat.lt_two_pow_self (n := C)).le
          (Nat.pow_le_pow_left hda _))
      _ = 2^(C + e*k + (s+1)*k) := by rw [← pow_mul, ← pow_add, ← pow_add]; congr 1; omega
      _ < _ := Nat.pow_lt_pow_right (by decide) hexp
  have hcancel : C * (d+a)^k < 2^(d-e*k) := by
    have hh : C * (d+a)^k * 2^(e*k) < 2^(d-e*k) * 2^(e*k) := by
      rw [← pow_add, Nat.sub_add_cancel hed]
      exact hnat
    exact Nat.lt_of_mul_lt_mul_right hh
  refine ⟨d, by omega, fun n => ?_⟩
  calc
    _ < (n+2)^(d-e*k) * (n+2)^(e*k) := by
      apply Nat.mul_lt_mul_of_pos_right _ (Nat.pow_pos (by omega))
      exact hcancel.trans_le (Nat.pow_le_pow_left (by omega) _)
    _ = (n+2)^d := by rw [← pow_add, Nat.sub_add_cancel hed]

theorem fixed_padding_size (d a n : ℕ) :
    a * (n+2) + (n+2)^d ≤ (a+1) * (n+2)^(max 1 d) := by
  have h₁ : n+2 ≤ (n+2)^(max 1 d) := by
    conv_lhs => rw [← pow_one (n+2)]
    exact Nat.pow_le_pow_right (by omega) (le_max_left 1 d)
  have h₂ : (n+2)^d ≤ (n+2)^(max 1 d) :=
    Nat.pow_le_pow_right (by omega) (le_max_right 1 d)
  rw [Nat.add_mul, one_mul]
  exact Nat.add_le_add (Nat.mul_le_mul_left a h₁) h₂

end FortnowGrochow
