import Lake

open System Lake DSL

package «four-outcome-visibility»

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git"@"db584cd6d46c92f209a44c0f1c829460d327499d"

@[default_target] lean_lib Mathproof where
  roots := #[`Mathproof.Quantum.FourOutcomeMain]
  moreLeanArgs := #["-j", "1", "-M", "4500", "-s", "65536"]
