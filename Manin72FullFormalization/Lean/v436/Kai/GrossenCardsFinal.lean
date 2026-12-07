import Mathproof.Manin72Full.Kai.GrossenCardsSiegel
import Mathproof.Manin72Full.Kai.Siegel
import Mathproof.Manin72Full.Kai.ZetaCardMain

/-!
# Lane F20, final: `GrossenCards`, unconditionally

`grossenCards : GrossenCards` from F21's `zetaCard_exists` and K2's `siegel_zero_free`.
-/

namespace ManinKP.Kai

theorem rayClassSiegel : RayClassSiegel := fun K _ _ _ hε => siegel_zero_free K hε

/-- **`GrossenCards` holds.** -/
theorem grossenCards : GrossenCards :=
  grossenCards_of_zetaCard rayClassSiegel zetaCard_exists

end ManinKP.Kai
