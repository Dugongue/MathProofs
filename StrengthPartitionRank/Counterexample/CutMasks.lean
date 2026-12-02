import Init

namespace StrengthPartitionRank

/-! Row indices are 0 through 3. The chosen side of a cut contains the
first active column. The Boolean records whether it also contains the
second active column. -/

def rowIndices : List Nat := [0, 1, 2, 3]

def orderedActiveRows : List (Nat × Nat) :=
  rowIndices.flatMap fun first =>
    (rowIndices.filter fun second => first != second).map fun second => (first, second)

def allCuts : List (Nat × Bool) :=
  (List.range 16).flatMap fun rows => [(rows, false), (rows, true)]

def rowCount (rows : Nat) : Nat :=
  (rowIndices.filter fun row => rows.testBit row).length

def nonRowSliceCuts : List (Nat × Bool) :=
  allCuts.filter fun cut => !cut.2 || decide (rowCount cut.1 ≤ 2)

def respects (cut : Nat × Bool) (active : Nat × Nat) : Bool :=
  cut.1.testBit active.1 && (cut.1.testBit active.2 == cut.2)

def respectedPairs (cut : Nat × Bool) : List (Nat × Nat) :=
  orderedActiveRows.filter (respects cut)

def avoidRow (row : Nat) (active : Nat × Nat) : Bool :=
  active.1 != row && active.2 != row

theorem ordered_active_row_count : orderedActiveRows.length = 12 := by decide

theorem non_slice_respects_at_most_four :
    (nonRowSliceCuts.all fun cut => decide ((respectedPairs cut).length ≤ 4)) = true := by
  decide

theorem non_slice_respects_at_most_two_avoiding_row :
    (rowIndices.all fun row =>
      nonRowSliceCuts.all fun cut =>
        decide (((respectedPairs cut).filter (avoidRow row)).length ≤ 2)) = true := by
  decide

def maximumCuts : List (Nat × Bool) :=
  nonRowSliceCuts.filter fun cut => (respectedPairs cut).length == 4

theorem three_maximum_cuts_do_not_cover :
    (maximumCuts.all fun a => maximumCuts.all fun b => maximumCuts.all fun c =>
      orderedActiveRows.any fun active =>
        !(respects a active || respects b active || respects c active)) = true := by
  decide

#print axioms ordered_active_row_count
#print axioms non_slice_respects_at_most_four
#print axioms non_slice_respects_at_most_two_avoiding_row
#print axioms three_maximum_cuts_do_not_cover

end StrengthPartitionRank