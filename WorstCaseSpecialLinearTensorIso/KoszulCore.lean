import Mathlib.Algebra.BigOperators.Intervals

open scoped BigOperators

namespace SmallKoszul

def antiDiagonal {R : Type*} [AddCommMonoid R] (H : ℕ → ℕ → R) (x n : ℕ) : R :=
  ∑ j ∈ Finset.range n, H (x + j) (x + (n - 1 - j))

theorem antiDiagonal_outer {R : Type*} [AddCommMonoid R] (H : ℕ → ℕ → R)
    (x n : ℕ) :
    antiDiagonal H x (n + 2) =
      H x (x + n + 1) + antiDiagonal H (x + 1) n + H (x + n + 1) x := by
  unfold antiDiagonal
  rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have h : (∑ j ∈ Finset.range n, H (x + (j + 1)) (x + (n + 2 - 1 - (j + 1)))) =
      ∑ j ∈ Finset.range n, H (x + 1 + j) (x + 1 + (n - 1 - j)) := by
    apply Finset.sum_congr rfl
    intro j hj
    have hjn : j < n := Finset.mem_range.mp hj
    congr 1 <;> omega
  rw [h]
  have htop : n + 2 - 1 - (n + 1) = 0 := by omega
  have hbot : n + 2 - 1 - 0 = n + 1 := by omega
  simp only [htop, hbot, Nat.add_zero, Nat.add_assoc] <;> ac_rfl

theorem symmetric_interval_zero {R : Type*} [AddCommGroup R]
    (H : ℕ → ℕ → R) (s : ℕ) (hsymm : ∀ i j, H i j = H j i)
    (hdouble : ∀ x : R, x + x = 0 → x = 0)
    (hzero : ∀ i n, 0 < n → i + n ≤ s → antiDiagonal H i n = 0) :
    ∀ i j, i < s → j < s → H i j = 0 := by
  suffices upper : ∀ i j, i ≤ j → j < s → H i j = 0 by
    intro i j hi hj
    by_cases hij : i ≤ j
    · exact upper i j hij hj
    · rw [hsymm i j]
      exact upper j i (by omega) hi
  intro i j hij hj
  by_cases heq : i = j
  · subst j
    have hd := hzero i 1 (by omega) (by omega)
    simpa [antiDiagonal] using hd
  · let n := j - i - 1
    have hidx : i + n + 1 = j := by dsimp [n]; omega
    have ho := antiDiagonal_outer H i n
    have hz := hzero i (n + 2) (by omega) (by omega)
    have hn : antiDiagonal H (i + 1) n = 0 := by
      by_cases h0 : n = 0
      · simp [antiDiagonal, h0]
      · exact hzero (i + 1) n (by omega) (by omega)
    rw [hz, hidx, hn, add_zero, hsymm j i] at ho
    exact hdouble _ ho.symm

theorem shift_zero {R : Type*} [Zero R] (X : ℕ → ℕ → R) (m : ℕ)
    (hlast : ∀ j, X m j = 0) (hfirst : ∀ i, i < m → X i 0 = 0)
    (hshift : ∀ i j, i < m → X i (j + 1) = X (i + 1) j) :
    ∀ j i, i ≤ m → X i j = 0 := by
  intro j
  induction j with
  | zero =>
      intro i hi
      by_cases ht : i = m
      · simpa [ht] using hlast 0
      · exact hfirst i (by omega)
  | succ j ih =>
      intro i hi
      by_cases ht : i = m
      · simpa [ht] using hlast (j + 1)
      · rw [hshift i j (by omega)]
        exact ih (i + 1) (by omega)

end SmallKoszul
