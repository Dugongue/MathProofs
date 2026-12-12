import Mathproof.MatchingSynthesisUniform
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.IntervalCases

/-!
# A fixed matching saving independent of the prime

Choosing the consecutive prices p − 1 and p saves a factor of 27/32
on the cubed matching count for each elementary abelian coordinate.
Combining this with a monotone cut saves the same factor on the sixth
power for each comparable pair of any finite strict order.
-/

namespace PrimeMatching

open Finset

private theorem exp_est (n : ℕ) (hn : 0 < n) : 4 * (n + 1) ^ n ≤ 11 * n ^ n := by
  have pos : (0 : ℝ) < n := by exact_mod_cast hn
  have h : (((n : ℝ) + 1) / n) ^ n ≤ 11 / 4 := by
    calc
      _ = (1 / (n : ℝ) + 1) ^ n := by rw [add_comm (n : ℝ), add_div, div_self pos.ne']
      _ ≤ Real.exp (1 / (n : ℝ)) ^ n :=
        pow_le_pow_left₀ (by positivity) (Real.add_one_le_exp _) n
      _ = Real.exp 1 := by rw [← Real.exp_nat_mul, mul_one_div_cancel pos.ne']
      _ ≤ _ := Real.exp_one_lt_d9.le.trans (by norm_num)
  rw [div_pow] at h
  have h' := (div_le_div_iff₀ (pow_pos pos n) (by norm_num : (0 : ℝ) < 4)).mp h
  rw [mul_comm _ (4 : ℝ)] at h'
  exact_mod_cast h'

private theorem large_gap {n : ℕ} (hn : 9 ≤ n) :
    32 * ((n + 1) ^ (n + 1) - n ^ (n + 1)) ^ 3 ≤
      27 * (n + 1) ^ 3 * (n * (n + 1) ^ 2) ^ n := by
  let A := n ^ n
  let B := (n + 1) ^ n
  have h : 4 * B ≤ 11 * A := exp_est n (by omega)
  have lower : 18 * ((n + 1) * B) ≤ 55 * (n * A) := by
    have h1 := Nat.mul_le_mul_right B (show 9 * (n + 1) ≤ 10 * n by omega)
    have h2 := Nat.mul_le_mul_left n h
    nlinarith only [h1, h2]
  have step : 55 * ((n + 1) ^ (n + 1) - n ^ (n + 1)) ≤ 37 * ((n + 1) * B) := by
    rw [pow_succ', pow_succ' n]
    change 55 * ((n + 1) * B - n * A) ≤ _
    omega
  apply Nat.le_of_mul_le_mul_left _ (by decide : 0 < 4 * 55 ^ 3)
  calc
    _ = 128 * (55 * ((n + 1) ^ (n + 1) - n ^ (n + 1))) ^ 3 := by ring
    _ ≤ 128 * (37 * ((n + 1) * B)) ^ 3 :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left step 3)
    _ = 32 * 37 ^ 3 * ((n + 1) ^ 3 * B ^ 2) * (4 * B) := by ring
    _ ≤ 32 * 37 ^ 3 * ((n + 1) ^ 3 * B ^ 2) * (11 * A) := Nat.mul_le_mul_left _ h
    _ = (32 * 37 ^ 3 * 11) * ((n + 1) ^ 3 * A * B ^ 2) := by ring
    _ ≤ (4 * 55 ^ 3 * 27) * ((n + 1) ^ 3 * A * B ^ 2) :=
      Nat.mul_le_mul_right _ (by decide)
    _ = _ := by
      rw [mul_pow n, ← pow_mul (n + 1) 2, mul_comm 2 n, pow_mul]
      change _ = _ * (_ * (A * B ^ 2))
      ring

/-- The integer price estimate holds even when p is composite. -/
theorem price_gap (p : ℕ) (hp : 2 ≤ p) :
    32 * (∑ j : Fin p, (p - 1) ^ j.val * p ^ (p - 1 - j.val)) ^ 3 ≤
      27 * p ^ 3 * ((p - 1) * p ^ 2) ^ (p - 1) := by
  have telescope := geom_sum₂_mul_of_le (Nat.sub_le p 1) p
  rw [show p - (p - 1) = 1 by omega, mul_one, ← Fin.sum_univ_eq_sum_range] at telescope
  rw [telescope]
  cases p with
  | zero => omega
  | succ n =>
    simp only [Nat.add_sub_cancel]
    by_cases hn : 9 ≤ n
    · exact large_gap hn
    · have hn1 : 1 ≤ n := by omega
      interval_cases n <;> decide

private theorem save {N B p m : ℕ} (hp : 2 ≤ p)
    (h : N * ((p - 1) * p ^ 2) ^ ((p - 1) * m) ≤
      B * ((∑ j : Fin p, (p - 1) ^ j.val * p ^ (p - 1 - j.val)) ^ 3) ^ m) :
    N * 32 ^ m ≤ B * (27 * p ^ 3) ^ m := by
  let q := ((p - 1) * p ^ 2) ^ (p - 1)
  have pos : 0 < q :=
    pow_pos (Nat.mul_pos (by omega) (pow_pos (by omega) _)) _
  rw [pow_mul] at h
  apply Nat.le_of_mul_le_mul_right _ (pow_pos pos m)
  rw [mul_right_comm N, mul_assoc B, ← mul_pow]
  refine (Nat.mul_le_mul_right _ h).trans ?_
  rw [mul_assoc, ← mul_pow]
  exact Nat.mul_le_mul_left B (Nat.pow_le_pow_left ((mul_comm _ 32).le.trans (price_gap p hp)) m)

/-- A fixed per-coordinate discount in every group extension with
elementary abelian kernel. -/
theorem extension_gap {p : ℕ} [Fact p.Prime] {A I U G : Type}
    [Fintype A] [Fintype I] [Fintype U] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (x y z : U → G) (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w) :
    Fintype.card U ^ 3 * 32 ^ Fintype.card I ≤
      Fintype.card A ^ 3 * (27 * p ^ 3) ^ Fintype.card I := by
  have h := extension_bound π onto ι inj add kernel x y z matching (p - 1) p (Nat.sub_le p 1)
  rw [mul_pow _ _ 3, ← pow_mul _ (Fintype.card I) 3, mul_comm (Fintype.card I) 3,
    pow_mul _ 3 (Fintype.card I)] at h
  exact save (Fact.out : p.Prime).two_le h

/-- Every comparable pair yields the same saving, uniformly in the
prime and in the strict order. -/
theorem pattern_gap {p : ℕ} [Fact p.Prime] {I U : Type}
    [Fintype I] [DecidableEq I] [Fintype U] (R : I → I → Prop) [DecidableRel R]
    (irr : ∀ i, ¬ R i i) (trans : ∀ i j k, R i j → R j k → R i k)
    (x y z : U → Matrix I I (ZMod p))
    (hx : ∀ u i j, ¬ R i j → x u i j = (1 : Matrix I I (ZMod p)) i j)
    (hy : ∀ u i j, ¬ R i j → y u i j = (1 : Matrix I I (ZMod p)) i j)
    (hz : ∀ u i j, ¬ R i j → z u i j = (1 : Matrix I I (ZMod p)) i j)
    (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w) :
    Fintype.card U ^ 6 * 32 ^ Fintype.card (Edge R) ≤
      (27 * p ^ 6) ^ Fintype.card (Edge R) := by
  have hp := (Fact.out : p.Prime).two_le
  have h := uniform_bound R irr trans x y z hx hy hz matching (p - 1) p (by omega) (Nat.sub_le p 1)
  rw [← pow_mul, mul_pow (p ^ 3)] at h
  have k := save hp h
  rw [← mul_pow] at k
  rwa [show p ^ 3 * (27 * p ^ 3) = 27 * p ^ 6 by ring] at k

end PrimeMatching

#print axioms PrimeMatching.price_gap
#print axioms PrimeMatching.extension_gap
#print axioms PrimeMatching.pattern_gap
