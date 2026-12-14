import Mathlib.NumberTheory.Primorial
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Tactic.Ring

/-!
# Effective cutoff for powerful neighbours of factorials

Assume the adjacent-integer case of abc with exponent 4/3, with constant
at most 2^L after cubing. For n > 4608 + L both positive neighbours of
n! have a prime factor occurring exactly once. This includes the upper
square neighbour of the Brocard–Ramanujan problem.

The parameter L is external. This reduction does not evaluate it or
eliminate the finite range. The smooth-number estimate also applies
with any positive integer in place of the factorial if its primes
are bounded by n and it exceeds the same exponential threshold.
-/

namespace FactorialNeighbours

def rad (a : ℕ) : ℕ := ∏ p ∈ a.primeFactors, p

theorem smooth_bound {a n : ℕ} (hs : ∀ p : ℕ, p.Prime → p ∣ a → p ≤ n) :
    rad a ≤ 4 ^ n := by
  apply le_trans _ (primorial_le_four_pow n)
  apply Nat.le_of_dvd (primorial_pos n)
  apply (Nat.prod_primeFactors_dvd_iff (primorial_ne_zero n)).mpr
  intro p hp
  obtain ⟨pr,dvd,_⟩ := Nat.mem_primeFactors.mp hp
  exact Nat.mem_primeFactors.mpr
    ⟨pr,pr.dvd_primorial_iff.mpr (hs p pr dvd), primorial_ne_zero n⟩

theorem powerful_bound {b : ℕ} (hb : 0 < b)
    (h : ∀ p : ℕ, p.Prime → p ∣ b → p ^ 2 ∣ b) : rad b ^ 2 ≤ b := by
  apply Nat.le_of_dvd hb
  unfold rad
  rw [← Finset.prod_pow]
  refine dvd_trans ?_ (dvd_of_eq (Nat.prod_primeFactors_pow_factorization hb.ne').symm)
  apply Finset.prod_dvd_prod_of_dvd
  intro p hp
  obtain ⟨pr,dvd,_⟩ := Nat.mem_primeFactors.mp hp
  exact pow_dvd_pow p ((pr.pow_dvd_iff_le_factorization hb.ne').mp (h p pr dvd))

theorem smooth_neighbour {a b n K : ℕ} (ha : 0 < a) (hb : 0 < b)
    (hs : ∀ p : ℕ, p.Prime → p ∣ a → p ≤ n)
    (abc : max a b ^ 3 ≤ K * (rad a * rad b) ^ 4)
    (large : K * (4 ^ n) ^ 4 < a) :
    ∃ p : ℕ, p.Prime ∧ p ∣ b ∧ ¬ p ^ 2 ∣ b := by
  by_contra! h
  have H := powerful_bound hb h
  have M : 0 < max a b := lt_of_lt_of_le ha (le_max_left _ _)
  have ht : max a b ^ 3 < max a b ^ 3 := by
    calc
      _ ≤ K * (rad a * rad b) ^ 4 := abc
      _ = (K * rad a ^ 4) * (rad b ^ 2) ^ 2 := by ring
      _ ≤ (K * (4 ^ n) ^ 4) * (max a b) ^ 2 := Nat.mul_le_mul
        (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (smooth_bound hs) 4))
        (Nat.pow_le_pow_left (H.trans (le_max_right _ _)) 2)
      _ < max a b * (max a b) ^ 2 := Nat.mul_lt_mul_of_pos_right
        (large.trans_le (le_max_left _ _)) (Nat.pow_pos M)
      _ = _ := by ring
  exact lt_irrefl _ ht

theorem tail_lower {a n : ℕ} (h : a ≤ n) : a ^ (n - a) ≤ n.factorial :=
  le_trans (Nat.le_mul_of_pos_left _ (Nat.factorial_pos a))
    (Nat.factorial_mul_pow_sub_le_factorial h)

theorem factorial_tail {n L : ℕ} (hn : 4608 + L < n) :
    2 ^ L * (4 ^ n) ^ 4 < n.factorial := by
  calc
    _ = (2 : ℕ) ^ (L + 2 * n * 4) := by
      rw [pow_add, pow_mul, pow_mul]
      rfl
    _ < (2 : ℕ) ^ (9 * (n - 512)) :=
      pow_lt_pow_right₀ (by decide) (by omega)
    _ = 512 ^ (n - 512) := by rw [pow_mul]; rfl
    _ ≤ n.factorial := tail_lower (a := 512) (n := n) (by omega)

theorem large_factorial (L : ℕ)
    (abc : ∀ a b : ℕ, 0 < a → 0 < b → (a + 1 = b ∨ b + 1 = a) →
      max a b ^ 3 ≤ 2 ^ L * ((∏ p ∈ a.primeFactors, p) * (∏ p ∈ b.primeFactors, p)) ^ 4)
    {n b : ℕ} (hn : 4608 + L < n) (hb : 0 < b)
    (h : n.factorial + 1 = b ∨ b + 1 = n.factorial) :
    (∃ p : ℕ, p.Prime ∧ p ∣ b ∧ ¬ p ^ 2 ∣ b) ∧
    ∀ y k : ℕ, 2 ≤ k → b ≠ y ^ k := by
  have hit := smooth_neighbour (a := n.factorial) (b := b) (n := n)
    (Nat.factorial_pos n) hb (fun _ hp => hp.dvd_factorial.mp)
    (abc _ _ (Nat.factorial_pos n) hb h) (factorial_tail hn)
  refine ⟨hit, ?_⟩
  obtain ⟨p,hp,dvd,hp2⟩ := hit
  intro y k hk eq
  rw [eq] at dvd hp2
  exact hp2 (dvd_trans (pow_dvd_pow_of_dvd (hp.dvd_of_dvd_pow dvd) 2) (pow_dvd_pow y hk))

end FactorialNeighbours
