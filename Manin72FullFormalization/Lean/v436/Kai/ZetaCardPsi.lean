import Mathproof.Manin72Full.Kai.ZetaCardMain
import Mathproof.Manin72Full.Kai.GrossenPNTZeta

/-!
# F21: `DedekindPsi` unconditionally

F19's `dedekindPsi_of_zetaCards` applied to F21's `zetaCard_exists`: the prime ideal theorem
`ψ_K(x) = x + O_A(x (log x)^{-A})` for every number field, with no hypothesis.
-/

namespace ManinKP.Kai

/-- **`DedekindPsi` holds.** -/
theorem dedekindPsi : DedekindPsi :=
  dedekindPsi_of_zetaCards zetaCard_exists

end ManinKP.Kai
