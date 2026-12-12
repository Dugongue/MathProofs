import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic
import Mathlib.NumberTheory.NumberField.InfinitePlace.TotallyRealComplex
import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Algebra.Order.Floor.Ring

/-!
# Chebyshev–Pell sequences over a commutative ring

Verbatim copy of §1 ("Algebraic Chebyshev–Pell Sequences") of formal-papers
`PaperLib/NumberTheory/Diophantine/Shlapentokh/PellChebyshev.lean` (local copy
formal-papers Shlapentokh/PellChebyshev.lean, lines 53–335),
moved out of the Lean module system and into the namespace `H10NumberFields.R3C.Shl`; credit to
its authors. Used by `R3CDenefCore` (Denef–Lipshitz: `ℤ` in imaginary quadratic rings).
-/

namespace H10NumberFields.R3C.Shl

open NumberField

section Algebraic

variable {R : Type*} [CommRing R]

/-- Simultaneous recurrence `(X_k(a), Y_k(a))` for `(a + √(a^2 - 1))^k` over a commutative ring. -/
def pellPair (a : R) : ℕ → R × R
  | 0 => (1, 0)
  | k + 1 =>
      let p := pellPair a k
      (a * p.1 + (a ^ 2 - 1) * p.2, p.1 + a * p.2)

/-- First coordinate `X_k(a)` of `(a + √(a^2 - 1))^k`. -/
def pellX (a : R) (k : ℕ) : R := (pellPair a k).1

/-- Second coordinate `Y_k(a)` of `(a + √(a^2 - 1))^k`. -/
def pellY (a : R) (k : ℕ) : R := (pellPair a k).2

@[simp] theorem pellX_zero (a : R) : pellX a 0 = 1 := by simp [pellX, pellPair]

@[simp] theorem pellY_zero (a : R) : pellY a 0 = 0 := by simp [pellY, pellPair]

@[simp] theorem pellX_succ (a : R) (k : ℕ) :
    pellX a (k + 1) = a * pellX a k + (a ^ 2 - 1) * pellY a k := by
  simp [pellX, pellY, pellPair]

@[simp] theorem pellY_succ (a : R) (k : ℕ) :
    pellY a (k + 1) = pellX a k + a * pellY a k := by
  simp [pellX, pellY, pellPair]

theorem pellX_one (a : R) : pellX a 1 = a := by simp

theorem pellY_one (a : R) : pellY a 1 = 1 := by simp

theorem pellX_succ_succ (a : R) (k : ℕ) :
    pellX a (k + 2) = 2 * a * pellX a (k + 1) - pellX a k := by
  simp only [pellX_succ, pellY_succ]; ring

theorem pellY_succ_succ (a : R) (k : ℕ) :
    pellY a (k + 2) = 2 * a * pellY a (k + 1) - pellY a k := by
  simp only [pellX_succ, pellY_succ]; ring

theorem pellX_succ_eq (a : R) (k : ℕ) :
    pellX a (k + 1) = a * pellY a (k + 1) - pellY a k := by
  simp only [pellX_succ, pellY_succ]; ring

theorem pell_eq (a : R) (k : ℕ) :
    pellX a k ^ 2 - (a ^ 2 - 1) * pellY a k ^ 2 = 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    simp only [pellX_succ, pellY_succ]
    linear_combination ih

private lemma pell_add_aux (a : R) (m n : ℕ) :
    pellX a (m + n) = pellX a m * pellX a n + (a ^ 2 - 1) * pellY a m * pellY a n ∧
    pellY a (m + n) = pellX a m * pellY a n + pellY a m * pellX a n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rcases ih with ⟨ihX, ihY⟩
    constructor
    · simp only [Nat.add_succ, pellX_succ, pellY_succ, ihX, ihY]; ring
    · simp only [Nat.add_succ, pellX_succ, pellY_succ, ihX, ihY]; ring

theorem pellX_add (a : R) (m n : ℕ) :
    pellX a (m + n) = pellX a m * pellX a n + (a ^ 2 - 1) * pellY a m * pellY a n :=
  (pell_add_aux a m n).1

