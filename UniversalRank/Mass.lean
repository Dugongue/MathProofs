import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith

theorem exactLevelMass (m t : ℕ → ℝ)
    (budget : t 0 ≤ 2 * m 0) (nonneg : ∀ j, 0 ≤ t j)
    (remaining : ∀ j, t (j+1) = t j - m j)
    (split : ∀ j, m j ≤ 2 * m (j+1)) :
    ∀ j, t j = 2 * m j ∧ m j = 2 * m (j+1) := by
  have bound (j : ℕ) : 2 * m j ≤ t j := by
    by_contra! h
    let d := 2 * m j - t j
    have hd : 0 < d := sub_pos.mpr h
    have gap (k : ℕ) : d ≤ 2 * m (j+k) - t (j+k) := by
      induction k with
      | zero => exact le_rfl
      | succ k ih =>
        rw [← Nat.add_assoc, remaining]
        linarith [split (j+k)]
    have dec (k : ℕ) : t (j+k) + (k : ℝ) * (d/2) ≤ t j := by
      induction k with
      | zero => simp
      | succ k ih =>
        rw [← Nat.add_assoc, remaining, Nat.cast_succ]
        linarith [gap k, nonneg (j+k)]
    obtain ⟨k, hk⟩ := exists_nat_gt (t j / (d/2))
    have aux := (div_lt_iff₀ (half_pos hd)).mp hk
    linarith [dec k, nonneg (j+k)]
  have eq (j : ℕ) : t j = 2 * m j := by
    induction j with
    | zero => exact le_antisymm budget (bound 0)
    | succ j ih => linarith [remaining j, split j, bound (j+1)]
  exact fun j => ⟨eq j, by linarith [eq j, eq (j+1), remaining j]⟩

#print axioms exactLevelMass
