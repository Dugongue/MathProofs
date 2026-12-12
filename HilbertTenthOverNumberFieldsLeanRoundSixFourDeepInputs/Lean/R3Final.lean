import Mathproof.H10NumberFields.R3BFinal
import Mathproof.H10NumberFields.R3CFinal
import Mathproof.H10NumberFields.R3DFinal

/-!
# Hilbert's tenth problem over every number field: round-3 assembly

Rumely, Siegel's four squares, Denef and the formal-group core are proved outright. The
every-number-field predicate (Definition 3.1 of arXiv 2611.16130 v1) is formalized; what remains
of it is Proposition 3.14 of that paper over ℚ. Remaining hypotheses: the §3 setup, the
prime-constellation theorem of Kai–Matsuda–Matsumoto et al., v1 Prop 3.14 over ℚ, the
norm-polynomial valuation core (Lemma A.3) and the class-group/CRT step of Lemma 3.10.
-/

namespace H10NumberFields
namespace R3Final

theorem undecidable (gS : R2D.Gap_Sec3Setup) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R3BFinal.undecidable gS gK g314 gN gC R3C.gap_rumely_proved R3C.gap_siegel4_proved
    R3C.gap_prop42_denef_proved R3D.gap_prop42_formalGroupCore_proved hA K

end R3Final
end H10NumberFields

#print axioms H10NumberFields.R3Final.undecidable
