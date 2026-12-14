import Mathlib.Data.Nat.ChineseRemainder
import Mathlib.NumberTheory.Primorial
import Mathlib.Data.Nat.Factorization.Basic

/-!
# Arithmetic progressions of intervals with independent power classes

Given m and a lower bound w, an entire arithmetic progression of positive
starts gives m + 1 consecutive integers with private simple prime factors
larger than both m and w. This construction is unconditional.
-/

namespace FactorialIntervals

theorem interval_progression (m w : ℕ) :
    ∃ a M : ℕ, 0 < a ∧ 0 < M ∧ ∀ t i : ℕ, i ≤ m →
      ∃ p : ℕ, p.Prime ∧ m + w < p ∧ (a + t * M + i).factorization p = 1 ∧
        ∀ j : ℕ, j ≤ m → j ≠ i → ¬p ∣ a + t * M + j := by
  let P := fun i : ℕ => Nat.nth Nat.Prime (m + w + i)
  have hp (i : ℕ) : (P i).Prime := Nat.prime_nth_prime _
  have big (i : ℕ) : m + w < P i := by
    exact lt_of_lt_of_le (by omega : m + w < m + w + i + 2) (Nat.add_two_le_nth_prime _)
  have inj : Function.Injective P := fun i j h =>
    Nat.add_left_cancel ((Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective h)
  let S := Finset.range (m + 1)
  let s := fun i : ℕ => P i ^ 2
  have nz : ∀ i ∈ S, s i ≠ 0 := fun i _ => pow_ne_zero _ (hp i).ne_zero
  obtain ⟨b, hb⟩ := Nat.chineseRemainderOfFinset (fun i => P i - i) s S nz
    (fun i _ j _ h => ((Nat.coprime_primes (hp i) (hp j)).mpr
      (fun e => h (inj e))).pow _ _)
  let M := ∏ i ∈ S, s i
  have pos : 0 < M := Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.mpr nz)
  refine ⟨b + M, M, by omega, pos, ?_⟩
  intro t i hi
  have mem : i ∈ S := Finset.mem_range.mpr (by omega)
  have md : s i ∣ M := Finset.dvd_prod_of_mem s mem
  have e : Nat.ModEq (s i) (b + M + t * M + i) (P i) := by
    have zero : Nat.ModEq (s i) M 0 := Nat.modEq_zero_iff_dvd.mpr md
    have tz : Nat.ModEq (s i) (t * M) 0 := Nat.modEq_zero_iff_dvd.mpr
      (dvd_mul_of_dvd_right md t)
    have c := (((hb i mem).add zero).add tz).add_right i
    have bound := big i
    simpa only [add_zero, Nat.sub_add_cancel (show i ≤ P i by omega)] using c
  have dv : P i ∣ b + M + t * M + i :=
    (e.dvd_iff (show P i ∣ s i by unfold s; rw [sq]; exact dvd_mul_right _ _)).mpr (dvd_refl _)
  have notsq : ¬P i ^ 2 ∣ b + M + t * M + i := by
    intro h
    have bad := (e.dvd_iff (dvd_refl _)).mp h
    have sqgt : P i < P i ^ 2 := by
      rw [sq]
      exact (lt_mul_of_one_lt_right (hp i).pos (hp i).one_lt)
    exact sqgt.not_ge (Nat.le_of_dvd (hp i).pos bad)
  have ne : b + M + t * M + i ≠ 0 := by omega
  have vp := (hp i).factorization_pos_of_dvd ne dv
  have small : ¬2 ≤ (b + M + t * M + i).factorization (P i) :=
    fun h => notsq (((hp i).pow_dvd_iff_le_factorization ne).mpr h)
  refine ⟨P i, hp i, big i, by omega, ?_⟩
  intro j hj diff dvj
  have bound := big i
  rcases lt_or_gt_of_ne diff with ji | ij
  · have := Nat.le_of_dvd (by omega : 0 < (b + M + t * M + i) - (b + M + t * M + j))
      (Nat.dvd_sub dv dvj)
    omega
  · have := Nat.le_of_dvd (by omega : 0 < (b + M + t * M + j) - (b + M + t * M + i))
      (Nat.dvd_sub dvj dv)
    omega

end FactorialIntervals
