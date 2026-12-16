import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.GCD.Basic
import Lean.Elab.Tactic.Omega

/-!
# Prime-order slices for primitive perfect-power sums

The order-three slice records the exceptional primes in the height method
of OpenAI's *Beal's conjecture and primes of order three* (December 2026).
-/

namespace Mathproof.ArithmeticTensor

open scoped BigOperators

/-- A positive natural number is r-full when each prime divisor has order at least r. -/
def PrimeFull (r n : ℕ) : Prop :=
  n ≠ 0 ∧ ∀ p : ℕ, p.Prime → p ∣ n → r ≤ n.factorization p

/-- Prime factors at least `lower` occurring to exactly order `order`. -/
def orderPrimes (lower order n : ℕ) : Finset ℕ :=
  n.primeFactors.filter fun p => lower ≤ p ∧ n.factorization p = order

/-- Squarefree product of a prime-order slice. -/
def orderPrimeProduct (lower order n : ℕ) : ℕ :=
  ∏ p ∈ orderPrimes lower order n, p

theorem factorization_pow_apply (n k p : ℕ) :
    (n ^ k).factorization p = k * n.factorization p := by
  simp [Nat.factorization_pow]

theorem primeFull_pow {a k r : ℕ} (ha : a ≠ 0) (hr : r ≤ k) :
    PrimeFull r (a ^ k) := by
  refine ⟨pow_ne_zero _ ha, fun p hp hpa => ?_⟩
  rw [factorization_pow_apply]
  exact hr.trans (Nat.le_mul_of_pos_right _ (hp.factorization_pos_of_dvd ha (hp.dvd_of_dvd_pow hpa)))

theorem primeFull_mul {r a b : ℕ} (ha : PrimeFull r a) (hb : PrimeFull r b) :
    PrimeFull r (a * b) := by
  refine ⟨mul_ne_zero ha.1 hb.1, fun p hp h => ?_⟩
  rw [Nat.factorization_mul ha.1 hb.1, Finsupp.add_apply]
  rcases hp.dvd_mul.mp h with h | h
  · exact (ha.2 p hp h).trans (Nat.le_add_right _ _)
  · exact (hb.2 p hp h).trans (Nat.le_add_left _ _)

theorem factorization_pow_eq_order_iff {a k p order : ℕ} (horder : 0 < order) (hk : order ≤ k) :
    (a ^ k).factorization p = order ↔ k = order ∧ a.factorization p = 1 := by
  rw [factorization_pow_apply]
  constructor
  · intro h
    have hv : 0 < a.factorization p := by
      by_contra hzero
      simp [show a.factorization p = 0 by omega] at h
      omega
    have hkm : k ≤ k * a.factorization p := Nat.le_mul_of_pos_right _ hv
    have hkeq : k = order := by omega
    have hone : a.factorization p = 1 := by
      by_contra hne
      have htwo : 2 ≤ a.factorization p := by omega
      have hle := Nat.mul_le_mul_left k htwo
      omega
    exact ⟨hkeq, hone⟩
  · rintro ⟨rfl, hv⟩
    simp [hv]

theorem orderPrimes_disjoint {a b lower order : ℕ} (hab : a.Coprime b) :
    Disjoint (orderPrimes lower order a) (orderPrimes lower order b) := by
  rw [Finset.disjoint_left]
  intro p hpa hpb
  have ha := (Finset.mem_filter.mp hpa).1
  have hb := (Finset.mem_filter.mp hpb).1
  exact Nat.Prime.not_coprime_iff_dvd.mpr
    ⟨p, Nat.prime_of_mem_primeFactors ha, Nat.dvd_of_mem_primeFactors ha,
      Nat.dvd_of_mem_primeFactors hb⟩ hab

theorem orderPrimes_mul {a b lower order : ℕ} (ha : a ≠ 0) (hb : b ≠ 0)
    (hab : a.Coprime b) :
    orderPrimes lower order (a * b) =
      orderPrimes lower order a ∪ orderPrimes lower order b := by
  ext p
  simp only [orderPrimes, Finset.mem_filter, Finset.mem_union,
    Nat.mem_primeFactors_of_ne_zero ha, Nat.mem_primeFactors_of_ne_zero hb,
    Nat.mem_primeFactors_of_ne_zero (mul_ne_zero ha hb),
    Nat.factorization_mul_apply_of_coprime hab]
  constructor
  · rintro ⟨⟨hp, hpab⟩, hlower, ho⟩
    rcases hp.dvd_mul.mp hpab with hpa | hpb
    · have hnb : ¬ p ∣ b := fun hpb =>
        Nat.Prime.not_coprime_iff_dvd.mpr ⟨p, hp, hpa, hpb⟩ hab
      left
      exact ⟨⟨hp, hpa⟩, hlower, by simpa [Nat.factorization_eq_zero_of_not_dvd hnb] using ho⟩
    · have hna : ¬ p ∣ a := fun hpa =>
        Nat.Prime.not_coprime_iff_dvd.mpr ⟨p, hp, hpa, hpb⟩ hab
      right
      exact ⟨⟨hp, hpb⟩, hlower, by simpa [Nat.factorization_eq_zero_of_not_dvd hna] using ho⟩
  · rintro (⟨⟨hp, hpa⟩, hlower, ho⟩ | ⟨⟨hp, hpb⟩, hlower, ho⟩)
    · have hnb : ¬ p ∣ b := fun hpb =>
        Nat.Prime.not_coprime_iff_dvd.mpr ⟨p, hp, hpa, hpb⟩ hab
      exact ⟨⟨hp, hp.dvd_mul.mpr (Or.inl hpa)⟩, hlower,
        by simpa [Nat.factorization_eq_zero_of_not_dvd hnb] using ho⟩
    · have hna : ¬ p ∣ a := fun hpa =>
        Nat.Prime.not_coprime_iff_dvd.mpr ⟨p, hp, hpa, hpb⟩ hab
      exact ⟨⟨hp, hp.dvd_mul.mpr (Or.inr hpb)⟩, hlower,
        by simpa [Nat.factorization_eq_zero_of_not_dvd hna] using ho⟩

