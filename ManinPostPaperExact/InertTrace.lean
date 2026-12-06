import CubicPointCount
import SignedCMTrace

open ManinFormalNext.TwistTrace
open ManinWave5.CubicPointCount

namespace ManinCM

/-- For a prime inert in the Eisenstein integers, the cubic equation has
exactly p affine points and one point at infinity. -/
theorem inert_cubic_projective_count {p : ℕ} [Fact p.Prime] (hp3 : p % 3 = 2)
    (D : ZMod p) : projectiveCount (0 : ZMod p) D = (p : ℤ) + 1 := by
  have h := congrArg (fun n : ℕ => (n : ℤ)) (cubic_point_count hp3 D)
  simpa [projectiveCount, Fintype.card_option] using h

/-- The point-count trace at an inert prime vanishes. -/
theorem inert_cubic_point_trace {p : ℕ} [Fact p.Prime] (hp3 : p % 3 = 2)
    (D : ZMod p) : pointTrace (0 : ZMod p) D = 0 := by
  rw [pointTrace, ZMod.card, inert_cubic_projective_count hp3, sub_self]

/-- The inert-prime count on Mathlib's elliptic curve point type.
The hypothesis includes both signed constants at every inert good prime. -/
theorem inert_cubic_card_mathlib {p : ℕ} [Fact p.Prime] (hp : 5 ≤ p)
    (hp3 : p % 3 = 2) (D : ZMod p) (hD : D ≠ 0) :
    (Nat.card (shortModel 0 D).toAffine.Point : ℤ) = (p : ℤ) + 1 := by
  have : (shortModel 0 D).IsElliptic := signed_short_smooth hp hD
  rw [short_model_card_matches_mathlib, inert_cubic_projective_count hp3]

end ManinCM
