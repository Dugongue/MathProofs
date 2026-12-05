# Lean verification of 108 symbolic contradictions

Each theorem uses a sufficient subset of the premise, exchange and failed-rewrite clauses of one normalized case. The row predicate f represents one of the two colors. [Case interpretation](CasesQW.md)

```lean
import Lean

namespace CoverSymbolic

/-- Coordinate words and requested coordinate: ((0, 1), (0, 1, 2, 0), ()). -/
theorem shape_000 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 5))
    (h3 : (¬ f 5 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (0, 2), ()). -/
theorem shape_001 (f : Nat → Prop)
    (h0 : (¬ f 2))
    (h1 : (f 0))
    (h2 : (f 6))
    (h3 : (¬ f 6 ∨ ¬ f 0 ∨ f 2))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (0, 2, 1, 0), ()). -/
theorem shape_002 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 5))
    (h3 : (¬ f 5 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (0, 2, 3, 0), (0,)). -/
theorem shape_003 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 2))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 15))
    (h7 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 14))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (0, 2, 3, 0), (1,)). -/
theorem shape_004 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 2))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 15))
    (h7 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 14))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (0, 2, 3, 0), (2,)). -/
theorem shape_005 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 2))
    (h2 : (f 0))
    (h3 : (f 6))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 14))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (0, 2, 3, 0), (3,)). -/
theorem shape_006 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 2))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 15))
    (h7 : (¬ f 15 ∨ ¬ f 13 ∨ ¬ f 11 ∨ ¬ f 7 ∨ f 1 ∨ f 14))
    (h8 : (¬ f 15 ∨ ¬ f 8 ∨ f 10 ∨ f 12 ∨ f 14))
    (h9 : (¬ f 15 ∨ ¬ f 0 ∨ f 8 ∨ f 9 ∨ f 10 ∨ f 12))
    (h10 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 14))
    (h11 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 2 ∨ f 14))
    (h12 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    (h13 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h14 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (1, 0, 2, 1), ()). -/
theorem shape_007 (f : Nat → Prop)
    (h0 : (¬ f 4))
    (h1 : (f 0))
    (h2 : (f 6))
    (h3 : (¬ f 6 ∨ ¬ f 0 ∨ f 4))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (1, 2), ()). -/
theorem shape_008 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 5))
    (h3 : (¬ f 5 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (1, 2, 0, 1), ()). -/
theorem shape_009 (f : Nat → Prop)
    (h0 : (¬ f 4))
    (h1 : (f 0))
    (h2 : (f 6))
    (h3 : (¬ f 6 ∨ ¬ f 0 ∨ f 4))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (1, 2, 3, 1), (0,)). -/
theorem shape_010 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 5))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 5 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (1, 2, 3, 1), (1,)). -/
theorem shape_011 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 5))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 5 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (1, 2, 3, 1), (2,)). -/
theorem shape_012 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 5))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (1, 2, 3, 1), (3,)). -/
theorem shape_013 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 5))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 8 ∨ f 9 ∨ f 12 ∨ f 13))
    (h7 : (¬ f 15 ∨ ¬ f 0 ∨ f 8 ∨ f 9 ∨ f 10 ∨ f 12))
    (h8 : (¬ f 11 ∨ ¬ f 5 ∨ f 1 ∨ f 9 ∨ f 13))
    (h9 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    (h10 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h11 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 0), ()). -/
theorem shape_014 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 0, 3, 2), ()). -/
theorem shape_015 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 10))
    (h5 : (¬ f 11 ∨ ¬ f 10 ∨ ¬ f 8 ∨ ¬ f 2 ∨ f 1 ∨ f 14))
    (h6 : (¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h7 : (¬ f 10 ∨ ¬ f 0 ∨ f 2))
    (h8 : (¬ f 10 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 1), ()). -/
theorem shape_016 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 5))
    (h3 : (¬ f 5 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 1, 3, 2), ()). -/
theorem shape_017 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 9))
    (h3 : (¬ f 9 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3), (0,)). -/
theorem shape_018 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3), (1,)). -/
theorem shape_019 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3), (2,)). -/
theorem shape_020 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 4 ∨ f 5 ∨ f 6 ∨ f 7))
    (h6 : (¬ f 15 ∨ ¬ f 0 ∨ f 4 ∨ f 5 ∨ f 6 ∨ f 12))
    (h7 : (¬ f 13 ∨ ¬ f 3 ∨ f 1 ∨ f 5 ∨ f 7))
    (h8 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 4 ∨ f 13))
    (h9 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    (h10 : (¬ f 15 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3), (3,)). -/
theorem shape_021 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 13 ∨ ¬ f 5 ∨ f 7 ∨ f 9))
    (h6 : (¬ f 15 ∨ ¬ f 11 ∨ ¬ f 3 ∨ f 7 ∨ f 9))
    (h7 : (¬ f 15 ∨ ¬ f 8 ∨ f 9 ∨ f 10 ∨ f 11))
    (h8 : (¬ f 15 ∨ ¬ f 0 ∨ f 8 ∨ f 9 ∨ f 10 ∨ f 12))
    (h9 : (¬ f 13 ∨ ¬ f 3 ∨ f 1 ∨ f 5 ∨ f 7))
    (h10 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 8 ∨ f 13))
    (h11 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h12 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3, 0, 2), ()). -/
theorem shape_022 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 10))
    (h5 : (¬ f 11 ∨ ¬ f 10 ∨ ¬ f 8 ∨ ¬ f 2 ∨ f 1 ∨ f 14))
    (h6 : (¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h7 : (¬ f 10 ∨ ¬ f 0 ∨ f 2))
    (h8 : (¬ f 10 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3, 1, 2), ()). -/
theorem shape_023 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 9))
    (h3 : (¬ f 9 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3, 4, 2), (0,)). -/
theorem shape_024 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 15))
    (h6 : (f 27))
    (h7 : (¬ f 27 ∨ ¬ f 15 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 31))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3, 4, 2), (1,)). -/
theorem shape_025 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 15))
    (h6 : (f 27))
    (h7 : (¬ f 27 ∨ ¬ f 15 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 31))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3, 4, 2), (3,)). -/
theorem shape_026 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (f 27))
    (h6 : (¬ f 27 ∨ ¬ f 15 ∨ ¬ f 11 ∨ f 9 ∨ f 31))
    (h7 : (¬ f 27 ∨ ¬ f 8 ∨ f 9 ∨ f 11 ∨ f 25))
    (h8 : (¬ f 27 ∨ ¬ f 0 ∨ f 8 ∨ f 9 ∨ f 10 ∨ f 24))
    (h9 : (¬ f 25 ∨ ¬ f 13 ∨ ¬ f 11 ∨ ¬ f 9 ∨ f 1 ∨ f 31))
    (h10 : (¬ f 25 ∨ ¬ f 3 ∨ f 1 ∨ f 9 ∨ f 11))
    (h11 : (¬ f 27 ∨ ¬ f 24 ∨ ¬ f 0 ∨ f 8 ∨ f 25))
    (h12 : (¬ f 27 ∨ ¬ f 15 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 13 ∨ f 31))
    (h13 : (¬ f 27 ∨ ¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h14 : (¬ f 27 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h15 : (¬ f 27 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 25))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1), (2, 3, 4, 2), (4,)). -/
theorem shape_027 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 15))
    (h6 : (f 27))
    (h7 : (¬ f 29 ∨ ¬ f 27 ∨ ¬ f 25 ∨ f 9 ∨ f 31))
    (h8 : (¬ f 29 ∨ ¬ f 27 ∨ ¬ f 25 ∨ f 17 ∨ f 31))
    (h9 : (¬ f 27 ∨ ¬ f 25 ∨ ¬ f 19 ∨ ¬ f 11 ∨ f 1 ∨ f 31))
    (h10 : (¬ f 27 ∨ ¬ f 23 ∨ ¬ f 19 ∨ f 17 ∨ f 31))
    (h11 : (¬ f 27 ∨ ¬ f 16 ∨ f 17 ∨ f 19 ∨ f 25))
    (h12 : (¬ f 27 ∨ ¬ f 15 ∨ ¬ f 11 ∨ f 9 ∨ f 31))
    (h13 : (¬ f 27 ∨ ¬ f 8 ∨ f 9 ∨ f 11 ∨ f 25))
    (h14 : (¬ f 27 ∨ ¬ f 0 ∨ f 16 ∨ f 17 ∨ f 18 ∨ f 24))
    (h15 : (¬ f 25 ∨ ¬ f 15 ∨ f 13 ∨ f 29 ∨ f 31))
    (h16 : (¬ f 19 ∨ ¬ f 15 ∨ f 7 ∨ f 23 ∨ f 31))
    (h17 : (¬ f 15 ∨ ¬ f 13 ∨ ¬ f 5 ∨ f 7 ∨ f 29))
    (h18 : (¬ f 13 ∨ ¬ f 3 ∨ f 1 ∨ f 5 ∨ f 7))
    (h19 : (¬ f 27 ∨ ¬ f 24 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 25))
    (h20 : (¬ f 27 ∨ ¬ f 24 ∨ ¬ f 0 ∨ f 8 ∨ f 25))
    (h21 : (¬ f 27 ∨ ¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19))
    (h22 : (¬ f 27 ∨ ¬ f 17 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h23 : (¬ f 27 ∨ ¬ f 17 ∨ ¬ f 0 ∨ f 1 ∨ f 19))
    (h24 : (¬ f 27 ∨ ¬ f 17 ∨ ¬ f 0 ∨ f 1 ∨ f 25))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 1), ()). -/
theorem shape_028 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 5))
    (h3 : (¬ f 5 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 1, 3, 0), ()). -/
theorem shape_029 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 5))
    (h4 : (f 12))
    (h5 : (¬ f 12 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 2), ()). -/
theorem shape_030 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 3))
    (h3 : (¬ f 3 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 2, 3, 0), ()). -/
theorem shape_031 (f : Nat → Prop)
    (h0 : (¬ f 11))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 10))
    (h5 : (¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3), (0,)). -/
theorem shape_032 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3), (1,)). -/
theorem shape_033 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3), (2,)). -/
theorem shape_034 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3), (3,)). -/
theorem shape_035 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 14 ∨ ¬ f 6 ∨ f 7 ∨ f 10))
    (h7 : (¬ f 15 ∨ ¬ f 11 ∨ ¬ f 3 ∨ f 7 ∨ f 9))
    (h8 : (¬ f 15 ∨ ¬ f 8 ∨ f 9 ∨ f 10 ∨ f 11))
    (h9 : (¬ f 15 ∨ ¬ f 0 ∨ f 8 ∨ f 9 ∨ f 10 ∨ f 12))
    (h10 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 8 ∨ f 14))
    (h11 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h12 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3, 1, 0), ()). -/
theorem shape_036 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 12))
    (h6 : (f 15))
    (h7 : (¬ f 15 ∨ ¬ f 11 ∨ ¬ f 3 ∨ f 7 ∨ f 9))
    (h8 : (¬ f 15 ∨ ¬ f 8 ∨ f 9 ∨ f 11 ∨ f 13))
    (h9 : (¬ f 12 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    (h10 : (¬ f 12 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3, 2, 0), ()). -/
theorem shape_037 (f : Nat → Prop)
    (h0 : (¬ f 11))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 10))
    (h5 : (¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3, 4, 0), (1,)). -/
theorem shape_038 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 15))
    (h7 : (f 30))
    (h8 : (¬ f 30 ∨ ¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 31))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3, 4, 0), (2,)). -/
theorem shape_039 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 15))
    (h7 : (f 30))
    (h8 : (¬ f 30 ∨ ¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 31))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3, 4, 0), (3,)). -/
theorem shape_040 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 15))
    (h6 : (f 30))
    (h7 : (¬ f 30 ∨ ¬ f 29 ∨ ¬ f 28 ∨ f 12 ∨ f 31))
    (h8 : (¬ f 30 ∨ ¬ f 29 ∨ ¬ f 28 ∨ f 24 ∨ f 31))
    (h9 : (¬ f 30 ∨ ¬ f 25 ∨ f 28 ∨ f 29 ∨ f 31))
    (h10 : (¬ f 30 ∨ ¬ f 15 ∨ ¬ f 14 ∨ f 10 ∨ f 31))
    (h11 : (¬ f 30 ∨ ¬ f 15 ∨ ¬ f 14 ∨ f 12 ∨ f 31))
    (h12 : (¬ f 30 ∨ ¬ f 8 ∨ f 10 ∨ f 14 ∨ f 26))
    (h13 : (¬ f 30 ∨ ¬ f 8 ∨ f 12 ∨ f 14 ∨ f 28))
    (h14 : (¬ f 30 ∨ ¬ f 0 ∨ f 8 ∨ f 10 ∨ f 12 ∨ f 24))
    (h15 : (¬ f 29 ∨ ¬ f 28 ∨ ¬ f 25 ∨ ¬ f 13 ∨ f 8 ∨ f 31))
    (h16 : (¬ f 29 ∨ ¬ f 27 ∨ ¬ f 25 ∨ f 9 ∨ f 31))
    (h17 : (¬ f 29 ∨ ¬ f 15 ∨ ¬ f 13 ∨ f 9 ∨ f 31))
    (h18 : (¬ f 28 ∨ ¬ f 15 ∨ f 13 ∨ f 29 ∨ f 31))
    (h19 : (¬ f 27 ∨ ¬ f 15 ∨ ¬ f 11 ∨ f 9 ∨ f 31))
    (h20 : (¬ f 27 ∨ ¬ f 8 ∨ f 9 ∨ f 11 ∨ f 25))
    (h21 : (¬ f 26 ∨ ¬ f 15 ∨ f 11 ∨ f 27 ∨ f 31))
    (h22 : (¬ f 25 ∨ ¬ f 13 ∨ ¬ f 11 ∨ ¬ f 9 ∨ f 1 ∨ f 31))
    (h23 : (¬ f 15 ∨ ¬ f 13 ∨ ¬ f 5 ∨ f 7 ∨ f 29))
    (h24 : (¬ f 15 ∨ ¬ f 11 ∨ ¬ f 3 ∨ f 7 ∨ f 27))
    (h25 : (¬ f 13 ∨ ¬ f 12 ∨ ¬ f 8 ∨ ¬ f 4 ∨ f 1 ∨ f 28))
    (h26 : (¬ f 13 ∨ ¬ f 3 ∨ f 1 ∨ f 5 ∨ f 7))
    (h27 : (¬ f 9 ∨ ¬ f 8 ∨ ¬ f 0 ∨ f 1 ∨ f 10))
    (h28 : (¬ f 30 ∨ ¬ f 29 ∨ ¬ f 24 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 25 ∨ f 31))
    (h29 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 0 ∨ f 8 ∨ f 28))
    (h30 : (¬ f 30 ∨ ¬ f 15 ∨ ¬ f 12 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 13 ∨ f 31))
    (h31 : (¬ f 30 ∨ ¬ f 15 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 8 ∨ f 13 ∨ f 31))
    (h32 : (¬ f 30 ∨ ¬ f 15 ∨ ¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11 ∨ f 31))
    (h33 : (¬ f 30 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 4 ∨ f 28))
    (h34 : (¬ f 30 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 8 ∨ f 28))
    (h35 : (¬ f 30 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 8 ∨ f 14))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (0, 3, 4, 0), (4,)). -/
theorem shape_041 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 15))
    (h6 : (f 30))
    (h7 : (¬ f 30 ∨ ¬ f 29 ∨ ¬ f 28 ∨ f 20 ∨ f 31))
    (h8 : (¬ f 30 ∨ ¬ f 29 ∨ ¬ f 28 ∨ f 24 ∨ f 31))
    (h9 : (¬ f 30 ∨ ¬ f 23 ∨ ¬ f 22 ∨ f 20 ∨ f 31))
    (h10 : (¬ f 30 ∨ ¬ f 16 ∨ f 20 ∨ f 22 ∨ f 28))
    (h11 : (¬ f 30 ∨ ¬ f 3 ∨ f 10 ∨ f 18 ∨ f 26 ∨ f 27))
    (h12 : (¬ f 30 ∨ ¬ f 0 ∨ f 16 ∨ f 18 ∨ f 20 ∨ f 24))
    (h13 : (¬ f 29 ∨ ¬ f 28 ∨ ¬ f 25 ∨ ¬ f 21 ∨ f 16 ∨ f 31))
    (h14 : (¬ f 29 ∨ ¬ f 27 ∨ ¬ f 25 ∨ f 17 ∨ f 31))
    (h15 : (¬ f 29 ∨ ¬ f 15 ∨ ¬ f 13 ∨ f 9 ∨ f 31))
    (h16 : (¬ f 29 ∨ ¬ f 8 ∨ f 9 ∨ f 13 ∨ f 25))
    (h17 : (¬ f 28 ∨ ¬ f 15 ∨ f 13 ∨ f 29 ∨ f 31))
    (h18 : (¬ f 26 ∨ ¬ f 15 ∨ f 11 ∨ f 27 ∨ f 31))
    (h19 : (¬ f 25 ∨ ¬ f 21 ∨ ¬ f 19 ∨ ¬ f 17 ∨ f 1 ∨ f 31))
    (h20 : (¬ f 22 ∨ ¬ f 15 ∨ f 7 ∨ f 23 ∨ f 31))
    (h21 : (¬ f 21 ∨ ¬ f 20 ∨ ¬ f 16 ∨ ¬ f 4 ∨ f 1 ∨ f 28))
    (h22 : (¬ f 21 ∨ ¬ f 15 ∨ f 7 ∨ f 23 ∨ f 31))
    (h23 : (¬ f 20 ∨ ¬ f 5 ∨ ¬ f 4 ∨ f 12 ∨ f 21))
    (h24 : (¬ f 19 ∨ ¬ f 15 ∨ f 11 ∨ f 27 ∨ f 31))
    (h25 : (¬ f 17 ∨ ¬ f 16 ∨ ¬ f 0 ∨ f 1 ∨ f 18))
    (h26 : (¬ f 16 ∨ ¬ f 8 ∨ ¬ f 4 ∨ ¬ f 0 ∨ f 1 ∨ f 28))
    (h27 : (¬ f 15 ∨ ¬ f 13 ∨ ¬ f 5 ∨ f 7 ∨ f 29))
    (h28 : (¬ f 15 ∨ ¬ f 11 ∨ ¬ f 3 ∨ f 7 ∨ f 27))
    (h29 : (¬ f 13 ∨ ¬ f 3 ∨ f 1 ∨ f 5 ∨ f 7))
    (h30 : (¬ f 4 ∨ ¬ f 3 ∨ f 1 ∨ f 5 ∨ f 7))
    (h31 : (¬ f 3 ∨ ¬ f 2 ∨ ¬ f 0 ∨ f 1 ∨ f 18))
    (h32 : (¬ f 30 ∨ ¬ f 29 ∨ ¬ f 24 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 25 ∨ f 31))
    (h33 : (¬ f 30 ∨ ¬ f 29 ∨ ¬ f 24 ∨ ¬ f 0 ∨ f 8 ∨ f 25 ∨ f 31))
    (h34 : (¬ f 30 ∨ ¬ f 29 ∨ ¬ f 20 ∨ ¬ f 17 ∨ ¬ f 0 ∨ f 1 ∨ f 21 ∨ f 31))
    (h35 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 2 ∨ f 26))
    (h36 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 0 ∨ f 16 ∨ f 28))
    (h37 : (¬ f 30 ∨ ¬ f 23 ∨ ¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19 ∨ f 31))
    (h38 : (¬ f 30 ∨ ¬ f 20 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 8 ∨ f 28))
    (h39 : (¬ f 30 ∨ ¬ f 20 ∨ ¬ f 0 ∨ f 4 ∨ f 28))
    (h40 : (¬ f 30 ∨ ¬ f 20 ∨ ¬ f 0 ∨ f 16 ∨ f 28))
    (h41 : (¬ f 30 ∨ ¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19 ∨ f 26))
    (h42 : (¬ f 30 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 16 ∨ f 22))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 0), ()). -/
theorem shape_042 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 5))
    (h3 : (¬ f 5 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 0, 2, 1), ()). -/
theorem shape_043 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 4))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 4 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 0, 3, 1), (0,)). -/
theorem shape_044 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 5))
    (h7 : (f 6))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 5 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 0, 3, 1), (1,)). -/
theorem shape_045 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 5))
    (h7 : (f 6))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 5 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 0, 3, 1), (2,)). -/
theorem shape_046 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 5))
    (h7 : (f 6))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 5 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 0, 3, 1), (3,)). -/
theorem shape_047 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 5))
    (h7 : (f 6))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 14 ∨ ¬ f 6 ∨ f 7 ∨ f 12))
    (h10 : (¬ f 15 ∨ ¬ f 11 ∨ ¬ f 3 ∨ f 7 ∨ f 9))
    (h11 : (¬ f 15 ∨ ¬ f 8 ∨ f 9 ∨ f 10 ∨ f 11))
    (h12 : (¬ f 15 ∨ ¬ f 0 ∨ f 8 ∨ f 9 ∨ f 10 ∨ f 12))
    (h13 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 13))
    (h14 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 4 ∨ f 14))
    (h15 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 5 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 2, 0, 1), ()). -/
theorem shape_048 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 4))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 4 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 2, 3, 1), ()). -/
theorem shape_049 (f : Nat → Prop)
    (h0 : (¬ f 8))
    (h1 : (f 0))
    (h2 : (f 10))
    (h3 : (¬ f 10 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3), ()). -/
theorem shape_050 (f : Nat → Prop)
    (h0 : (¬ f 4))
    (h1 : (f 0))
    (h2 : (f 12))
    (h3 : (¬ f 12 ∨ ¬ f 0 ∨ f 4))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 0, 1), (0,)). -/
theorem shape_051 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 4))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 4 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 0, 1), (1,)). -/
theorem shape_052 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 12))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 0, 1), (2,)). -/
theorem shape_053 (f : Nat → Prop)
    (h0 : (¬ f 13))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 12))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 13))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 0, 1), (3,)). -/
theorem shape_054 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 4))
    (h2 : (f 0))
    (h3 : (f 6))
    (h4 : (f 12))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 4 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 2, 1), ()). -/
theorem shape_055 (f : Nat → Prop)
    (h0 : (¬ f 8))
    (h1 : (f 0))
    (h2 : (f 10))
    (h3 : (¬ f 10 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 4, 1), (1,)). -/
theorem shape_056 (f : Nat → Prop)
    (h0 : (¬ f 28))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 12))
    (h8 : (f 30))
    (h9 : (¬ f 30 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 28))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 4, 1), (2,)). -/
theorem shape_057 (f : Nat → Prop)
    (h0 : (¬ f 28))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 12))
    (h8 : (f 30))
    (h9 : (¬ f 30 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 4 ∨ f 7 ∨ f 28))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 4, 1), (3,)). -/
theorem shape_058 (f : Nat → Prop)
    (h0 : (¬ f 28))
    (h1 : (¬ f 4))
    (h2 : (f 0))
    (h3 : (f 12))
    (h4 : (f 30))
    (h5 : (¬ f 30 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 4 ∨ f 28))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (1, 3, 4, 1), (4,)). -/
theorem shape_059 (f : Nat → Prop)
    (h0 : (¬ f 28))
    (h1 : (¬ f 7))
    (h2 : (¬ f 4))
    (h3 : (f 0))
    (h4 : (f 6))
    (h5 : (f 12))
    (h6 : (f 30))
    (h7 : (¬ f 31 ∨ ¬ f 30 ∨ ¬ f 22 ∨ ¬ f 14 ∨ f 7 ∨ f 28))
    (h8 : (¬ f 30 ∨ ¬ f 23 ∨ ¬ f 22 ∨ f 20 ∨ f 31))
    (h9 : (¬ f 30 ∨ ¬ f 22 ∨ ¬ f 6 ∨ f 14 ∨ f 20))
    (h10 : (¬ f 30 ∨ ¬ f 16 ∨ f 20 ∨ f 24 ∨ f 28))
    (h11 : (¬ f 30 ∨ ¬ f 14 ∨ ¬ f 12 ∨ f 15 ∨ f 28))
    (h12 : (¬ f 30 ∨ ¬ f 0 ∨ f 16 ∨ f 18 ∨ f 20 ∨ f 24))
    (h13 : (¬ f 22 ∨ ¬ f 15 ∨ f 7 ∨ f 23 ∨ f 31))
    (h14 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 4 ∨ f 28))
    (h15 : (¬ f 30 ∨ ¬ f 20 ∨ ¬ f 0 ∨ f 4 ∨ f 28))
    (h16 : (¬ f 30 ∨ ¬ f 18 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 4 ∨ f 22))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 0), ()). -/
theorem shape_060 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 3))
    (h3 : (¬ f 3 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 0, 1, 2), ()). -/
theorem shape_061 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 2))
    (h2 : (f 0))
    (h3 : (f 5))
    (h4 : (f 6))
    (h5 : (¬ f 6 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 2 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 0, 3, 2), (0,)). -/
theorem shape_062 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 0, 3, 2), (1,)). -/
theorem shape_063 (f : Nat → Prop)
    (h0 : (¬ f 11))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 15))
    (h8 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 11))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 0, 3, 2), (2,)). -/
theorem shape_064 (f : Nat → Prop)
    (h0 : (¬ f 11))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 15))
    (h8 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 11))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 0, 3, 2), (3,)). -/
theorem shape_065 (f : Nat → Prop)
    (h0 : (¬ f 11))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 15))
    (h8 : (¬ f 15 ∨ ¬ f 14 ∨ ¬ f 6 ∨ f 7 ∨ f 10))
    (h9 : (¬ f 15 ∨ ¬ f 8 ∨ f 9 ∨ f 10 ∨ f 11))
    (h10 : (¬ f 15 ∨ ¬ f 0 ∨ f 8 ∨ f 9 ∨ f 10 ∨ f 12))
    (h11 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 14))
    (h12 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 11))
    (h13 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 11))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 1, 0, 2), ()). -/
theorem shape_066 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 2))
    (h2 : (f 0))
    (h3 : (f 5))
    (h4 : (f 6))
    (h5 : (¬ f 6 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 2 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 1, 3, 2), ()). -/
theorem shape_067 (f : Nat → Prop)
    (h0 : (¬ f 8))
    (h1 : (f 0))
    (h2 : (f 12))
    (h3 : (¬ f 12 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3), ()). -/
theorem shape_068 (f : Nat → Prop)
    (h0 : (¬ f 2))
    (h1 : (f 0))
    (h2 : (f 10))
    (h3 : (¬ f 10 ∨ ¬ f 0 ∨ f 2))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 0, 2), (0,)). -/
theorem shape_069 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 0, 2), (1,)). -/
theorem shape_070 (f : Nat → Prop)
    (h0 : (¬ f 11))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 10))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 11))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 0, 2), (2,)). -/
theorem shape_071 (f : Nat → Prop)
    (h0 : (¬ f 11))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 10))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 11))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 0, 2), (3,)). -/
theorem shape_072 (f : Nat → Prop)
    (h0 : (¬ f 11))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 10))
    (h8 : (f 15))
    (h9 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 11))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 1, 2), ()). -/
theorem shape_073 (f : Nat → Prop)
    (h0 : (¬ f 8))
    (h1 : (f 0))
    (h2 : (f 12))
    (h3 : (¬ f 12 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 4, 2), (1,)). -/
theorem shape_074 (f : Nat → Prop)
    (h0 : (¬ f 26))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 10))
    (h8 : (f 30))
    (h9 : (¬ f 30 ∨ ¬ f 10 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 26))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 4, 2), (2,)). -/
theorem shape_075 (f : Nat → Prop)
    (h0 : (¬ f 26))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 10))
    (h8 : (f 30))
    (h9 : (¬ f 30 ∨ ¬ f 10 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 2 ∨ f 7 ∨ f 26))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 4, 2), (3,)). -/
theorem shape_076 (f : Nat → Prop)
    (h0 : (¬ f 26))
    (h1 : (¬ f 2))
    (h2 : (f 0))
    (h3 : (f 10))
    (h4 : (f 30))
    (h5 : (¬ f 30 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 2 ∨ f 26))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (2, 3, 4, 2), (4,)). -/
theorem shape_077 (f : Nat → Prop)
    (h0 : (¬ f 26))
    (h1 : (¬ f 7))
    (h2 : (¬ f 2))
    (h3 : (f 0))
    (h4 : (f 6))
    (h5 : (f 10))
    (h6 : (f 30))
    (h7 : (¬ f 31 ∨ ¬ f 30 ∨ ¬ f 22 ∨ ¬ f 14 ∨ f 7 ∨ f 26))
    (h8 : (¬ f 30 ∨ ¬ f 23 ∨ ¬ f 22 ∨ f 18 ∨ f 31))
    (h9 : (¬ f 30 ∨ ¬ f 22 ∨ ¬ f 6 ∨ f 14 ∨ f 18))
    (h10 : (¬ f 30 ∨ ¬ f 16 ∨ f 18 ∨ f 24 ∨ f 26))
    (h11 : (¬ f 30 ∨ ¬ f 14 ∨ ¬ f 10 ∨ f 15 ∨ f 26))
    (h12 : (¬ f 30 ∨ ¬ f 0 ∨ f 16 ∨ f 18 ∨ f 20 ∨ f 24))
    (h13 : (¬ f 22 ∨ ¬ f 15 ∨ f 7 ∨ f 23 ∨ f 31))
    (h14 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 2 ∨ f 26))
    (h15 : (¬ f 30 ∨ ¬ f 20 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 22))
    (h16 : (¬ f 30 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 2 ∨ f 26))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0), (0,)). -/
theorem shape_078 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 15))
    (h5 : (¬ f 15 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0), (1,)). -/
theorem shape_079 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0), (2,)). -/
theorem shape_080 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0), (3,)). -/
theorem shape_081 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 15))
    (h6 : (¬ f 15 ∨ ¬ f 11 ∨ ¬ f 3 ∨ f 7 ∨ f 9))
    (h7 : (¬ f 15 ∨ ¬ f 8 ∨ f 9 ∨ f 10 ∨ f 11))
    (h8 : (¬ f 15 ∨ ¬ f 0 ∨ f 8 ∨ f 9 ∨ f 10 ∨ f 12))
    (h9 : (¬ f 15 ∨ ¬ f 12 ∨ ¬ f 0 ∨ f 8 ∨ f 14))
    (h10 : (¬ f 15 ∨ ¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h11 : (¬ f 15 ∨ ¬ f 9 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0, 1, 3), ()). -/
theorem shape_082 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 5))
    (h3 : (¬ f 5 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0, 2, 3), ()). -/
theorem shape_083 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 3))
    (h3 : (¬ f 3 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0, 4, 3), (0,)). -/
theorem shape_084 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 23))
    (h5 : (¬ f 23 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0, 4, 3), (1,)). -/
theorem shape_085 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 15))
    (h8 : (f 23))
    (h9 : (¬ f 23 ∨ ¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 14 ∨ f 31))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0, 4, 3), (2,)). -/
theorem shape_086 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 15))
    (h8 : (f 23))
    (h9 : (¬ f 23 ∨ ¬ f 15 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 14 ∨ f 31))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 0, 4, 3), (4,)). -/
theorem shape_087 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (f 23))
    (h6 : (¬ f 23 ∨ ¬ f 22 ∨ ¬ f 6 ∨ f 7 ∨ f 18))
    (h7 : (¬ f 23 ∨ ¬ f 19 ∨ ¬ f 3 ∨ f 7 ∨ f 17))
    (h8 : (¬ f 23 ∨ ¬ f 16 ∨ f 17 ∨ f 18 ∨ f 19))
    (h9 : (¬ f 23 ∨ ¬ f 0 ∨ f 16 ∨ f 17 ∨ f 18 ∨ f 20))
    (h10 : (¬ f 23 ∨ ¬ f 20 ∨ ¬ f 0 ∨ f 16 ∨ f 22))
    (h11 : (¬ f 23 ∨ ¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19))
    (h12 : (¬ f 23 ∨ ¬ f 17 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 1), ()). -/
theorem shape_088 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 6))
    (h4 : (f 12))
    (h5 : (¬ f 13 ∨ ¬ f 12 ∨ ¬ f 8 ∨ ¬ f 4 ∨ f 1 ∨ f 14))
    (h6 : (¬ f 12 ∨ ¬ f 10 ∨ ¬ f 8 ∨ f 9 ∨ f 14))
    (h7 : (¬ f 12 ∨ ¬ f 6 ∨ ¬ f 4 ∨ ¬ f 0 ∨ f 5 ∨ f 10))
    (h8 : (¬ f 12 ∨ ¬ f 9 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    (h9 : (¬ f 12 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 1 ∨ f 13))
    (h10 : (¬ f 12 ∨ ¬ f 0 ∨ f 4))
    (h11 : (¬ f 12 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 1, 0, 3), ()). -/
theorem shape_089 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 5))
    (h3 : (¬ f 5 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 1, 4, 3), ()). -/
theorem shape_090 (f : Nat → Prop)
    (h0 : (¬ f 28))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 12))
    (h7 : (f 20))
    (h8 : (¬ f 30 ∨ ¬ f 3 ∨ f 18 ∨ f 19 ∨ f 23 ∨ f 27))
    (h9 : (¬ f 29 ∨ ¬ f 3 ∨ f 5 ∨ f 17 ∨ f 21 ∨ f 23))
    (h10 : (¬ f 27 ∨ ¬ f 20 ∨ f 17 ∨ f 21 ∨ f 23 ∨ f 29))
    (h11 : (¬ f 23 ∨ ¬ f 4 ∨ f 5 ∨ f 7 ∨ f 21))
    (h12 : (¬ f 22 ∨ ¬ f 3 ∨ f 7 ∨ f 19 ∨ f 23))
    (h13 : (¬ f 21 ∨ ¬ f 20 ∨ ¬ f 16 ∨ ¬ f 4 ∨ f 1 ∨ f 28))
    (h14 : (¬ f 20 ∨ ¬ f 19 ∨ f 17 ∨ f 21 ∨ f 23))
    (h15 : (¬ f 20 ∨ ¬ f 18 ∨ ¬ f 16 ∨ f 17 ∨ f 22))
    (h16 : (¬ f 20 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 4 ∨ f 5 ∨ f 30))
    (h17 : (¬ f 20 ∨ ¬ f 17 ∨ ¬ f 0 ∨ f 1 ∨ f 21))
    (h18 : (¬ f 20 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 1 ∨ f 21))
    (h19 : (¬ f 20 ∨ ¬ f 0 ∨ f 4))
    (h20 : (¬ f 20 ∨ ¬ f 0 ∨ f 16))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 2), ()). -/
theorem shape_091 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 10))
    (h5 : (¬ f 11 ∨ ¬ f 10 ∨ ¬ f 8 ∨ ¬ f 2 ∨ f 1 ∨ f 14))
    (h6 : (¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11))
    (h7 : (¬ f 10 ∨ ¬ f 0 ∨ f 2))
    (h8 : (¬ f 10 ∨ ¬ f 0 ∨ f 8))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 2, 0, 3), ()). -/
theorem shape_092 (f : Nat → Prop)
    (h0 : (¬ f 1))
    (h1 : (f 0))
    (h2 : (f 3))
    (h3 : (¬ f 3 ∨ ¬ f 0 ∨ f 1))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 2, 4, 3), ()). -/
theorem shape_093 (f : Nat → Prop)
    (h0 : (¬ f 26))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 18))
    (h6 : (¬ f 22 ∨ ¬ f 19 ∨ ¬ f 18 ∨ ¬ f 2 ∨ f 7 ∨ f 26))
    (h7 : (¬ f 19 ∨ ¬ f 18 ∨ ¬ f 16 ∨ ¬ f 2 ∨ f 1 ∨ f 22))
    (h8 : (¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19))
    (h9 : (¬ f 18 ∨ ¬ f 0 ∨ f 2))
    (h10 : (¬ f 18 ∨ ¬ f 0 ∨ f 16))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4), (1,)). -/
theorem shape_094 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 30))
    (h7 : (¬ f 30 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 14))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4), (2,)). -/
theorem shape_095 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 30))
    (h7 : (¬ f 30 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 14))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4), (3,)). -/
theorem shape_096 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 6))
    (h6 : (f 30))
    (h7 : (¬ f 31 ∨ ¬ f 6 ∨ f 7 ∨ f 14 ∨ f 15))
    (h8 : (¬ f 30 ∨ ¬ f 27 ∨ ¬ f 26 ∨ f 10 ∨ f 31))
    (h9 : (¬ f 30 ∨ ¬ f 8 ∨ f 10 ∨ f 12 ∨ f 14))
    (h10 : (¬ f 30 ∨ ¬ f 2 ∨ f 10 ∨ f 14 ∨ f 26))
    (h11 : (¬ f 30 ∨ ¬ f 0 ∨ f 8 ∨ f 10 ∨ f 12 ∨ f 24))
    (h12 : (¬ f 26 ∨ ¬ f 15 ∨ f 10 ∨ f 11 ∨ f 14))
    (h13 : (¬ f 26 ∨ ¬ f 6 ∨ f 2 ∨ f 10 ∨ f 14))
    (h14 : (¬ f 26 ∨ ¬ f 3 ∨ f 10 ∨ f 11 ∨ f 27))
    (h15 : (¬ f 11 ∨ ¬ f 10 ∨ ¬ f 8 ∨ ¬ f 2 ∨ f 1 ∨ f 14))
    (h16 : (¬ f 11 ∨ ¬ f 3 ∨ ¬ f 2 ∨ f 1 ∨ f 10))
    (h17 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 0 ∨ f 8 ∨ f 26))
    (h18 : (¬ f 30 ∨ ¬ f 12 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 14))
    (h19 : (¬ f 30 ∨ ¬ f 10 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 11 ∨ f 14))
    (h20 : (¬ f 30 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 2 ∨ f 14))
    (h21 : (¬ f 30 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 8 ∨ f 14))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4), (4,)). -/
theorem shape_097 (f : Nat → Prop)
    (h0 : (¬ f 14))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 6))
    (h5 : (f 30))
    (h6 : (¬ f 30 ∨ ¬ f 28 ∨ ¬ f 12 ∨ f 14 ∨ f 24))
    (h7 : (¬ f 30 ∨ ¬ f 26 ∨ ¬ f 10 ∨ f 14 ∨ f 18))
    (h8 : (¬ f 30 ∨ ¬ f 26 ∨ ¬ f 10 ∨ f 14 ∨ f 24))
    (h9 : (¬ f 30 ∨ ¬ f 22 ∨ ¬ f 6 ∨ f 14 ∨ f 20))
    (h10 : (¬ f 30 ∨ ¬ f 16 ∨ f 24 ∨ f 26 ∨ f 28))
    (h11 : (¬ f 30 ∨ ¬ f 0 ∨ f 16 ∨ f 18 ∨ f 20 ∨ f 24))
    (h12 : (¬ f 28 ∨ ¬ f 6 ∨ f 4 ∨ f 12 ∨ f 14))
    (h13 : (¬ f 28 ∨ ¬ f 0 ∨ f 8 ∨ f 12 ∨ f 24))
    (h14 : (¬ f 26 ∨ ¬ f 6 ∨ f 2 ∨ f 10 ∨ f 14))
    (h15 : (¬ f 16 ∨ ¬ f 8 ∨ ¬ f 2 ∨ ¬ f 0 ∨ f 1 ∨ f 26))
    (h16 : (¬ f 8 ∨ ¬ f 6 ∨ f 2 ∨ f 10 ∨ f 14))
    (h17 : (¬ f 8 ∨ ¬ f 4 ∨ ¬ f 2 ∨ ¬ f 0 ∨ f 1 ∨ f 14))
    (h18 : (¬ f 8 ∨ ¬ f 4 ∨ ¬ f 0 ∨ f 1 ∨ f 12))
    (h19 : (¬ f 3 ∨ ¬ f 2 ∨ ¬ f 0 ∨ f 1 ∨ f 10))
    (h20 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 2 ∨ f 26))
    (h21 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 10 ∨ ¬ f 0 ∨ f 8 ∨ f 14))
    (h22 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 0 ∨ f 8 ∨ f 26))
    (h23 : (¬ f 30 ∨ ¬ f 24 ∨ ¬ f 0 ∨ f 16 ∨ f 26))
    (h24 : (¬ f 30 ∨ ¬ f 20 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 4 ∨ f 14))
    (h25 : (¬ f 30 ∨ ¬ f 20 ∨ ¬ f 0 ∨ f 16 ∨ f 28))
    (h26 : (¬ f 30 ∨ ¬ f 18 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 14))
    (h27 : (¬ f 30 ∨ ¬ f 18 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 4 ∨ f 22))
    (h28 : (¬ f 30 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 16 ∨ f 26))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 0, 3), (0,)). -/
theorem shape_098 (f : Nat → Prop)
    (h0 : (¬ f 7))
    (h1 : (¬ f 1))
    (h2 : (f 0))
    (h3 : (f 3))
    (h4 : (f 23))
    (h5 : (¬ f 23 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 0, 3), (1,)). -/
theorem shape_099 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 23))
    (h8 : (f 30))
    (h9 : (¬ f 30 ∨ ¬ f 23 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 14 ∨ f 31))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 0, 3), (2,)). -/
theorem shape_100 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 23))
    (h8 : (f 30))
    (h9 : (¬ f 30 ∨ ¬ f 23 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 14 ∨ f 31))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 0, 3), (4,)). -/
theorem shape_101 (f : Nat → Prop)
    (h0 : (¬ f 31))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 23))
    (h6 : (f 30))
    (h7 : (¬ f 30 ∨ ¬ f 23 ∨ ¬ f 22 ∨ f 18 ∨ f 31))
    (h8 : (¬ f 30 ∨ ¬ f 16 ∨ f 18 ∨ f 22 ∨ f 26))
    (h9 : (¬ f 30 ∨ ¬ f 0 ∨ f 16 ∨ f 18 ∨ f 20 ∨ f 24))
    (h10 : (¬ f 26 ∨ ¬ f 23 ∨ f 18 ∨ f 19 ∨ f 22))
    (h11 : (¬ f 24 ∨ ¬ f 23 ∨ f 16 ∨ f 17 ∨ f 18 ∨ f 20))
    (h12 : (¬ f 23 ∨ ¬ f 19 ∨ ¬ f 3 ∨ f 7 ∨ f 17))
    (h13 : (¬ f 23 ∨ ¬ f 20 ∨ ¬ f 0 ∨ f 16 ∨ f 22))
    (h14 : (¬ f 23 ∨ ¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19))
    (h15 : (¬ f 23 ∨ ¬ f 17 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 1, 3), ()). -/
theorem shape_102 (f : Nat → Prop)
    (h0 : (¬ f 28))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 20))
    (h8 : (f 30))
    (h9 : (¬ f 30 ∨ ¬ f 26 ∨ ¬ f 18 ∨ f 10 ∨ f 22))
    (h10 : (¬ f 30 ∨ ¬ f 26 ∨ ¬ f 10 ∨ f 14 ∨ f 24))
    (h11 : (¬ f 30 ∨ ¬ f 22 ∨ ¬ f 6 ∨ f 14 ∨ f 23))
    (h12 : (¬ f 30 ∨ ¬ f 19 ∨ f 18 ∨ f 22 ∨ f 23))
    (h13 : (¬ f 30 ∨ ¬ f 16 ∨ f 24 ∨ f 26 ∨ f 28))
    (h14 : (¬ f 30 ∨ ¬ f 3 ∨ f 18 ∨ f 19 ∨ f 23 ∨ f 27))
    (h15 : (¬ f 29 ∨ ¬ f 3 ∨ f 5 ∨ f 17 ∨ f 21 ∨ f 23))
    (h16 : (¬ f 27 ∨ ¬ f 20 ∨ f 17 ∨ f 21 ∨ f 23 ∨ f 29))
    (h17 : (¬ f 24 ∨ ¬ f 20 ∨ ¬ f 16 ∨ f 17 ∨ f 28))
    (h18 : (¬ f 23 ∨ ¬ f 4 ∨ f 5 ∨ f 7 ∨ f 21))
    (h19 : (¬ f 22 ∨ ¬ f 21 ∨ ¬ f 20 ∨ ¬ f 4 ∨ f 7 ∨ f 28))
    (h20 : (¬ f 21 ∨ ¬ f 20 ∨ ¬ f 16 ∨ ¬ f 4 ∨ f 1 ∨ f 22))
    (h21 : (¬ f 20 ∨ ¬ f 17 ∨ ¬ f 0 ∨ f 1 ∨ f 21))
    (h22 : (¬ f 20 ∨ ¬ f 5 ∨ ¬ f 0 ∨ f 1 ∨ f 21))
    (h23 : (¬ f 20 ∨ ¬ f 0 ∨ f 4))
    (h24 : (¬ f 20 ∨ ¬ f 0 ∨ f 16))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 2, 3), ()). -/
theorem shape_103 (f : Nat → Prop)
    (h0 : (¬ f 26))
    (h1 : (¬ f 7))
    (h2 : (¬ f 1))
    (h3 : (f 0))
    (h4 : (f 3))
    (h5 : (f 18))
    (h6 : (¬ f 22 ∨ ¬ f 19 ∨ ¬ f 18 ∨ ¬ f 2 ∨ f 7 ∨ f 26))
    (h7 : (¬ f 19 ∨ ¬ f 18 ∨ ¬ f 16 ∨ ¬ f 2 ∨ f 1 ∨ f 22))
    (h8 : (¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19))
    (h9 : (¬ f 18 ∨ ¬ f 0 ∨ f 2))
    (h10 : (¬ f 18 ∨ ¬ f 0 ∨ f 16))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 5, 3), (1,)). -/
theorem shape_104 (f : Nat → Prop)
    (h0 : (¬ f 62))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 30))
    (h8 : (f 54))
    (h9 : (¬ f 54 ∨ ¬ f 30 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 14 ∨ f 62))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 5, 3), (2,)). -/
theorem shape_105 (f : Nat → Prop)
    (h0 : (¬ f 62))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 30))
    (h8 : (f 54))
    (h9 : (¬ f 54 ∨ ¬ f 30 ∨ ¬ f 6 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 7 ∨ f 14 ∨ f 62))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 5, 3), (4,)). -/
theorem shape_106 (f : Nat → Prop)
    (h0 : (¬ f 62))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 30))
    (h8 : (f 54))
    (h9 : (¬ f 58 ∨ ¬ f 54 ∨ ¬ f 50 ∨ f 48 ∨ f 62))
    (h10 : (¬ f 58 ∨ ¬ f 54 ∨ ¬ f 50 ∨ f 51 ∨ f 62))
    (h11 : (¬ f 55 ∨ ¬ f 54 ∨ ¬ f 38 ∨ ¬ f 22 ∨ f 7 ∨ f 62))
    (h12 : (¬ f 54 ∨ ¬ f 30 ∨ ¬ f 22 ∨ f 18 ∨ f 62))
    (h13 : (¬ f 54 ∨ ¬ f 30 ∨ ¬ f 22 ∨ f 20 ∨ f 62))
    (h14 : (¬ f 54 ∨ ¬ f 30 ∨ ¬ f 22 ∨ f 23 ∨ f 62))
    (h15 : (¬ f 54 ∨ ¬ f 16 ∨ f 18 ∨ f 22 ∨ f 50))
    (h16 : (¬ f 54 ∨ ¬ f 0 ∨ f 16 ∨ f 18 ∨ f 20 ∨ f 48))
    (h17 : (¬ f 50 ∨ ¬ f 26 ∨ ¬ f 22 ∨ ¬ f 18 ∨ f 2 ∨ f 62))
    (h18 : (¬ f 50 ∨ ¬ f 26 ∨ ¬ f 22 ∨ ¬ f 18 ∨ f 19 ∨ f 62))
    (h19 : (¬ f 50 ∨ ¬ f 6 ∨ f 2 ∨ f 18 ∨ f 22))
    (h20 : (¬ f 49 ∨ ¬ f 21 ∨ ¬ f 19 ∨ ¬ f 17 ∨ f 1 ∨ f 55))
    (h21 : (¬ f 32 ∨ ¬ f 4 ∨ ¬ f 2 ∨ ¬ f 0 ∨ f 1 ∨ f 38))
    (h22 : (¬ f 30 ∨ ¬ f 26 ∨ ¬ f 10 ∨ f 14 ∨ f 58))
    (h23 : (¬ f 23 ∨ ¬ f 19 ∨ ¬ f 3 ∨ f 7 ∨ f 17))
    (h24 : (¬ f 19 ∨ ¬ f 18 ∨ ¬ f 16 ∨ ¬ f 2 ∨ f 1 ∨ f 26))
    (h25 : (¬ f 19 ∨ ¬ f 18 ∨ ¬ f 16 ∨ ¬ f 2 ∨ f 1 ∨ f 50))
    (h26 : (¬ f 16 ∨ ¬ f 4 ∨ ¬ f 2 ∨ ¬ f 0 ∨ f 1 ∨ f 22))
    (h27 : (¬ f 10 ∨ ¬ f 6 ∨ ¬ f 2 ∨ f 14 ∨ f 34))
    (h28 : (¬ f 6 ∨ ¬ f 3 ∨ ¬ f 2 ∨ f 7 ∨ f 10))
    (h29 : (¬ f 6 ∨ ¬ f 3 ∨ ¬ f 2 ∨ f 7 ∨ f 18))
    (h30 : (¬ f 54 ∨ ¬ f 51 ∨ ¬ f 48 ∨ ¬ f 17 ∨ ¬ f 0 ∨ f 1 ∨ f 49 ∨ f 55))
    (h31 : (¬ f 54 ∨ ¬ f 48 ∨ ¬ f 34 ∨ ¬ f 0 ∨ f 32 ∨ f 38))
    (h32 : (¬ f 54 ∨ ¬ f 48 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 16 ∨ f 22))
    (h33 : (¬ f 54 ∨ ¬ f 48 ∨ ¬ f 0 ∨ f 16 ∨ f 50))
    (h34 : (¬ f 54 ∨ ¬ f 30 ∨ ¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19 ∨ f 26 ∨ f 62))
    (h35 : (¬ f 54 ∨ ¬ f 30 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 2 ∨ f 26 ∨ f 62))
    (h36 : (¬ f 54 ∨ ¬ f 30 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 16 ∨ f 26 ∨ f 62))
    (h37 : (¬ f 54 ∨ ¬ f 23 ∨ ¬ f 20 ∨ ¬ f 17 ∨ ¬ f 0 ∨ f 1 ∨ f 21 ∨ f 55))
    (h38 : (¬ f 54 ∨ ¬ f 20 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 22))
    (h39 : (¬ f 54 ∨ ¬ f 20 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 4 ∨ f 38))
    (h40 : (¬ f 54 ∨ ¬ f 18 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 4 ∨ f 22))
    (h41 : (¬ f 54 ∨ ¬ f 18 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 19 ∨ f 50))
    (h42 : (¬ f 54 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 2 ∨ f 22))
    (h43 : (¬ f 54 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 2 ∨ f 50))
    (h44 : (¬ f 54 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 16 ∨ f 50))
    : False := by
  classical
  grind (splits := 40)

/-- Coordinate words and requested coordinate: ((0, 1, 2, 0), (3, 4, 5, 3), (5,)). -/
theorem shape_107 (f : Nat → Prop)
    (h0 : (¬ f 62))
    (h1 : (¬ f 14))
    (h2 : (¬ f 7))
    (h3 : (¬ f 1))
    (h4 : (f 0))
    (h5 : (f 3))
    (h6 : (f 6))
    (h7 : (f 30))
    (h8 : (f 54))
    (h9 : (¬ f 58 ∨ ¬ f 30 ∨ ¬ f 26 ∨ f 10 ∨ f 62))
    (h10 : (¬ f 55 ∨ ¬ f 54 ∨ ¬ f 38 ∨ ¬ f 22 ∨ f 7 ∨ f 62))
    (h11 : (¬ f 54 ∨ ¬ f 51 ∨ ¬ f 50 ∨ f 48 ∨ f 55))
    (h12 : (¬ f 54 ∨ ¬ f 50 ∨ ¬ f 18 ∨ f 22 ∨ f 48))
    (h13 : (¬ f 54 ∨ ¬ f 46 ∨ ¬ f 38 ∨ f 34 ∨ f 62))
    (h14 : (¬ f 54 ∨ ¬ f 46 ∨ ¬ f 38 ∨ f 36 ∨ f 62))
    (h15 : (¬ f 54 ∨ ¬ f 46 ∨ ¬ f 38 ∨ f 39 ∨ f 62))
    (h16 : (¬ f 54 ∨ ¬ f 0 ∨ f 32 ∨ f 34 ∨ f 36 ∨ f 48))
    (h17 : (¬ f 50 ∨ ¬ f 6 ∨ f 2 ∨ f 34 ∨ f 38))
    (h18 : (¬ f 49 ∨ ¬ f 37 ∨ ¬ f 35 ∨ ¬ f 33 ∨ f 1 ∨ f 55))
    (h19 : (¬ f 39 ∨ ¬ f 37 ∨ ¬ f 5 ∨ f 7 ∨ f 53))
    (h20 : (¬ f 39 ∨ ¬ f 35 ∨ ¬ f 3 ∨ f 7 ∨ f 33))
    (h21 : (¬ f 39 ∨ ¬ f 35 ∨ ¬ f 3 ∨ f 7 ∨ f 51))
    (h22 : (¬ f 38 ∨ ¬ f 35 ∨ ¬ f 34 ∨ ¬ f 2 ∨ f 7 ∨ f 50))
    (h23 : (¬ f 38 ∨ ¬ f 30 ∨ f 14 ∨ f 46 ∨ f 62))
    (h24 : (¬ f 37 ∨ ¬ f 3 ∨ f 1 ∨ f 5 ∨ f 7))
    (h25 : (¬ f 35 ∨ ¬ f 34 ∨ ¬ f 32 ∨ ¬ f 2 ∨ f 1 ∨ f 38))
    (h26 : (¬ f 32 ∨ ¬ f 6 ∨ f 2 ∨ f 34 ∨ f 38))
    (h27 : (¬ f 31 ∨ ¬ f 6 ∨ f 7 ∨ f 14 ∨ f 15))
    (h28 : (¬ f 30 ∨ ¬ f 27 ∨ ¬ f 26 ∨ f 31 ∨ f 58))
    (h29 : (¬ f 30 ∨ ¬ f 2 ∨ f 10 ∨ f 14 ∨ f 26))
    (h30 : (¬ f 26 ∨ ¬ f 3 ∨ f 10 ∨ f 11 ∨ f 27))
    (h31 : (¬ f 16 ∨ ¬ f 4 ∨ ¬ f 2 ∨ ¬ f 0 ∨ f 1 ∨ f 22))
    (h32 : (¬ f 15 ∨ ¬ f 2 ∨ f 10 ∨ f 11 ∨ f 14))
    (h33 : (¬ f 11 ∨ ¬ f 3 ∨ ¬ f 2 ∨ f 7 ∨ f 10))
    (h34 : (¬ f 10 ∨ ¬ f 6 ∨ ¬ f 2 ∨ f 14 ∨ f 18))
    (h35 : (¬ f 10 ∨ ¬ f 6 ∨ ¬ f 2 ∨ f 14 ∨ f 34))
    (h36 : (¬ f 54 ∨ ¬ f 53 ∨ ¬ f 48 ∨ ¬ f 33 ∨ ¬ f 0 ∨ f 1 ∨ f 49 ∨ f 55))
    (h37 : (¬ f 54 ∨ ¬ f 48 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 16 ∨ f 22))
    (h38 : (¬ f 54 ∨ ¬ f 48 ∨ ¬ f 0 ∨ f 32 ∨ f 50))
    (h39 : (¬ f 54 ∨ ¬ f 39 ∨ ¬ f 36 ∨ ¬ f 33 ∨ ¬ f 0 ∨ f 1 ∨ f 37 ∨ f 55))
    (h40 : (¬ f 54 ∨ ¬ f 39 ∨ ¬ f 34 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 35 ∨ f 55))
    (h41 : (¬ f 54 ∨ ¬ f 36 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 38))
    (h42 : (¬ f 54 ∨ ¬ f 36 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 4 ∨ f 22))
    (h43 : (¬ f 54 ∨ ¬ f 34 ∨ ¬ f 18 ∨ ¬ f 0 ∨ f 16 ∨ f 50))
    (h44 : (¬ f 54 ∨ ¬ f 34 ∨ ¬ f 6 ∨ ¬ f 0 ∨ f 2 ∨ f 22))
    (h45 : (¬ f 54 ∨ ¬ f 34 ∨ ¬ f 3 ∨ ¬ f 0 ∨ f 1 ∨ f 35 ∨ f 38))
    (h46 : (¬ f 54 ∨ ¬ f 34 ∨ ¬ f 0 ∨ f 2 ∨ f 38))
    (h47 : (¬ f 54 ∨ ¬ f 34 ∨ ¬ f 0 ∨ f 2 ∨ f 50))
    (h48 : (¬ f 54 ∨ ¬ f 34 ∨ ¬ f 0 ∨ f 32 ∨ f 38))
    : False := by
  classical
  grind (splits := 40)

end CoverSymbolic
```
