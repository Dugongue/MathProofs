import Mathproof.Quantum.FourOutcomeGram
import Mathlib.Tactic.FinCases

namespace FourOutcomeTriple

set_option maxRecDepth 20000
set_option maxHeartbeats 0

private theorem wChol_rows_sized (i : Fin 106) : (wChol[i.val]!).size = 106 := by
  fin_cases i <;> decide +kernel

private theorem wFast_rows (i : Fin 106) : gramFastRow 106 wDen wData wChol i = true := by
  fin_cases i <;> decide +kernel

theorem kernel_marginal_gram_check : gramCheckAll 106 wDen wData wChol = true :=
  gramCheckAll_of_fast (by decide) wChol_rows_sized wFast_rows

#print axioms kernel_marginal_gram_check

end FourOutcomeTriple
