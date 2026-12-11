# Crossovers with E. Glazer's research programme: index

This index gathers the packages that set our results against E. Glazer's public research repositories: the ℤℚ Diophantine Project, Busy Beaver independence, Hadwiger–Nelson, Erdős problem #501 and ternary Goldbach.

Status: written proofs, not independently audited. Scores are our own estimates on a 1–10 scale.

## Did any of this improve a number Glazer is pursuing?

| Target in his programme | His (or the project's) best | Ours | Regime |
|---|---|---|---|
| Undecidability of H10(ℚ), existential unknowns, uniform degree | 47 | **27** | unconditional (uses the Sun–Xie and Sun preprints as named inputs) |
| Undecidability of H10(ℚ) under abc | 36 | **22** | abc |
| Explicit ℚ-equation equivalent to ¬Con(T) | no entry | 87 explicit; **27** with Alpöge et al.'s announced effective Faltings/Mordell | unconditional / announced inputs |
| Explicit ℤ-equation equivalent to ¬Con(T) | 4,384,552 (Carl–Moroz) | **5** (ℕ: 4) | Sun–Xie named input |
| Literal definition of ℤ in ℚ | 20 / 129 quartic | unchanged; obstruction: conic fibrations cannot define ℤ | unconditional |
| Busy Beaver state counts NF 132 / ZF 159 / PA 141 | as listed | unchanged | — |
| Busy Beaver, weaker arithmetics and large-cardinal rows | 187–450 | conditional entries 141 (Con(PA)), 276 (Con(ZFC+I3)), 181 (Con(n-Mahlo)) | stronger consistency assumed |
| Hadwiger–Nelson, size of a 6-chromatic unit-distance graph | < TREE(3) | no better bound; the extraction needs only ACA, and the residual question is Π⁰₁ | — |
| Erdős #501 | open | the countable case holds iff ¬CH; fails under MA and in the Cohen model; no Σ¹₂ / Π¹₂ equivalent | ZFC |

Headline: the unconditional undecidability count over ℚ falls from 47 to 27, and the abc count from 36 to 22. The project's central definition records (20 / 129) and the unconditional Busy Beaver rows are unchanged.

## Packages

### Diophantine definitions and undecidability
- [UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns](../UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns/): rows 47/48/49/50 become 27/28/29/30.
- [HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns](../HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns/): 36 becomes 22 under abc.
- [ConicFibrationsCannotDefineTheIntegersOverQ](../ConicFibrationsCannotDefineTheIntegersOverQ/): an obstruction to few-unknown definitions.
- [AlpogeInputsImplyTheOddMassHypotheses](../AlpogeInputsImplyTheOddMassHypotheses/)
- [TwentySevenUnknownRationalReductionIsExplicitUnderAnnouncedEffectiveFaltingsAndMordell](../TwentySevenUnknownRationalReductionIsExplicitUnderAnnouncedEffectiveFaltingsAndMordell/): explicit 27; ternary Goldbach and explicit Vinogradov give no effective gain.
- [DiophantineAndBusyBeaverRecordCountsIndex](../DiophantineAndBusyBeaverRecordCountsIndex/): the earlier record-count index.

### Independence and Busy Beaver
- [ExplicitFourUnknownEquationsIndependentOfPAZFAndNF](../ExplicitFourUnknownEquationsIndependentOfPAZFAndNF/)
- [BusyBeaverRowsForWeakArithmeticsDropTo141AssumingOnlyConPA](../BusyBeaverRowsForWeakArithmeticsDropTo141AssumingOnlyConPA/)
- [LargeCardinalBusyBeaverRowsDropTo276And181UnderStrongerConsistency](../LargeCardinalBusyBeaverRowsDropTo276And181UnderStrongerConsistency/)

### Combinatorics and set theory
- [HadwigerNelsonResidualQuestionIsPi01AndTree3ExtractionNeedsOnlyACA](../HadwigerNelsonResidualQuestionIsPi01AndTree3ExtractionNeedsOnlyACA/)
- [Erdos501CountableCaseIsNotCHAndFailsWheneverNonNIsContinuum](../Erdos501CountableCaseIsNotCHAndFailsWheneverNonNIsContinuum/)

## Open questions
- Define ℤ in ℚ with fewer than 20 unknowns, unconditionally. The 16-variable partial detectors miss moving primes at even depth.
- Prove undecidability over ℚ with fewer than 27 unknowns unconditionally, or give an explicit 27 without announced inputs.
- Lower any unconditional Busy Beaver row. The barrier: a transfer fails when the two theories prove each other's consistency.
- Give a primitive-recursive or tower bound for Glazer's 6-chromatic graph.
- Erdős #501: is it consistent with a continuum of at least ℵ₃?

## Credits
E. Glazer (repositories diophantine-z-q, busy-beaver, hadwiger-nelson-tree3, ternary-goldbach, k215-pa, k230-rocq, nf-not-wpp, definable-saturated, erdos501); J. Brox and the ℤℚ Diophantine Project; the bbchallenge wiki; Z.-W. Sun, Sun–Li and Sun–Xie; Bhargava–Burungale; Alpöge et al.; Carl–Moroz; Hechler; Woodall; Madore.
