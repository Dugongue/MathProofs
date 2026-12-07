import Mathproof.Manin72Full.TotallyRealPositivity

/-! # Registry of classical results for the Manin 7.2 formalization (2026-12-06)

Same policy as `ClassicalAxioms_20260906`: each axiom is a cited, textbook theorem whose statement
is a `def … : Prop` in a proved module. A separate file only to keep the 09-06 registry's import
closure light; a search for top-level `axiom` declarations in the library directory still finds all.

Mordell–Weil is NOT here: it is proved in-tree (`ManinKP.mordellWeilNumberField`, from Stoll's
`EllipticCurves`). The Koymans–Pagano / Zywina rank-stability theorem is NOT classical and is never
an axiom: it stays the explicit hypothesis `ManinKP.KoymansPaganoRankStability`. -/

namespace Mathproof.LibraryBridges.Claude.ClassicalAxioms_Manin72_20261206

/-- CLASSICAL (Siegel 1921, "Darstellung total positiver Zahlen durch Quadrate", Math. Z. 11,
246–275; also Lam, *Introduction to Quadratic Forms over Fields*, Ch. XI, and O'Meara,
*Introduction to Quadratic Forms*, via Hasse–Minkowski): every totally positive element of a
number field is a sum of four squares in the field. Statement: `Manin72Full.SiegelFourSquares`
in `Mathproof.Manin72Full.TotallyRealPositivity`. -/
axiom siegelFourSquares : Manin72Full.SiegelFourSquares

end Mathproof.LibraryBridges.Claude.ClassicalAxioms_Manin72_20261206
