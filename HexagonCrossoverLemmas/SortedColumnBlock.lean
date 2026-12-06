import Mathlib.Data.Bool.Basic
import Mathlib.Data.List.Basic
import Lean.Elab.Tactic.Omega

namespace MarkedIncidence

private theorem lex_prefix (pre : List Bool) {left right : List Bool}
    (h : List.Lex (· < ·) left right) :
    List.Lex (· < ·) (pre ++ left) (pre ++ right) := by
  induction pre with
  | nil => exact h
  | cons _ _ ih => exact List.Lex.cons ih

/-- Among two binary blocks of the same size, when each block places its
ones first, the block with fewer ones is lexicographically smaller. An
identical earlier prefix and arbitrary later bits preserve that comparison. -/
theorem sorted_block_strict
    (pre suffixL suffixR : List Bool) {size leftOnes rightOnes : ℕ}
    (h : leftOnes < rightOnes) (bound : rightOnes ≤ size) :
    List.Lex (· < ·)
      (pre ++ (List.replicate leftOnes true ++
         List.replicate (size - leftOnes) false) ++ suffixL)
      (pre ++ (List.replicate rightOnes true ++
         List.replicate (size - rightOnes) false) ++ suffixR) := by
  have hfalse : size - leftOnes = (size - leftOnes - 1) + 1 := by omega
  have htrue : rightOnes = leftOnes + ((rightOnes - leftOnes - 1) + 1) := by omega
  have rep : List.replicate rightOnes true =
      List.replicate leftOnes true ++ true ::
        List.replicate (rightOnes - leftOnes - 1) true := by
    conv_lhs => rw [htrue, List.replicate_add, List.replicate_succ]
  have hhead : List.Lex (· < ·)
      (false :: (List.replicate (size - leftOnes - 1) false ++ suffixL))
      (true :: (List.replicate (rightOnes - leftOnes - 1) true ++
        List.replicate (size - rightOnes) false ++ suffixR)) :=
    List.Lex.rel (by decide)
  rw [rep, hfalse, List.replicate_succ]
  simpa only [List.append_assoc, List.cons_append] using
    (lex_prefix pre (lex_prefix (List.replicate leftOnes true) hhead))

end MarkedIncidence