theorem pellY_add (a : R) (m n : ℕ) :
    pellY a (m + n) = pellX a m * pellY a n + pellY a m * pellX a n :=
  (pell_add_aux a m n).2

theorem pellX_sub (a : R) (m n : ℕ) :
    pellX a m = pellX a (m + n) * pellX a n - (a ^ 2 - 1) * pellY a (m + n) * pellY a n := by
  rw [pellX_add, pellY_add]
  linear_combination -pellX a m * pell_eq a n

theorem pellY_sub (a : R) (m n : ℕ) :
    pellY a m = pellY a (m + n) * pellX a n - pellX a (m + n) * pellY a n := by
  rw [pellX_add, pellY_add]
  linear_combination -pellY a m * pell_eq a n

theorem pellX_two_mul (a : R) (m : ℕ) :
    pellX a (2 * m) = 2 * pellX a m ^ 2 - 1 := by
  rw [two_mul, pellX_add]
  linear_combination -pell_eq a m

theorem pellY_two_mul (a : R) (m : ℕ) :
    pellY a (2 * m) = 2 * pellX a m * pellY a m := by
  rw [two_mul, pellY_add]; ring

theorem pellY_dvd_pellY_mul (a : R) (m q : ℕ) : pellY a m ∣ pellY a (m * q) := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.mul_succ, pellY_add]
    obtain ⟨c, hc⟩ := ih
    exact ⟨pellX a (m * q) + c * pellX a m, by rw [hc]; ring⟩

private lemma pell_mul_mod_aux (a : R) (m q : ℕ) :
    (∃ B : R, pellX a (m * q) = pellX a m ^ q + B * pellY a m ^ 2) ∧
    (∃ C : R, pellY a (m * q) = (q : R) * pellX a m ^ (q - 1) * pellY a m + C * pellY a m ^ 3) := by
  induction q with
  | zero => exact ⟨⟨0, by simp⟩, ⟨0, by simp⟩⟩
  | succ q ih =>
    rcases ih with ⟨⟨B, hB⟩, ⟨C, hC⟩⟩
    obtain ⟨d, hd⟩ := pellY_dvd_pellY_mul a m q
    constructor
    · refine ⟨B * pellX a m + (a ^ 2 - 1) * d, ?_⟩
      rw [Nat.mul_succ, pellX_add, hB, hd]
      ring
    · refine ⟨B + C * pellX a m, ?_⟩
      rw [Nat.mul_succ, pellY_add, hB, hC]
      cases q with
      | zero => simp; ring
      | succ k =>
        have hpow : pellX a m ^ k * pellX a m = pellX a m ^ (k + 1) := (pow_succ _ _).symm
        simp only [Nat.succ_sub_one]
        push_cast
        linear_combination ((k : R) + 1) * pellY a m * hpow

/-- Multiple-index congruence for `pellY`:
`pellY a (m * q) ≡ q * pellX a m ^ (q - 1) * pellY a m (mod pellY a m ^ 3)`. -/
theorem pellY_mul_mod_cube (a : R) (m q : ℕ) :
    ∃ C : R, pellY a (m * q) = (q : R) * pellX a m ^ (q - 1) * pellY a m + C * pellY a m ^ 3 :=
  (pell_mul_mod_aux a m q).2

/-- Odd-multiple congruence for `pellY`:
`pellY a (m * (2 * r + 1)) ≡ (2 * r + 1) * pellY a m (mod pellY a m ^ 3)`. -/
theorem pellY_mul_odd_mod_cube (a : R) (m r : ℕ) :
    ∃ C : R,
      pellY a (m * (2 * r + 1)) = ((2 * r + 1 : ℕ) : R) * pellY a m + C * pellY a m ^ 3 := by
  have hsq : ∃ D : R, pellX a m ^ (2 * r) = 1 + D * pellY a m ^ 2 := by
    have h1 : pellX a m ^ 2 = 1 + (a ^ 2 - 1) * pellY a m ^ 2 := by
      linear_combination pell_eq a m
    rw [pow_mul, h1]
    induction r with
    | zero => exact ⟨0, by simp⟩
    | succ k ih =>
      obtain ⟨D, hD⟩ := ih
      refine ⟨D + (a ^ 2 - 1) + D * (a ^ 2 - 1) * pellY a m ^ 2, ?_⟩
      rw [pow_succ, hD]; ring
  obtain ⟨C, hC⟩ := pellY_mul_mod_cube a m (2 * r + 1)
  obtain ⟨D, hD⟩ := hsq
  refine ⟨C + ((2 * r + 1 : ℕ) : R) * D, ?_⟩
  rw [hC, Nat.add_sub_cancel, hD]
  ring

