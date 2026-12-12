import Mathproof.H10NumberFields.R3AFinal
import Mathproof.H10NumberFields.R3Final

/-!
# Hilbert's tenth problem over every number field: full round-3 assembly

Combines all round-3 results. Proved outright: Rumely, Siegel's four squares, Denef, the
formal-group core, the §3.1 point coding, and the Rumely/Siegel part of Definition 3.11.

Remaining hypotheses, all named `def … : Prop` with sources:
* §3 setup of arXiv 2612.08971, split: Lemma 3.3 (§A.1), Lemma 3.6 (two halves, formal groups),
  Dedekind–Kummer splitting, the Chebotarev half of Lemma 3.8, Definition 3.11 bookkeeping;
* the prime-constellation theorem of Kai–Matsuda–Matsumoto et al. (2020, Thm 1.4);
* Proposition 3.14 of arXiv 2611.16130 v1 over ℚ;
* the norm-polynomial valuation core (Lemma A.3) and the class-group/CRT step of Lemma 3.10.
-/

namespace H10NumberFields
namespace R3Full

open R3A

theorem undecidable (g33 : Gap_Lemma33) (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gFr : Gap_FrobSplit) (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311)
    (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R3AFinal.undecidable g33 g36a g36b gFr gCh gDef gK
    (R3B.gap_BB26Th_ThmA_of g314 R3C.gap_rumely_proved)
    (R3B.gap_LemmaA3_normPolynomial_of_core R3C.gap_rumely_proved gN)
    (R3B.gap_Lemma310_proof_of_CRT gC)
    R3C.gap_rumely_proved R3C.gap_siegel4_proved R3C.gap_prop42_denef_proved
    R3D.gap_prop42_formalGroupCore_proved hA K

end R3Full
end H10NumberFields

#print axioms H10NumberFields.R3Full.undecidable
