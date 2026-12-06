import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.IntervalCases

namespace IsolatedMUBPhases

def Attainable (n t : ℕ) : Prop :=
  ∃ a b c d : ℕ, a + b + c + d = n ∧ (a + 3 * b + 9 * c + 19 * d) % 24 = t

def distance (t : ℕ) : ℕ := min t (24 - t)

def phaseFloor (n : ℕ) : ℕ := if n % 2 = 1 then 1 else if n = 2 then 2 else 0

theorem append {n m s t : ℕ} (h : Attainable n s) (k : Attainable m t) :
    Attainable (n + m) ((s + t) % 24) := by
  rcases h with ⟨a, b, c, d, hlen, hphase⟩
  rcases k with ⟨e, f, g, j, klen, kphase⟩
  refine ⟨a + e, b + f, c + g, d + j, by omega, ?_⟩
  have heq : (a + e) + 3 * (b + f) + 9 * (c + g) + 19 * (d + j) =
      (a + 3 * b + 9 * c + 19 * d) + (e + 3 * f + 9 * g + 19 * j) := by omega
  rw [heq, Nat.add_mod, hphase, kphase]

theorem zeroBlock (k : ℕ) : Attainable (4 * k) 0 := by
  refine ⟨2 * k, k, 0, k, by omega, ?_⟩
  omega

theorem minimumEven {n : ℕ} (hEven : n % 2 = 0) (hSize : 4 ≤ n) : Attainable n 0 := by
  by_cases h : n % 4 = 0
  · have hEq : 4 * (n / 4) = n := by omega
    exact hEq ▸ zeroBlock (n / 4)
  · have hEq : 4 * ((n - 6) / 4) + 6 = n := by omega
    have hSix : Attainable 6 0 := ⟨5, 0, 0, 1, by decide, by decide⟩
    exact hEq ▸ append (zeroBlock ((n - 6) / 4)) hSix

theorem minimumOdd {n : ℕ} (hOdd : n % 2 = 1) :
    ∃ t, Attainable n t ∧ distance t = 1 := by
  by_cases h : n % 4 = 1
  · have hEq : 4 * (n / 4) + 1 = n := by omega
    have hOne : Attainable 1 1 := ⟨1, 0, 0, 0, by decide, by decide⟩
    exact ⟨1, hEq ▸ append (zeroBlock (n / 4)) hOne, by decide⟩
  · have hEq : 4 * (n / 4) + 3 = n := by omega
    have hThree : Attainable 3 23 := ⟨1, 1, 0, 1, by decide, by decide⟩
    exact ⟨23, hEq ▸ append (zeroBlock (n / 4)) hThree, by decide⟩

theorem phaseFloor_exact (n : ℕ) (hpos : 0 < n) :
    (∃ t, Attainable n t ∧ distance t = phaseFloor n) ∧
      (∀ t, Attainable n t → phaseFloor n ≤ distance t) := by
  by_cases hOdd : n % 2 = 1
  · simp only [phaseFloor, hOdd, if_true]
    refine ⟨minimumOdd hOdd, ?_⟩
    intro t h
    rcases h with ⟨a, b, c, d, hlen, hphase⟩
    unfold distance
    omega
  · have hEven : n % 2 = 0 := by omega
    by_cases hTwo : n = 2
    · subst n
      simp only [phaseFloor, hOdd, if_false, if_true]
      refine ⟨⟨2, ⟨2, 0, 0, 0, by decide, by decide⟩, by decide⟩, ?_⟩
      intro t h
      rcases h with ⟨a, b, c, d, hlen, hphase⟩
      unfold distance
      have hb : b ≤ 2 := by omega
      have hc : c ≤ 2 := by omega
      have hd : d ≤ 2 := by omega
      interval_cases b <;> interval_cases c <;> interval_cases d <;> omega
    · simp only [phaseFloor, hOdd, hTwo, if_false]
      exact ⟨⟨0, minimumEven hEven (by omega), by decide⟩, fun _ _ => Nat.zero_le _⟩

#print axioms phaseFloor_exact

end IsolatedMUBPhases
