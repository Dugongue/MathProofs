import Mathproof.FactorialNeighbourCutoff

/-!
# Independent power classes in punctured factorial intervals

The input is the adjacent case of abc with exponent 4/3, cubed. For
comparison, Theorem A of OpenAI, *The abc conjecture* (11 December 2026),
gives this bound with 2^L at least the cube of its threshold for ε = 1/3.
The bound is an explicit hypothesis here.

Every positive member of [n! - n, n! + n] except n! has a private prime
of multiplicity one exceeding 2n. Even after excluding the prime factors
of any given positive integer at most 2^n, such a prime remains. This
detects every exponent in an arbitrary weighted product.
-/

namespace FactorialIntervals
open FactorialNeighbours

theorem private_prime_bound {a b n d L : ℕ}
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hs : ∀ p : ℕ, p.Prime → p ∣ a → p ≤ n)
    (abc : max a b ^ 3 ≤ 2 ^ L * (rad a * rad b) ^ 4)
    (large : 2 ^ L * (4 ^ n) ^ 4 * (primorial (2 * n) * d) ^ 2 < a) :
    ∃ p : ℕ, p.Prime ∧ 2 * n < p ∧ ¬p ∣ d ∧ b.factorization p = 1 := by
  by_contra! h
  have hpos := Nat.mul_pos hb (Nat.mul_pos (primorial_pos (2 * n)) hd)
  have bound : rad b ^ 2 ≤ b * (primorial (2 * n) * d) := by
    apply Nat.le_of_dvd hpos
    have pow_two : ∀ p ∈ b.primeFactors, p ^ 2 ∣ b * (primorial (2 * n) * d) := by
      intro p hp
      obtain ⟨prime, dv, _⟩ := Nat.mem_primeFactors.mp hp
      by_cases extra : p ∣ primorial (2 * n) * d
      · rw [sq]
        exact Nat.mul_dvd_mul dv extra
      have big : 2 * n < p := lt_of_not_ge fun le =>
        extra (dvd_mul_of_dvd_left (prime.dvd_primorial_iff.mpr le) d)
      have ne := h p prime big (fun hpd => extra (dvd_mul_of_dvd_right hpd _))
      have pos := prime.factorization_pos_of_dvd hb.ne' dv
      exact dvd_mul_of_dvd_left ((prime.pow_dvd_iff_le_factorization hb.ne').mpr
        (show 2 ≤ b.factorization p by omega)) _
    unfold rad
    rw [← Finset.prod_pow]
    refine dvd_trans ?_ (dvd_of_eq (Nat.prod_primeFactors_pow_factorization hpos.ne').symm)
    refine dvd_trans ?_ (Finset.prod_dvd_prod_of_subset b.primeFactors _ _ ?_)
    · apply Finset.prod_dvd_prod_of_dvd
      intro p hp
      have prime := (Nat.mem_primeFactors.mp hp).1
      apply pow_dvd_pow
      apply (prime.pow_dvd_iff_le_factorization hpos.ne').mp
      exact pow_two p hp
    · intro q hq
      obtain ⟨hq', hdv, _⟩ := Nat.mem_primeFactors.mp hq
      exact Nat.mem_primeFactors.mpr ⟨hq', dvd_mul_of_dvd_left hdv _, hpos.ne'⟩
  have M : 0 < max a b := ha.trans_le (le_max_left _ _)
  have boom : max a b ^ 3 < max a b ^ 3 := by
    calc
      _ ≤ 2 ^ L * (rad a * rad b) ^ 4 := abc
      _ = (2 ^ L * rad a ^ 4) * (rad b ^ 2) ^ 2 := by ring
      _ ≤ (2 ^ L * (4 ^ n) ^ 4) * (max a b * (primorial (2 * n) * d)) ^ 2 :=
        Nat.mul_le_mul (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (smooth_bound hs) _))
          (Nat.pow_le_pow_left (bound.trans (Nat.mul_le_mul_right _ (le_max_right _ _))) _)
      _ = (2 ^ L * (4 ^ n) ^ 4 * (primorial (2 * n) * d) ^ 2) * max a b ^ 2 := by ring
      _ < max a b * max a b ^ 2 := Nat.mul_lt_mul_of_pos_right
        (large.trans_le (le_max_left _ _)) (Nat.pow_pos M)
      _ = _ := by ring
  exact lt_irrefl _ boom

theorem growth {n L d h : ℕ} (hn : 20971520 + L < n) (hd : d ≤ 2 ^ n) (hh : h ≤ n) :
    h * (2 ^ L * (4 ^ n) ^ 4 * (primorial (2 * n) * d) ^ 2) < n.factorial := by
  calc
    _ ≤ 2 ^ n * (2 ^ L * (4 ^ n) ^ 4 * (4 ^ (2 * n) * 2 ^ n) ^ 2) :=
      Nat.mul_le_mul (hh.trans (Nat.lt_two_pow_self (n := n)).le)
        (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left
          (Nat.mul_le_mul (primorial_le_four_pow _) hd) 2))
    _ = (2 : ℕ) ^ (n + (L + 2 * n * 4 + (2 * (2 * n) + n) * 2)) := by
      simp only [pow_add, pow_mul]
      rfl
    _ < (2 : ℕ) ^ (20 * (n - 1048576)) := pow_lt_pow_right₀ (by decide) (by omega)
    _ = 1048576 ^ (n - 1048576) := by rw [pow_mul]; rfl
    _ ≤ n.factorial := tail_lower (a := 1048576) (by omega)

theorem private_prime (L : ℕ)
    (abc : ∀ a b : ℕ, 0 < a → 0 < b → (a + 1 = b ∨ b + 1 = a) →
      max a b ^ 3 ≤ 2 ^ L * (rad a * rad b) ^ 4)
    {n x d : ℕ} (hn : 20971520 + L < n) (hd : 0 < d) (hd' : d ≤ 2 ^ n)
    (hx : 0 < x) (hne : x ≠ n.factorial)
    (lower : n.factorial ≤ x + n) (upper : x ≤ n.factorial + n) :
    ∃ p : ℕ, p.Prime ∧ 2 * n < p ∧ ¬p ∣ d ∧ x.factorization p = 1 ∧
      ∀ y : ℕ, y ≠ x → n.factorial ≤ y + n → y ≤ n.factorial + n → ¬p ∣ y := by
  obtain ⟨h, hp, hh, adj⟩ : ∃ h, 0 < h ∧ h ≤ n ∧
      (n.factorial + h = x ∨ x + h = n.factorial) := by
    rcases lt_or_gt_of_ne hne with lt | gt
    · exact ⟨n.factorial - x, by omega, by omega, Or.inr (by omega)⟩
    · exact ⟨x - n.factorial, by omega, by omega, Or.inl (by omega)⟩
  obtain ⟨a, ha⟩ := Nat.dvd_factorial hp hh
  obtain ⟨b, hb⟩ : h ∣ x := by
    rcases adj with e | e
    · rw [← e]
      exact dvd_add ⟨a, ha⟩ (dvd_refl _)
    · exact (Nat.dvd_add_iff_left (dvd_refl h)).mpr (by rw [e]; exact Nat.dvd_factorial hp hh)
  have ap : 0 < a := Nat.pos_of_ne_zero fun e => (Nat.factorial_pos n).ne' (by rw [ha, e, mul_zero])
  have bp : 0 < b := Nat.pos_of_ne_zero fun e => hx.ne' (by rw [hb, e, mul_zero])
  have adj' : a + 1 = b ∨ b + 1 = a := by
    rw [ha, hb] at adj
    rcases adj with e | e
    · exact Or.inl (Nat.eq_of_mul_eq_mul_left hp (by rw [mul_add, mul_one, e]))
    · exact Or.inr (Nat.eq_of_mul_eq_mul_left hp (by rw [mul_add, mul_one, e]))
  have smooth : ∀ p : ℕ, p.Prime → p ∣ a → p ≤ n := by
    intro p prime dv
    apply prime.dvd_factorial.mp
    rw [ha]
    exact dvd_mul_of_dvd_right dv h
  have large := growth hn hd' hh
  rw [ha] at large
  obtain ⟨p, prime, big, avoid, fac⟩ := private_prime_bound ap bp hd smooth
    (abc a b ap bp adj') (Nat.lt_of_mul_lt_mul_left large)
  have small : ¬p ∣ h := fun dvd => (show h < p by omega).not_ge (Nat.le_of_dvd hp dvd)
  have one : x.factorization p = 1 := by
    rw [hb, Nat.factorization_mul hp.ne' bp.ne', Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd small, fac, zero_add]
  have pd : p ∣ x := by
    by_contra nd
    rw [Nat.factorization_eq_zero_of_not_dvd nd] at one
    contradiction
  refine ⟨p, prime, big, avoid, one, ?_⟩
  intro y ne lo hi dv
  rcases lt_or_gt_of_ne ne with yx | xy
  · have := Nat.le_of_dvd (Nat.sub_pos_of_lt yx) (Nat.dvd_sub pd dv)
    omega
  · have := Nat.le_of_dvd (Nat.sub_pos_of_lt xy) (Nat.dvd_sub dv pd)
    omega

theorem read_exponents (L : ℕ)
    (abc : ∀ a b : ℕ, 0 < a → 0 < b → (a + 1 = b ∨ b + 1 = a) →
      max a b ^ 3 ≤ 2 ^ L * (rad a * rad b) ^ 4)
    {n : ℕ} (hn : 20971520 + L < n)
    (S : Finset ℕ)
    (hS : ∀ x ∈ S, 0 < x ∧ x ≠ n.factorial ∧
      n.factorial ≤ x + n ∧ x ≤ n.factorial + n)
    (e : ℕ → ℕ) {k y d : ℕ} (hd : 0 < d) (hd' : d ≤ 2 ^ n)
    (eq : d * (∏ x ∈ S, x ^ e x) = y ^ k) :
    ∀ x ∈ S, k ∣ e x := by
  intro x hx
  obtain ⟨xp, ne, lo, hi⟩ := hS x hx
  obtain ⟨p, _, _, avoid, one, uniq⟩ := private_prime L abc hn hd hd' xp ne lo hi
  have nz : ∀ z ∈ S, z ^ e z ≠ 0 := fun z hz => pow_ne_zero _ (hS z hz).1.ne'
  have same := congrArg (fun t : ℕ => t.factorization p) eq
  change (d * (∏ z ∈ S, z ^ e z)).factorization p = (y ^ k).factorization p at same
  rw [Nat.factorization_mul hd.ne' (Finset.prod_ne_zero_iff.mpr nz), Finsupp.add_apply,
    Nat.factorization_eq_zero_of_not_dvd avoid, zero_add,
    Nat.factorization_prod_apply nz, Finset.sum_eq_single_of_mem x hx] at same
  · simp only [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul, one, mul_one] at same
    exact ⟨_, same⟩
  · intro z hz zne
    have nd := uniq z zne (hS z hz).2.2.1 (hS z hz).2.2.2
    simp [Nat.factorization_pow, Nat.factorization_eq_zero_of_not_dvd nd]

theorem factorial_power_criterion (L : ℕ)
    (abc : ∀ a b : ℕ, 0 < a → 0 < b → (a + 1 = b ∨ b + 1 = a) →
      max a b ^ 3 ≤ 2 ^ L * (rad a * rad b) ^ 4)
    {n : ℕ} (hn : 20971520 + L < n)
    (S : Finset ℕ)
    (hS : ∀ x ∈ S, 0 < x ∧ x ≠ n.factorial ∧
      n.factorial ≤ x + n ∧ x ≤ n.factorial + n)
    (e : ℕ → ℕ) (k : ℕ) :
    (∃ y : ℕ, (∏ x ∈ S, x ^ e x) = y ^ k) ↔ ∀ x ∈ S, k ∣ e x := by
  constructor
  · rintro ⟨y, eq⟩
    exact read_exponents L abc hn S hS e (y := y) (d := 1) (by decide)
      (Nat.pow_pos (by decide : 0 < 2)) (by rw [one_mul, eq])
  · intro div
    refine ⟨∏ x ∈ S, x ^ (e x / k), ?_⟩
    rw [← Finset.prod_pow]
    refine Finset.prod_congr rfl fun x hx => ?_
    rw [← pow_mul, Nat.div_mul_cancel (div x hx)]

end FactorialIntervals
