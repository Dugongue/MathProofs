import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Ring

/-!
# Sharp deadlines for signed Manin clocks

The base-four countdown in ManinClock.clockRecurrence has a natural coordinate
3x + 1. We use the set A003159 from the Open Math proof of Velin Yanev's
OEIS A286044 identity (kolinhuang0427/open-math-results, targets/oeis-A286044,
revision 313fcff443d5470f67193aefae7e4f8baecf1ca0). Its positive elements are
the numbers with even 2-adic valuation. Here we allow both signs.
The argument below proves the clock statements independently.
-/

namespace ManinClock

def Vile (z : ℤ) : Prop := ∃ k : ℕ, ∃ q : ℤ, z = 4 ^ k * (2 * q + 1)

def Block (c : ℕ → ℤ) (n : ℕ) : Prop := ∀ i, i < n → c i = 4 * c (i+1) + 1

theorem blockCode {c : ℕ → ℤ} {n : ℕ} (h : Block c n) :
    3 * c 0 + 1 = 4 ^ n * (3 * c n + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have prev := ih (fun i hi => h i (by omega))
    rw [h n (by omega)] at prev
    rw [prev, pow_succ]
    ring

/-- A divisibility certificate constructs an entire prescribed unmarked block. -/
theorem blockExists (x : ℤ) (n : ℕ) :
    (∃ c : ℕ → ℤ, c 0 = x ∧ Block c n) ↔ (4 : ℤ) ^ n ∣ 3 * x + 1 := by
  constructor
  · rintro ⟨c, rfl, h⟩
    exact ⟨3 * c n + 1, blockCode h⟩
  induction n generalizing x with
  | zero => exact fun _ => ⟨fun _ => x, rfl, fun i hi => by omega⟩
  | succ n ih =>
    rintro ⟨q, hq⟩
    rw [pow_succ', mul_assoc] at hq
    have hx : x = 4 * (x / 4) + 1 := by omega
    obtain ⟨c, hc, hb⟩ := ih (x / 4) ⟨q, by omega⟩
    let f : ℕ → ℤ := fun | 0 => x | i+1 => c i
    refine ⟨f, rfl, ?_⟩
    intro i hi
    cases i with
    | zero =>
      change x = 4 * c 0 + 1
      rw [hc]
      exact hx
    | succ i => exact hb i (by omega)

/-- The exact deadline criterion, including traces that start already marked. -/
theorem forcedBy (x : ℤ) (n : ℕ) :
    (∀ (mark : ℕ → Prop) (c : ℕ → ℤ), c 0 = x →
      (∀ i, ¬ mark i → ¬ mark (i+1) → c i = 4 * c (i+1) + 1) →
      ∃ j, j ≤ n ∧ mark j) ↔ ¬ (4 : ℤ) ^ n ∣ 3 * x + 1 := by
  constructor
  · intro force hd
    obtain ⟨c, hc, hb⟩ := (blockExists x n).mpr hd
    obtain ⟨j, hj, hm⟩ := force (fun i => n < i) c hc
      (fun i _ h => hb i (by omega))
    exact (Nat.not_lt.mpr hj) hm
  · intro hd mark c hc step
    by_contra miss
    apply hd
    refine (blockExists x n).mp ⟨c, hc, ?_⟩
    intro i hi
    exact step i (fun hm => miss ⟨i, by omega, hm⟩)
      (fun hm => miss ⟨i+1, hi, hm⟩)

/-- The even-valuation phase of the initial code is equivalent to reaching
an even counter. An even counter has no legal outgoing countdown step. -/
theorem vileIffEvenTerminal (x : ℤ) :
    Vile (3 * x + 1) ↔
      ∃ (n : ℕ) (c : ℕ → ℤ), c 0 = x ∧ Block c n ∧ 2 ∣ c n := by
  constructor
  · rintro ⟨n, q, hq⟩
    obtain ⟨c, hc, hb⟩ := (blockExists x n).mpr ⟨2 * q + 1, hq⟩
    have eq := blockCode hb
    rw [hc, hq] at eq
    have h : 2 * q + 1 = 3 * c n + 1 :=
      mul_left_cancel₀ (pow_ne_zero n (by decide : (4 : ℤ) ≠ 0)) eq
    exact ⟨n, c, hc, hb, by omega⟩
  · rintro ⟨n, c, rfl, hb, q, hq⟩
    refine ⟨n, 3 * q, ?_⟩
    rw [blockCode hb, hq]
    ring

end ManinClock
