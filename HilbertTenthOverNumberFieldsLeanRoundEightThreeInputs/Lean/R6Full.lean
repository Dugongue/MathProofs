import Mathproof.H10NumberFields.R6AFinal
import Mathproof.H10NumberFields.R6BFinal
import Mathproof.H10NumberFields.R6CFinal
import Mathproof.H10NumberFields.R6DFinal

/-!
# Hilbert's tenth problem over every number field: round-6 assembly

Newly proved: reduction of points at a good place (Silverman AEC VII.2.1, via TauCeti's
`reductionHom`), Frobenius of `y² = x³ + a²` over `𝔽_q ∋ ζ₃` lies in `ℤ[ζ₃]` (Deuring; commutant
of `[ω]` in TauCeti's endomorphism ring, ordinary and supersingular), and the Kummer step of
Lemma 3.8 (inertia).

Remaining hypotheses, all deep external results:
* `R4C.Gap_Lemma33_Selmer` (arXiv 2612.08971 §A.1; Prop. 3.1 of Alpöge–Bhargava–Ho–Shnidman 2026);
* `R4D.Gap_KMM817`, `R2D.Gap_KMM20` (Kai–Matsuda–Matsumoto et al., arXiv 2012.15669);
* `R3B.Gap_Prop314Z` (arXiv 2611.16130 v1, Prop 3.14; Tian–Yuan–Zhang, Gross–Zagier).
-/

namespace H10NumberFields
namespace R6Full

open R3A

theorem undecidable (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R5Full.undecidable gSel R6A.gap_PointReduction_proved R6B.gap_FrobInEis_proved
    R6D.gap_KummerMoves_proved g817 gK g314 hA K

end R6Full
end H10NumberFields

#print axioms H10NumberFields.R6Full.undecidable
