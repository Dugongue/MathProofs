import Mathlib.Tactic

/-- At most two leftover places in each of two regular cyclic blocks. -/
theorem onePairNormalRankCount (d₁ d₂ k slots : ℕ)
    (hs : k ≤ 3 * slots)
    (h : 11 ≤ d₁ + d₂ + k) :
    3 ≤ d₁ / 3 + d₂ / 3 + slots := by
  omega

/-- The exceptional signed-unit integral lift for the Smith ratio two. -/
theorem onePairSignedLift (r s b e : ℤ) :
    r * s + 2 * (r * b) * (-(s * e)) = r * s * (1 - 2 * b * e) := by
  ring

/-- Number of regular chain places still needed after using singular blocks. -/
theorem onePairNineSlots (n k s : ℕ) (hs : k ≤ 3 * s) (hn : 9 ≤ n+k) :
    3 * (3-s) ≤ n := by
  omega

/-- The valuation test used to recover integrality after rational coordinate changes. -/
theorem onePairValuationGuard (v H N : ℤ) (hH : 0 ≤ H) (hN : H < N)
    (hpower : -H ≤ N * v) : 0 ≤ v := by
  by_contra h
  have hv : 0 ≤ -1 - v := by omega
  have hn : 0 ≤ N := by omega
  nlinarith [mul_nonneg hn hv]