theorem map_pellX {S : Type*} [CommRing S] (f : R →+* S) (a : R) (k : ℕ) :
    f (pellX a k) = pellX (f a) k := by
  have h : f (pellX a k) = pellX (f a) k ∧ f (pellY a k) = pellY (f a) k := by
    induction k with
    | zero => simp
    | succ k ih =>
      rcases ih with ⟨ihX, ihY⟩
      constructor <;> simp [map_add, map_mul, map_sub, map_pow, ihX, ihY]
  exact h.1

theorem map_pellY {S : Type*} [CommRing S] (f : R →+* S) (a : R) (k : ℕ) :
    f (pellY a k) = pellY (f a) k := by
  have h : f (pellX a k) = pellX (f a) k ∧ f (pellY a k) = pellY (f a) k := by
    induction k with
    | zero => simp
    | succ k ih =>
      rcases ih with ⟨ihX, ihY⟩
      constructor <;> simp [map_add, map_mul, map_sub, map_pow, ihX, ihY]
  exact h.2

@[simp] theorem pellX_one_arg (k : ℕ) : pellX (1 : R) k = 1 := by
  have h : pellX (1 : R) k = 1 ∧ pellY (1 : R) k = k := by
    induction k with
    | zero => simp
    | succ k ih =>
      rcases ih with ⟨ihX, ihY⟩
      constructor
      · simp [ihX, ihY]
      · simp [ihX, ihY]; ring
  exact h.1

@[simp] theorem pellY_one_arg (k : ℕ) : pellY (1 : R) k = k := by
  have h : pellX (1 : R) k = 1 ∧ pellY (1 : R) k = k := by
    induction k with
    | zero => simp
    | succ k ih =>
      rcases ih with ⟨ihX, ihY⟩
      constructor
      · simp [ihX, ihY]
      · simp [ihX, ihY]; ring
  exact h.2

theorem pellY_zero_four_mul_add_one (t : ℕ) : pellY (0 : R) (4 * t + 1) = 1 := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hstep : pellY (0 : R) (4 * (t + 1) + 1) = pellY (0 : R) (4 * t + 1) := by
      have h1 : 4 * (t + 1) + 1 = (4 * t + 1) + 4 := by omega
      rw [h1, pellY_add]
      have hX4 : pellX (0 : R) 4 = 1 := by
        simp [pellX_succ, pellY_succ]
      have hY4 : pellY (0 : R) 4 = 0 := by
        simp [pellX_succ, pellY_succ]
      rw [hX4, hY4]; ring
    rw [hstep, ih]

private lemma pell_congr_aux {M a b : R} (h : M ∣ a - b) (k : ℕ) :
    M ∣ pellX a k - pellX b k ∧ M ∣ pellY a k - pellY b k := by
  obtain ⟨d, hd⟩ := h
  induction k with
  | zero => exact ⟨⟨0, by simp⟩, ⟨0, by simp⟩⟩
  | succ k ih =>
    rcases ih with ⟨⟨cX, hcX⟩, ⟨cY, hcY⟩⟩
    constructor
    · refine ⟨d * pellX a k + b * cX + d * (a + b) * pellY a k + (b ^ 2 - 1) * cY, ?_⟩
      simp only [pellX_succ]
      linear_combination pellX a k * hd + b * hcX + (a + b) * pellY a k * hd + (b ^ 2 - 1) * hcY
    · refine ⟨cX + d * pellY a k + b * cY, ?_⟩
      simp only [pellY_succ]
      linear_combination hcX + pellY a k * hd + b * hcY

theorem pellX_sub_dvd_of_dvd {M a b : R} (h : M ∣ a - b) (k : ℕ) :
    M ∣ pellX a k - pellX b k :=
  (pell_congr_aux h k).1

