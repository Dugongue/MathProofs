namespace ScalarEndomorphismReduction

/-- In a triangular extension the old input vertex is detected by an
evaluation rank threshold. The new quotient contributes positive rank
at every point outside the old input. -/
theorem threshold_preimage {X Z : Type} [Zero Z]
    (oldRank : X → Nat) (extraRank : Z → Nat)
    (rank : X → Z → Nat) (y : Nat)
    (bound : ∀ x, oldRank x ≤ y)
    (atZero : ∀ x, rank x 0 = oldRank x)
    (outside : ∀ x z, z ≠ 0 → rank x z = y + extraRank z)
    (positive : ∀ z, z ≠ 0 → 0 < extraRank z) (x : X) (z : Z) :
    rank x z ≤ y ↔ z = 0 := by
  constructor
  · intro h
    by_cases hz : z = 0
    · exact hz
    · rw [outside x z hz] at h
      have hp := positive z hz
      omega
  · rintro rfl
    rw [atZero]
    exact bound x

end ScalarEndomorphismReduction
