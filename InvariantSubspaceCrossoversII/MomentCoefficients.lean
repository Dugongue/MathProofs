import Mathlib.Tactic.Ring

/-- Collect the fourth through seventh moment terms in the fourth Gram square. -/
theorem eighth_moment_collection {R : Type*} [CommRing R]
    (a E B6 H3 H31 H4 : R) :
    let r4 := E
    let r5 := 5 * (1 + 2 * a) * E
    let r6 := H3 - B6 + (30 + 72 * a + 30 * a ^ 2) * E
    let r7 := H31 + (6 + 7 * a) * H3 - (7 + 14 * a) * B6 +
      (140 + 504 * a + 362 * a ^ 2) * E
    H4 + 8 * r7 - (28 - 12 * a) * r6 + (56 - 72 * a + 16 * a ^ 2) * r5 -
        (70 - 180 * a + 122 * a ^ 2 - 12 * a ^ 3) * r4 =
      H4 + 8 * H31 + (20 + 68 * a) * H3 - (28 + 124 * a) * B6 +
        (490 + 2756 * a + 2158 * a ^ 2 + 532 * a ^ 3) * E := by
  dsimp only
  ring

/-- After the pair sixth-moment upper bound, the pair coefficient is positive. -/
theorem eighth_moment_pair_coefficient {R : Type*} [CommRing R] (a : R) :
    (490 + 2756 * a + 2158 * a ^ 2 + 532 * a ^ 3) -
        (28 + 124 * a) * (16 + 2 * a) =
      42 + 716 * a + 1910 * a ^ 2 + 532 * a ^ 3 := by
  ring
