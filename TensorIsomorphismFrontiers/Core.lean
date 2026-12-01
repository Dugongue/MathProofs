namespace RealCongruenceCertificate

def dot (rows : List (Int × Int)) (f g : Int × Int → Int) : Int :=
  (rows.map fun v => f v * g v).sum

def area (v w : Int × Int) : Int := v.1 * w.2 - v.2 * w.1

def attached (v : Int × Int) (rows : List (Int × Int)) : Int :=
  (rows.map fun w => area v w * area v w).sum

def allMinors : List (Int × Int) → Int
  | [] => 0
  | v :: rows => attached v rows + allMinors rows

theorem attachedExpansion (v : Int × Int) (rows : List (Int × Int)) :
    attached v rows =
      (v.1 * v.1) * dot rows Prod.snd Prod.snd +
      (v.2 * v.2) * dot rows Prod.fst Prod.fst -
      2 * (v.1 * v.2) * dot rows Prod.fst Prod.snd := by
  induction rows with
  | nil => simp [attached, dot]
  | cons w rows ih =>
    simp only [attached, area, dot, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    grind

/-- The determinant of the two-column Gram matrix is the sum of squared
two-row minors, with no bound on the number of rows. -/
theorem two_column_gram (rows : List (Int × Int)) :
    dot rows Prod.fst Prod.fst * dot rows Prod.snd Prod.snd -
      dot rows Prod.fst Prod.snd * dot rows Prod.fst Prod.snd = allMinors rows := by
  induction rows with
  | nil => rfl
  | cons v rows ih =>
    rw [allMinors, attachedExpansion, ← ih]
    simp only [dot, List.map_cons, List.sum_cons]
    grind

end RealCongruenceCertificate
