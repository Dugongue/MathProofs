import Mathlib.Data.Fintype.Fin
import Mathlib.Tactic.Ring

namespace RankTwoChromaticCertificate

private def pairing {R : Type*} [CommRing R] (u v : R × R) : R :=
  u.1 * v.1 + u.2 * v.2

private def det2 {R : Type*} [CommRing R] (u v : R × R) : R :=
  u.1 * v.2 - u.2 * v.1

/-- Two unit pairings and one zero pairing force the edge determinant to be a unit. -/
theorem edge_det_unit {R : Type*} [CommRing R] (p q c d : R × R)
    (hpc : pairing p c = 1) (hqc : pairing q c = 0) (hqd : pairing q d = 1) :
    det2 p q * det2 c d = 1 := by
  calc
    _ = pairing p c * pairing q d - pairing p d * pairing q c := by
      unfold det2 pairing
      ring
    _ = 1 := by rw [hpc, hqc, hqd]; simp

/-- The anchored three-by-three determinant recovers an unpinned entry. -/
theorem anchored_entry {R : Type*} [CommRing R] (a b c d x : R)
    (h : x - a * c - b * d = 0) : x = a * c + b * d := by
  calc
    x = (x - a * c - b * d) + (a * c + b * d) := by ring
    _ = a * c + b * d := by rw [h, zero_add]

private def prismEnds : List (Nat × Nat) :=
  [(0, 1), (0, 2), (1, 2), (3, 4), (3, 5), (4, 5), (0, 3), (1, 4), (2, 5)]

private def subdivisionEdges : List (Nat × Nat) :=
  prismEnds.zipIdx.flatMap fun ((u, v), i) =>
    let k := 6 + 4 * i
    [(u, k), (k, k + 1), (k + 1, k + 2), (k + 2, k + 3), (k + 3, v)]

private def neighbors (v : Nat) : List Nat :=
  subdivisionEdges.filterMap fun (u, w) =>
    if u == v then some w else if w == v then some u else none

private def walks : Nat → Nat → List Nat
  | 0, v => [v]
  | n + 1, v => v :: (neighbors v).flatMap (walks n)

private def color (v : Nat) : Nat :=
  [0, 1, 0, 2, 3, 3,
   1, 4, 2, 0, 2, 4, 1, 3, 3, 2, 5, 4,
   3, 1, 0, 2, 4, 1, 0, 2, 4, 0, 5, 1,
   3, 4, 1, 0, 4, 2, 0, 1, 2, 1, 5, 4][v]!

set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
/-- An explicit six-coloring of the cube of the five-subdivision of the triangular prism. -/
theorem prism_six_colors : ∀ v : Fin 42, color v.val < 6 ∧
    (walks 3 v.val).all (fun w => w == v.val || !(color w == color v.val)) = true := by
  decide

end RankTwoChromaticCertificate

#print axioms RankTwoChromaticCertificate.edge_det_unit
#print axioms RankTwoChromaticCertificate.anchored_entry
#print axioms RankTwoChromaticCertificate.prism_six_colors
