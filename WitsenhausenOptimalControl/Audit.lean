import Witsenhausen.IntegerEvaluation
import Witsenhausen.FirstControl

#print axioms Witsenhausen.optimal_strategies_and_cost
#print axioms Witsenhausen.all_optimal_controls
#print axioms Witsenhausen.Numeric.solve_correct
#print axioms Witsenhausen.Numeric.all_solutions
#print axioms Witsenhausen.Numeric.search_triples_bound
#print axioms Witsenhausen.Numeric.counted_eq
#print axioms Witsenhausen.Numeric.bitBudget_positive_precision
#print axioms Witsenhausen.Numeric.adaptive_degrees_linear
#print axioms Witsenhausen.Numeric.ScoreBits.score_growth
#print axioms Witsenhausen.Numeric.schoolTest_eq
#print axioms Witsenhausen.Numeric.schoolRow_eq
#check Witsenhausen.Numeric.bitBudget_positive_precision
#check Witsenhausen.Numeric.solve_correct
#check Witsenhausen.Numeric.all_solutions

open Lean in
run_cmd do
  let env ← getEnv
  let mut modules : Nat := 0
  let mut decls : Nat := 0
  for mod in env.header.moduleNames, data in env.header.moduleData do
    if (`Witsenhausen).isPrefixOf mod then
      modules := modules + 1
      for n in data.constNames do
        decls := decls + 1
        for ax in ← Lean.collectAxioms n do
          unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
            throwError "Unexpected axiom {ax} in {n}"
  unless modules == 60 && decls != 0 do
    throwError "Unexpected module or declaration count"
  logInfo m!"Checked {decls} declarations across {modules} modules including generated declarations"



