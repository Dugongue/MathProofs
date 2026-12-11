# Record counts for ℤ in ℚ, Hilbert's tenth problem over ℚ, and Busy Beaver independence: index (2026-12-11)

This index compares our results with the record tables kept by the ℤℚ Diophantine Project (E. Glazer's repository `diophantine-z-q` and J. Brox's `diophantine-z-q_improvements`, snapshot of 11 December 2026) and with the "Logical independence" table of the bbchallenge wiki. Six packages came out of the comparison. Two lower a recorded count. The other four are an obstruction, a new regime, a trade-off point and an implication chain.

Status: written proofs, not independently audited, except where stated. Counts use the conventions of the tables they are compared with: definitions count every variable including the input, and undecidability counts existential rational unknowns only.

## Counts that move

| Regime | Recorded | Ours | Package | Status |
|---|---|---|---|---|
| Undecidability over ℚ under ordinary abc, unrestricted degree | 36 | **22**, and Σ⁰₁-complete | [HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns](../HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns/) | Proved from Brox's 3k+8 definition of ℤ^k under abc (with its retained premises) and Sun–Xie 2612.00568 |
| Undecidability over ℚ, no abc, degree independent of the instance (mixed-class / independent poles, general / specified) | 47 / 48 / 49 / 50 | **27 / 28 / 29 / 30** | [UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns](../UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns/) | Proved from the project's direct-index transfers (retained premises) fed the Sun–Xie five-integer source |
| Undecidability over ℚ, degree allowed to grow with the instance | 27 (Sun, arXiv:2610.20691v5; Turing reduction) | 27, upgraded to Σ⁰₁-complete | [HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns](../HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns/) | Proved given Sun's paper; checked against v5 |
| Bilinear systems over ℚ, unknowns in one group | n/a | Σ⁰₁-complete for r ≥ 28; r ≥ 23 under abc | same two packages | Proved, same inputs |

## Counts in regimes the tables do not track

| Statement | Package | Status |
|---|---|---|
| For each consistent T among PA, ZF, NF: an explicit equation, unsolvable if and only if Con(T), that T cannot settle, with **5 unknowns over ℤ** (Carl–Moroz: 4,384,552) and **4 over ℕ** (Matiyasevich–Jones: 9); over ℚ, 87 unknowns explicit. No independence with one unknown, and none at degree ≤ 2 for ZF | [ExplicitFourUnknownEquationsIndependentOfPAZFAndNF](../ExplicitFourUnknownEquationsIndependentOfPAZFAndNF/) | Proved from Sun–Xie's effective construction and Davis's diagonal argument |
| Busy Beaver rows for EFA, SEFA, PRA, Q+IΔ₀+Ω₁: 141 states assuming only Con(PA) (the table has 132 assuming Con(NF)); Z: 159 assuming Con(ZF). No unconditional row can be lowered by reusing an existing machine | [BusyBeaverRowsForWeakArithmeticsDropTo141AssumingOnlyConPA](../BusyBeaverRowsForWeakArithmeticsDropTo141AssumingOnlyConPA/) | Proved; a trade-off point, not a new unconditional row |

## Counts that do not move

| Regime | Recorded | Outcome | Package |
|---|---|---|---|
| Definition of ℤ in ℚ, no added hypothesis | 20 unrestricted, 129 / 138 quartic, width 19 | Unchanged. Obstruction: ℤ is not, up to a finite set, a thin set plus conic-bundle solvability sets; a two-unknown definition would need a genus ≥ 1 fibration with no section | [ConicFibrationsCannotDefineTheIntegersOverQ](../ConicFibrationsCannotDefineTheIntegersOverQ/) |
| Definition of ℤ in ℚ under abc / Alpöge's inputs / WM / OM / LT6 | 11 / 49 / 37; 11 / 43 / 33; 16; 20; 14; 95 | Unchanged. abc over ℚ(√2) implies SD, SD implies OM, OM implies WM; abc implies LT6. So the WM, OM and LT6 rows hold under Alpöge's inputs and are dominated there by 11 / 43 / 33 | [AlpogeInputsImplyTheOddMassHypotheses](../AlpogeInputsImplyTheOddMassHypotheses/) |
| Quartic undecidability transfers | 508; 286 under abc | Unchanged: the Sun–Xie polynomial has no published circuit | none |
| Busy Beaver unconditional rows | NF 132, ZF 159, PA 141 | Unchanged | none |

## Still open
- Fewer than 27 unknowns over ℚ without abc, and fewer than 22 under abc; an explicit family at 27; an effective 22.
- Closing the 16-variable partial detectors: the gap is moving even-depth denominators.
- Whether two unknowns can define ℤ in ℚ (the genus ≥ 1 case), and the analogous obstruction for three unknowns.
- Whether ordinary rational abc implies WM or OM.
- Fewer than 5 unknowns over ℤ for an equation independent of ZF; independence at degree 3; whether PA proves the Sun–Xie representation.
- Whether Q and EFA are equiconsistent in the sense needed to move the Q+IΔ₀+Ω₁ row from 217 to 187.

## Credits
The ℤℚ Diophantine Project contributors (S. Baranczuk, J. Brox, G. Conant, S. Farhangi, C. Freer, J. Freitag, E. Glazer, J. Park, C. Terry), *ℤ is Diophantine in ℚ*, 2026, github.com/elliotglazer/diophantine-z-q and github.com/JoseBrox/diophantine-z-q_improvements; E. Glazer, github.com/elliotglazer/busy-beaver; the bbchallenge wiki; Z.-W. Sun (arXiv:2610.20691); Z.-W. Sun and J. Xie (Hexagon 2612.00568); Sun–Li (Hexagon 2612.00115); M. Bhargava and A. Burungale (arXiv:2611.16130); L. Alpöge et al. (announced results, used as named inputs); M. Carl and B. Moroz; M. Davis; Yu. Matiyasevich and J. Jones.
