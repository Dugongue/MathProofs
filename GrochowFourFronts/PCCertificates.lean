import Mathlib.Tactic.NoncommRing

/-- The marked congruence defect and the inverse defect yield the linear commutator. -/
theorem grochow_marker_commutator_certificate {R : Type*} [Ring R]
    (B BInv XT YT X L : R) (hB : BInv * B = 1) :
    L * X - X * L =
      BInv * YT * (XT * B * L * X - (XT * B * X) * L) -
      BInv * (YT * XT - 1) * B * (L * X - X * L) := by
  calc
    L * X - X * L = (BInv * B) * (L * X - X * L) := by rw [hB, one_mul]
    _ = _ := by noncomm_ring

/-- The base congruence and inverse defects yield the linear adjoint equation. -/
theorem grochow_marked_adjoint_certificate {R : Type*} [Ring R]
    (B C XT X Y : R) :
    XT * B - C * Y = (XT * B * X - C) * Y - XT * B * (X * Y - 1) := by
  noncomm_ring

/-- The same identity applies to rectangular arrow equations in the ambient block ring. -/
theorem grochow_reverse_transport_certificate {R : Type*} [Ring R]
    (A B Xs Xt Ys Yt : R) :
    A * Ys - Yt * B =
      Yt * (Xt * A - B * Xs) * Ys - (Yt * Xt - 1) * A * Ys +
      Yt * B * (Xs * Ys - 1) := by
  noncomm_ring