theorem orderPrimeProduct_mul {a b lower order : ℕ} (ha : a ≠ 0) (hb : b ≠ 0)
    (hab : a.Coprime b) :
    orderPrimeProduct lower order (a * b) =
      orderPrimeProduct lower order a * orderPrimeProduct lower order b := by
  unfold orderPrimeProduct
  rw [orderPrimes_mul ha hb hab, Finset.prod_union (orderPrimes_disjoint hab)]

theorem orderPrimes_pow_of_lt {a k lower order : ℕ} (hk : order < k) :
    orderPrimes lower order (a ^ k) = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro p hp
  rcases Finset.mem_filter.mp hp with ⟨hmem, _, horder⟩
  obtain ⟨hprime, hdiv, hne⟩ := Nat.mem_primeFactors.mp hmem
  have ha : a ≠ 0 := by
    rintro rfl
    exact hne (zero_pow (by omega))
  exact (not_le_of_gt hk) <| by
    have hle := (primeFull_pow ha (le_refl k)).2 p hprime hdiv
    simpa only [horder] using hle

theorem no_common_prime_iff_pairwise_coprime
    {x y z i j k : ℕ} (hi : 0 < i) (hj : 0 < j) (hk : 0 < k)
    (heq : x ^ i + y ^ j = z ^ k) :
    (¬ ∃ p : ℕ, p.Prime ∧ p ∣ x ∧ p ∣ y ∧ p ∣ z) ↔
      x.Coprime y ∧ x.Coprime z ∧ y.Coprime z := by
  constructor
  · intro h
    refine ⟨?_, ?_, ?_⟩
    · by_contra hxy
      obtain ⟨p, hp, hpx, hpy⟩ := Nat.Prime.not_coprime_iff_dvd.mp hxy
      have hsum := dvd_add (dvd_pow hpx hi.ne') (dvd_pow hpy hj.ne')
      exact h ⟨p, hp, hpx, hpy, hp.dvd_of_dvd_pow (heq ▸ hsum)⟩
    · by_contra hxz
      obtain ⟨p, hp, hpx, hpz⟩ := Nat.Prime.not_coprime_iff_dvd.mp hxz
      have hsum : p ∣ x ^ i + y ^ j := heq.symm ▸ dvd_pow hpz hk.ne'
      have hpy := (Nat.dvd_add_iff_right (dvd_pow hpx hi.ne')).mpr hsum
      exact h ⟨p, hp, hpx, hp.dvd_of_dvd_pow hpy, hpz⟩
    · by_contra hyz
      obtain ⟨p, hp, hpy, hpz⟩ := Nat.Prime.not_coprime_iff_dvd.mp hyz
      have hsum : p ∣ x ^ i + y ^ j := heq.symm ▸ dvd_pow hpz hk.ne'
      have hpx := (Nat.dvd_add_iff_left (dvd_pow hpy hj.ne')).mpr hsum
      exact h ⟨p, hp, hp.dvd_of_dvd_pow hpx, hpy, hpz⟩
  · rintro ⟨hxy, _, _⟩ ⟨p, hp, hpx, hpy, _⟩
    exact Nat.Prime.not_coprime_iff_dvd.mpr ⟨p, hp, hpx, hpy⟩ hxy

/-- Every exponent at least three can be absorbed into a fourth power or a prime power
whose exponent is at least three. -/
theorem exists_reduced_exponent {n : ℕ} (hn : 3 ≤ n) :
    ∃ d : ℕ, d ∣ n ∧ 3 ≤ d ∧ (d = 4 ∨ d.Prime) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    obtain ⟨p, hp, t, hnt⟩ := Nat.exists_prime_and_dvd (show n ≠ 1 by omega)
    by_cases h3 : 3 ≤ p
    · exact ⟨p, ⟨t, hnt⟩, h3, Or.inr hp⟩
    · have hp2 : p = 2 := by have := hp.two_le; omega
      subst p
      by_cases ht3 : 3 ≤ t
      · have htn : t < n := by omega
        obtain ⟨d, hdt, hd, hkind⟩ := ih t htn ht3
        have htn' : t ∣ n := ⟨2, by omega⟩
        exact ⟨d, hdt.trans htn', hd, hkind⟩
      · have hn4 : n = 4 := by omega
        exact ⟨4, hn4 ▸ dvd_rfl, by omega, Or.inl rfl⟩

/-- A sufficient signature family for Beal's conjecture over positive natural numbers. -/
theorem beal_of_reduced_exponents
    (solve : ∀ x y z i j k : ℕ, x ≠ 0 → y ≠ 0 → z ≠ 0 →
      3 ≤ i → 3 ≤ j → 3 ≤ k → (i = 4 ∨ i.Prime) →
      (j = 4 ∨ j.Prime) → (k = 4 ∨ k.Prime) → x ^ i + y ^ j = z ^ k →
      ∃ p : ℕ, p.Prime ∧ p ∣ x ∧ p ∣ y ∧ p ∣ z)
    {x y z i j k : ℕ} (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (hi : 3 ≤ i) (hj : 3 ≤ j) (hk : 3 ≤ k) (heq : x ^ i + y ^ j = z ^ k) :
    ∃ p : ℕ, p.Prime ∧ p ∣ x ∧ p ∣ y ∧ p ∣ z := by
  obtain ⟨i', ⟨u, rfl⟩, hi', hiKind⟩ := exists_reduced_exponent hi
  obtain ⟨j', ⟨v, rfl⟩, hj', hjKind⟩ := exists_reduced_exponent hj
  obtain ⟨k', ⟨w, rfl⟩, hk', hkKind⟩ := exists_reduced_exponent hk
  have hpowers : (x ^ u) ^ i' + (y ^ v) ^ j' = (z ^ w) ^ k' := by
    simpa only [← pow_mul, Nat.mul_comm u i', Nat.mul_comm v j', Nat.mul_comm w k'] using heq
  obtain ⟨p, hp, hpx, hpy, hpz⟩ := solve _ _ _ _ _ _
    (pow_ne_zero _ hx) (pow_ne_zero _ hy) (pow_ne_zero _ hz)
    hi' hj' hk' hiKind hjKind hkKind hpowers
  exact ⟨p, hp, hp.dvd_of_dvd_pow hpx, hp.dvd_of_dvd_pow hpy, hp.dvd_of_dvd_pow hpz⟩

/-- The order-th power of an exact-order prime product divides the original number. -/
theorem orderPrimeProduct_pow_dvd (lower order n : ℕ) :
    orderPrimeProduct lower order n ^ order ∣ n := by
  let f := n.factorization.filter fun p => lower ≤ p ∧ n.factorization p = order
  have hle : f ≤ n.factorization := by
    intro p
    dsimp [f]
    rw [Finsupp.filter_apply]
    split <;> simp
  have hprod : f.prod (· ^ ·) = orderPrimeProduct lower order n ^ order := by
    rw [Finsupp.prod, orderPrimeProduct, ← Finset.prod_pow]
    change (∏ p ∈ orderPrimes lower order n, p ^ f p) =
      ∏ p ∈ orderPrimes lower order n, p ^ order
    apply Finset.prod_congr rfl
    intro p hp
    have hpmem := (Finset.mem_filter.mp hp).2
    rw [show f p = n.factorization p from Finsupp.filter_apply_pos _ _ hpmem, hpmem.2]
  rw [← hprod]
  exact Nat.prod_pow_dvd_of_le_factorization hle

/-- A directly checkable case split for perfect powers of exponent at least three. -/
theorem two_four_full_or_two_cubes
    {x y z i j k : ℕ} (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (hi : 3 ≤ i) (hj : 3 ≤ j) (hk : 3 ≤ k) :
    (PrimeFull 4 (x ^ i) ∧ PrimeFull 4 (y ^ j)) ∨
      (PrimeFull 4 (x ^ i) ∧ PrimeFull 4 (z ^ k)) ∨
      (PrimeFull 4 (y ^ j) ∧ PrimeFull 4 (z ^ k)) ∨
      (i = 3 ∧ j = 3) ∨ (i = 3 ∧ k = 3) ∨ (j = 3 ∧ k = 3) := by
  by_cases hi4 : 4 ≤ i <;> by_cases hj4 : 4 ≤ j <;> by_cases hk4 : 4 ≤ k
  all_goals first
    | exact Or.inl ⟨primeFull_pow hx hi4, primeFull_pow hy hj4⟩
    | exact Or.inr (Or.inl ⟨primeFull_pow hx hi4, primeFull_pow hz hk4⟩)
    | exact Or.inr (Or.inr (Or.inl ⟨primeFull_pow hy hj4, primeFull_pow hz hk4⟩))
    | exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega, by omega⟩)))
    | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega, by omega⟩))))
    | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega, by omega⟩))))

theorem orderPrimes_pow_self {a lower order : ℕ} (horder : 0 < order) :
    orderPrimes lower order (a ^ order) = orderPrimes lower 1 a := by
  ext p
  simp only [orderPrimes, Finset.mem_filter, Nat.primeFactors_pow a horder.ne',
    factorization_pow_eq_order_iff horder le_rfl, true_and]

end Mathproof.ArithmeticTensor
