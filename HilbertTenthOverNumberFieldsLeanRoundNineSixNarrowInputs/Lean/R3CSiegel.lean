import Mathproof.H10NumberFields.R2DProp313
import Mathproof.Manin72Full.DischargeSiegelTau

/-!
# `R2D.Gap_Siegel4` discharged

`R2D.Gap_Siegel4` (Siegel 1921: totally positive elements of a number field are sums of four
squares) is the statement `Manin72Full.SiegelFourSquares`, already proved in v4.36 as
`ManinKP.DischargeSiegel.siegelFourSquares_proved` (Manin72Full/DischargeSiegelTau.lean, via
PaperLib's rank-five Hasse–Minkowski and TauCeti's local isotropy).

Statement matching: `Gap_Siegel4` asks positivity under every ring hom `k →+* ℝ`;
`SiegelFourSquares` asks it under `embedding_of_isReal hw` for each real place `w`, which is such a
ring hom. So the hypothesis of `Gap_Siegel4` implies the one of `SiegelFourSquares`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3C

theorem gap_siegel4_proved : R2D.Gap_Siegel4 := by
  intro k _ _ x hx
  exact ManinKP.DischargeSiegel.siegelFourSquares_proved k x
    (fun w hw => hx (NumberField.InfinitePlace.embedding_of_isReal hw))

end R3C
end H10NumberFields

#print axioms H10NumberFields.R3C.gap_siegel4_proved