theorem pellY_sub_dvd_of_dvd {M a b : R} (h : M ∣ a - b) (k : ℕ) :
    M ∣ pellY a k - pellY b k :=
  (pell_congr_aux h k).2

/-- Matiyasevich step-down congruence modulo `pellX a L`: for any `L ≥ 1` and `k : ℕ`, there exist
`r ≤ L` and a sign `s ∈ {±1}` such that `L ∣ k - r` or `L ∣ k + r` in `ℤ` and
`pellX a L ∣ pellY a k - s * pellY a r`. -/
theorem pellY_stepDown_mod_pellX (a : R) {L : ℕ} (hL : 0 < L) (k : ℕ) :
    ∃ (r : ℕ) (s : ℤ), r ≤ L ∧ s ^ 2 = 1 ∧
      ((L : ℤ) ∣ (k : ℤ) - r ∨ (L : ℤ) ∣ (k : ℤ) + r) ∧
      pellX a L ∣ pellY a k - (s : R) * pellY a r := by
  have hshift : ∀ t r' : ℕ,
      pellX a L ∣ pellY a (2 * L * t + r') - ((-1 : ℤ) ^ t : R) * pellY a r' := by
    intro t r'
    induction t with
    | zero => simp
    | succ t ih =>
      obtain ⟨c, hc⟩ := ih
      have hidx : 2 * L * (t + 1) + r' = (2 * L * t + r') + 2 * L := by ring
      rw [hidx, pellY_add, pellX_two_mul, pellY_two_mul]
      refine ⟨2 * pellX a L * pellY a (2 * L * t + r') +
        2 * pellY a L * pellX a (2 * L * t + r') - c, ?_⟩
      push_cast [pow_succ]
      linear_combination -hc
  have hreflect : ∀ r : ℕ, r ≤ 2 * L →
      pellX a L ∣ pellY a (2 * L - r) - pellY a r := by
    intro r hr
    have hadd : (2 * L - r) + r = 2 * L := Nat.sub_add_cancel hr
    have hsub := pellY_sub a (2 * L - r) r
    rw [hadd, pellX_two_mul, pellY_two_mul] at hsub
    refine ⟨2 * pellY a L * pellX a r - 2 * pellX a L * pellY a r, ?_⟩
    linear_combination hsub
  have h2L : 0 < 2 * L := by omega
  let t : ℕ := k / (2 * L)
  let r' : ℕ := k % (2 * L)
  have hk_eq : 2 * L * t + r' = k := Nat.div_add_mod k (2 * L)
  have hk_int : (2 : ℤ) * (L : ℤ) * (t : ℤ) + (r' : ℤ) = (k : ℤ) := by
    exact_mod_cast hk_eq
  have hr'_lt : r' < 2 * L := Nat.mod_lt k h2L
  by_cases hr'le : r' ≤ L
  · refine ⟨r', (-1 : ℤ) ^ t, hr'le, ?_, Or.inl ⟨2 * (t : ℤ), by linarith⟩, ?_⟩
    · rw [← pow_mul, mul_comm, pow_mul]; simp
    · simpa [hk_eq] using hshift t r'
  · let r : ℕ := 2 * L - r'
    have hr_le : r ≤ L := by omega
    have hr'_eq : 2 * L - r = r' := by omega
    have hr_int : (r : ℤ) + (r' : ℤ) = 2 * (L : ℤ) := by omega
    refine ⟨r, (-1 : ℤ) ^ t, hr_le, ?_, Or.inr ⟨2 * ((t : ℤ) + 1), by linarith⟩, ?_⟩
    · rw [← pow_mul, mul_comm, pow_mul]; simp
    · have h1 := hshift t r'
      rw [hk_eq] at h1
      have h2 := hreflect r (by omega)
      rw [hr'_eq] at h2
      obtain ⟨c₁, hc₁⟩ := h1
      obtain ⟨c₂, hc₂⟩ := h2
      refine ⟨c₁ + ((-1 : ℤ) ^ t : R) * c₂, ?_⟩
      push_cast at hc₁ ⊢
      linear_combination hc₁ + (-1 : R) ^ t * hc₂

end Algebraic

end H10NumberFields.R3C.Shl
