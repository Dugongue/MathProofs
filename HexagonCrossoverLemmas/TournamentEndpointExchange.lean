import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic.Linarith

namespace TournamentEndpointExchange

/-- Opposite reversals at two minimum-cost orientations force a one-unit
exchange at the path endpoints. The direction cost cancels between the moves. -/
theorem opposite_reversals
    (dS dT : ℤ → ℚ) (hs : StrictMono dS) (ht : StrictMono dT)
    (x x' y y' : ℤ) (c : ℚ)
    (hx : x' + 1 ≤ x) (hy : y + 1 ≤ y')
    (hO : 0 ≤ dT (y + 1) - dS x + c)
    (hP : 0 ≤ dS (x' + 1) - dT y' - c) :
    x = x' + 1 ∧ y' = y + 1 ∧
      dT (y + 1) - dS x + c = 0 ∧ dS (x' + 1) - dT y' - c = 0 := by
  have hx' : dS (x' + 1) ≤ dS x := hs.monotone hx
  have hy' : dT (y + 1) ≤ dT y' := ht.monotone hy
  have hs' : dS x = dS (x' + 1) := by linarith
  have ht' : dT y' = dT (y + 1) := by linarith
  exact ⟨hs.injective hs', ht.injective ht', by linarith, by linarith⟩

end TournamentEndpointExchange
