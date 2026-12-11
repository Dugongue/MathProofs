# Crossover with the solved-conjectures collection: index

Four packages crossing recent entries of the public collection github.com/1337isnot1337/solved-conjectures (curated by C. Davis and GPT-6.2 Astra) with the Manin 7.2 / decidability-frontier programme (D. Ganz, Hexagon 2612.00484, 2612.00860).

Status: written proofs, not independently audited. Collection entries are used as named inputs with their own verification labels.

| Package | Collection entry (label) | Main result | Status |
|---|---|---|---|
| [ShiftedLonelyRunnerMinimumIsAttainedRationalAndComputable](../ShiftedLonelyRunnerMinimumIsAttainedRationalAndComputable/) | shifted-lonely-runner-counterexamples (Lean) | Zhang's Γ(n) is attained, rational, and a computable real; ε-finite checking with explicit speed bound | PROVED; exact decidability of Γ(n) = 1/(n+1) OPEN |
| [PJordanExponentsFillOneToTwoWithExoticValuesAboveTwo](../PJordanExponentsFillOneToTwoWithExoticValuesAboveTwo/) | shramov-kourovka-21-121b-p-jordan (written) | p-Jordan exponents: −∞ or in [1,3]; every e ∈ [1,2] occurs; irrational exponents in (2,3) for p = 2; admissibility undecidable for f.p. groups | PROVED; E_p ∩ (2,3) for odd p OPEN |
| [LowerOrientedGeneralPositionEveryValueNPCompleteCountingSharpP](../LowerOrientedGeneralPositionEveryValueNPCompleteCountingSharpP/) | lower-oriented-general-position-np-hardness (written) | gp→ ≤ k and gp→ = k NP-complete for every fixed k ≥ 2 on planar bipartite graphs; counting #P-complete; no ratio < 3/2 unless P = NP | PROVED; Σ₂ᵖ-completeness OPEN |
| [PerturbedQuadraticValueSetsAreMultiplicativelyPrimitive](../PerturbedQuadraticValueSetsAreMultiplicativelyPrimitive/) | hajdu-sarkozy-shifted-power-perturbations (Lean), filipin-fujita-jurasic-triangular-dn-quadruples (written) | o(√X)-perturbations of quadratic value sets with nonzero discriminant are totally m-primitive; covers D(n)-shift sets | PROVED; Manin universality of D(n)-labelling systems OPEN |

## Open questions
- Is deciding Γ(n) = 1/(n+1) (the shifted lonely runner bound) decidable?
- Is E_p ∩ (2,3) empty for odd p? Is the p-Jordan exponent of a finitely presented group computable?
- Is the lower oriented general position problem with k in the input Σ₂ᵖ-complete?
- Are D(n)-graph labelling systems with constants c.e.-universal via Manin 7.2?

## Credits
Collection entries and their authors as credited in github.com/1337isnot1337/solved-conjectures; Kinyon–Urban for the A₅ p-Jordan value; Manin 7.2 and the decidability frontier: D. Ganz, Hexagon 2612.00484, 2612.00860.
