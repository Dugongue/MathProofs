import Mathlib.Tactic.NoncommRing

/-- A square-zero shear gives an affine line of conjugate operators. The
difference is square-zero if the next return product also vanishes. -/
theorem nilpotent_shear_line {R : Type*} [Ring R] (A N : R)
    (hNN : N * N = 0) (hNAN : N * A * N = 0)
    (hNAAN : N * A ^ 2 * N = 0) :
    (N * A - A * N) ^ 2 = 0 ∧
      ∀ m : ℕ, (A + N * A - A * N) ^ m = (1 + N) * A ^ m * (1 - N) := by
  have hleft : (1 - N) * (1 + N) = 1 := by
    calc
      (1 - N) * (1 + N) = 1 - N * N := by noncomm_ring
      _ = 1 := by simp [hNN]
  have hright : (1 + N) * (1 - N) = 1 := by
    calc
      (1 + N) * (1 - N) = 1 - N * N := by noncomm_ring
      _ = 1 := by simp [hNN]
  have hconj : A + N * A - A * N = (1 + N) * A * (1 - N) := by
    calc
      A + N * A - A * N = (1 + N) * A * (1 - N) + N * A * N := by
        noncomm_ring
      _ = _ := by simp [hNAN]
  constructor
  · calc
      (N * A - A * N) ^ 2 =
          (N * A * N) * A - N * A ^ 2 * N - A * (N * N) * A +
            A * (N * A * N) := by noncomm_ring
      _ = 0 := by simp [hNN, hNAN, hNAAN]
  · intro m
    induction m with
    | zero => simpa using hright.symm
    | succ m ih =>
      calc
        (A + N * A - A * N) ^ (m + 1) =
            ((1 + N) * A ^ m * (1 - N)) * ((1 + N) * A * (1 - N)) := by
          rw [pow_succ, ih, hconj]
        _ = (1 + N) * (A ^ m * ((1 - N) * (1 + N)) * A) * (1 - N) := by
          simp only [mul_assoc]
        _ = (1 + N) * A ^ (m + 1) * (1 - N) := by simp [hleft, pow_succ]
