import Mathproof.Manin72Full.GlueFinal
import Mathproof.Manin72Full.GlueKPLiteralFinal
import Mathproof.Manin72Full.TotallyRealAssemble
import Mathproof.LibraryBridges.Claude.ClassicalAxioms_Manin72_20261206

/-! # Manin's Conjecture 7.2 (final form)

Depends on the standard axioms, the CLASSICAL registry axiom `siegelFourSquares` (Siegel 1921),
and the explicit hypothesis `KoymansPaganoRankStability`. Mordell–Weil is proved in-tree. The old
axiom `koymans_pagano_integer_definitions` is not imported. -/

namespace ManinKP

open Mathproof.LibraryBridges.Claude.ClassicalAxioms_Manin72_20261206

/-- **Manin's Conjecture 7.2**: every fixed nonzero integral bilinear map has undecidable
solvability, given rank stability in quadratic extensions. -/
theorem manin72 (hKP : KoymansPaganoRankStability) :
    ∀ {m n p : ℕ} (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)), B ≠ 0 →
      ¬ ComputablePred (ManinBilinear.rawSat B) :=
  manin72_of_real (totallyRealIntegerSystems_of_siegel siegelFourSquares) hKP

/-- **Manin's Conjecture 7.2** from the literal Koymans–Pagano Corollary 2.5. -/
theorem manin72_kp25 (hKP : KoymansPaganoCorollary25) :
    ∀ {m n p : ℕ} (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)), B ≠ 0 →
      ¬ ComputablePred (ManinBilinear.rawSat B) :=
  fun B hB => manin72_of_poonen_kp25 (totallyRealIntegerSystems_of_siegel siegelFourSquares)
    mordellWeilNumberField poonenSetProperties hKP B hB

end ManinKP

#print axioms ManinKP.manin72
#print axioms ManinKP.manin72_kp25
