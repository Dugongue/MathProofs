import Mathlib.Tactic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.RingTheory.Coprime.Lemmas

namespace DualCubeNine

private theorem lift_root {n x r M : ℤ} (hv : M ∣ x-r)
    (hr : r = -n ∨ r = 1+n) : M ∣ x*(x-1)-n-n^2 := by
  obtain ⟨k,hk⟩ := hv
  refine ⟨k*(x+r-1), ?_⟩
  rcases hr with h | h <;> subst r
  · linear_combination (x-n-1)*hk
  · linear_combination (x+n)*hk

theorem denominator_guard (n : ℤ) :
    (∃ x : ℤ, x % 2 = 1 ∧ (x-1) % 3 ≠ 0 ∧ n^2 ∣ x*(x-1)-n) ↔ n ≠ 0 := by
  constructor
  · rintro ⟨x,h2,h3,hd⟩ rfl
    simp at hd
    rcases hd with h | h <;> omega
  · intro hn
    have hnn : (n^2).natAbs ≠ 0 := by simpa using pow_ne_zero 2 hn
    obtain ⟨a,m,hm,hfac⟩ := Nat.exists_eq_two_pow_mul_odd hnn
    have hprod : n^2 = (2:ℤ)^a * m := by
      have hh := congrArg (fun z : ℕ => (z:ℤ)) hfac
      simpa [Int.natCast_natAbs, abs_of_nonneg (sq_nonneg n)] using hh
    let A : ℤ := 2^(a+1)
    let B : ℤ := 3*m
    have hco : IsCoprime A B := by
      have h : Nat.Coprime 2 (3*m) := Nat.coprime_two_left.mpr ((by decide : Odd 3).mul hm)
      have h' := h.isCoprime
      push_cast at h'
      exact h'.pow_left
    let r := if n % 2 = 0 then 1+n else -n
    let s := if n % 3 = 2 then 1+n else -n
    have hr : r = -n ∨ r = 1+n := by dsimp [r]; split <;> simp
    have hs : s = -n ∨ s = 1+n := by dsimp [s]; split <;> simp
    have hr2 : r % 2 = 1 := by dsimp [r]; split <;> omega
    have hs3 : (s-1) % 3 ≠ 0 := by dsimp [s]; split <;> omega
    obtain ⟨p,q,hpq⟩ := hco
    let x := r+(s-r)*p*A
    have hxA : A ∣ x-r := ⟨(s-r)*p, by dsimp [x]; ring⟩
    have hxB : B ∣ x-s := ⟨-(s-r)*q, by dsimp [x]; linear_combination (s-r)*hpq⟩
    have h2A : (2:ℤ) ∣ A := ⟨2^a, by dsimp [A]; ring⟩
    have h3B : (3:ℤ) ∣ B := ⟨m,rfl⟩
    have h2 := h2A.trans hxA
    have h3 := h3B.trans hxB
    refine ⟨x, by omega, by omega, ?_⟩
    have hd : n^2 ∣ A*B := by
      refine ⟨6, ?_⟩
      dsimp [A,B]
      rw [hprod, pow_succ]
      ring
    have HC : IsCoprime A B := ⟨p,q,hpq⟩
    obtain ⟨j,hj⟩ := hd.trans (HC.mul_dvd (lift_root hxA hr) (lift_root hxB hs))
    exact ⟨j+1, by linear_combination hj⟩

end DualCubeNine
