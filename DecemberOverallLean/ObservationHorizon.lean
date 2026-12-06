import Mathlib.Tactic

namespace ObservationHorizon

theorem height_at_most_time (height : ℕ → ℕ) (start : height 0 = 0)
    (step : ∀ k, height (k + 1) ≤ height k + 1) (k : ℕ) :
    height k ≤ k := by
  induction k with
  | zero => exact start.le
  | succ k ih =>
    have hk := step k
    omega

theorem return_height_at_most_remaining (height : ℕ → ℕ) (n : ℕ)
    (finish : height n = 0) (step : ∀ k < n, height k ≤ height (k + 1) + 1)
    (j : ℕ) (hj : j ≤ n) : height j ≤ n - j := by
  have bound : ∀ k ≤ n, height (n - k) ≤ k := by
    intro k
    induction k with
    | zero => intro _; simpa using finish.le
    | succ k ih =>
      intro hk
      have hprevious := ih (by omega)
      have hstep := step (n - (k + 1)) (by omega)
      have he : n - (k + 1) + 1 = n - k := by omega
      rw [he] at hstep
      omega
  have h := bound (n - j) (by omega)
  have he : n - (n - j) = j := by omega
  rwa [he] at h

theorem first_possible_return_with_mark (height : ℕ → ℕ) (n m j : ℕ)
    (start : height 0 = 0) (finish : height n = 0)
    (up : ∀ k, height (k + 1) ≤ height k + 1)
    (down : ∀ k < n, height k ≤ height (k + 1) + 1)
    (location : j < n) (before : height j = m) (after : height (j + 1) = m) :
    2 * m + 1 ≤ n ∧ (n = 2 * m + 1 → j = m) := by
  have hbefore := height_at_most_time height start up j
  have hafter := return_height_at_most_remaining height n finish down (j + 1) (by omega)
  rw [before] at hbefore
  rw [after] at hafter
  omega

#print axioms height_at_most_time
#print axioms return_height_at_most_remaining
#print axioms first_possible_return_with_mark

end ObservationHorizon

