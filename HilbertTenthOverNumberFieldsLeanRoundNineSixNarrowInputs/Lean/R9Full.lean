import Mathproof.H10NumberFields.R8Full
import Mathproof.H10NumberFields.R8CFinal2

/-!
# Hilbert's tenth problem over every number field: round-9 assembly (partial round)

`R8Full.undecidable` with the §A.1 Selmer upper bound `R7C.Gap_A1_SelmerUpper` replaced by the
four smaller statements of `R8CSplit` (the kernel and good-prime pieces are proved). This needs
`R4CLemma33` to take Mordell–Weil from TauCeti, so that TauCeti's Galois cohomology can be
imported alongside the main development.
-/

namespace H10NumberFields
namespace R9Full

theorem undecidable (gB : R8C.Gap_SelBase) (gL : R8C.Gap_LocalCmp) (gRc : R8C.Gap_Recip)
    (gF : R8C.Gap_ResidueFinal) (gPR : R8B.Gap_KMM_MajorantPR)
    (gP : R8SD.Gap_TYZGenusPt5a)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R8Full.undecidable
    (R8CFinal.gap_A1_SelmerUpper_of_T (R8C.gap_A1_SelmerT_of_split4 gB gL gRc gF)) gPR gP hA K

end R9Full
end H10NumberFields

#print axioms H10NumberFields.R9Full.undecidable
