# Reverse mathematics of Manin/Lens fibres and dual certificates

A finite checkpoint test, a stationary observation, or a geometric incidence query can stay fixed while the requested output changes its logical strength. These five notes establish the reversals for simultaneous witnesses, classification, measures, strategies, matching and cuts.

| Input and requested output | Strength over \(\mathsf{RCA}_0\) |
| --- | --- |
| A binary checkpoint branch for every mark with exactly one branch per mark | \(\mathsf{WKL}_0\) |
| One Baire lift for each individually nonempty, singleton, or finite marked fibre | Respectively \(\Sigma^1_1\text{-}\mathsf{AC}_0\), unique choice, or finite choice |
| Complete finite catalogues when counts are supplied, or when only a bound of two and a default are given | Respectively unique choice and \(\mathsf{ATR}_0\) |
| One label per Baire section, with exactly one available, at most one available, or with a lift also required in the total case | Respectively \(\Delta^1_1\text{-}\mathsf{CA}_0\), \(\mathsf{ATR}_0\), or \(\Sigma^1_1\text{-}\mathsf{AC}_0\) |
| A stationary law on one tree mark with preassigned positive masses on all tagged sections | The corresponding simultaneous branch-choice scheme |
| A stationary law positive on every feasible cylinder, even with a default orbit supplied | \(\Pi^1_1\text{-}\mathsf{CA}_0\) |
| An atomless exact law on an uncountable marked fibre, or an atomless law positive on every perfect cone with one fixed perfect component supplied | Respectively \(\mathsf{ATR}_0\) and \(\Pi^1_1\text{-}\mathsf{CA}_0\) |
| Positive-reference exact observation for fixed Hopf dynamics, with arbitrary weak cylinder access to the raw reference | \(2\text{-}\mathsf{WWKL}\) |
| The same positive-reference task with a finite list of possible delimiter-boundary atoms, or with a fully supplied finite atomic reference | Respectively \(\mathsf{WWKL}_0\) and \(\mathsf{B}\Sigma^0_2\) |
| Normalized conditional law of a positive open-row intersection with exact total reference mass \(1/2\) supplied | \(\mathsf{ACA}_0\) |
| Open checkpoint determinacy, or its complete winning-position set | Respectively \(\mathsf{ATR}_0\) and \(\Pi^1_1\text{-}\mathsf{CA}_0\) |
| Relative least lift with a literal default supplied | \(\mathsf{TLPP}_0\) |
| Binary checkpoint open determinacy, or its complete winning-position set | Respectively \(\mathsf{WKL}_0\) and \(\mathsf{ACA}_0\) |
| Ordinary König pairs, or extended demand covers, with complete neighbour bounds | Respectively \(\mathsf{WKL}_0\) and \(\mathsf{ACA}_0\), already on degree-two path forests |
| An ordinary König cover on disjoint paths with three or five vertices, supplied by adjacency alone | \(\mathsf{ACA}_0\) |
| Exact finite-value Menger packing and separator, for one web, finitely many variable rows, or a countable sequence | Respectively \(\mathsf{RCA}_0\) suffices, \(\mathsf{B}\Sigma^0_2\), and \(\mathsf{ACA}_0\) |

## Proofs

- [Fibre choice](FibreChoice.md) gives explicit compact and Baire reversals, exclusive label reporting, and exact finite catalogues. The exact-count premise lets unique choice list a finite fibre. Without counts, the catalogue principle reaches arithmetical transfinite recursion even with a known default and at most two lifts.
- [Stationary populations](StationaryPopulations.md) proves the tagged law theorem and the two positivity characterizations. It makes the passage from stationary law to branches and perfect splitting families explicit in the base theory.
- [Positive measure choice](MeasureChoice.md) compiles general positive open-test intersections into the original forbidden-prefix Hopf observer. It identifies the separate roles of the reference code, the delimiter boundary, and explicit finite atomic support.
- [Checkpoint games](OpenGames.md) treats open strategies, the global winning-region output and stronger payoff rules on a fixed finite-register monitor.
- [Graph duality](GraphDuality.md) gives bounded-neighbour ordinary and extended König theorems, finite-value Menger reversals, and a single classical degree-two Manin incidence graph whose ordinary pair is computable and whose extended cover has no hyperarithmetic realization.

The equivalences are at the level of specified second-order codes. The finite-register monitor and the fixed Hopf dynamics are explicit. The projective degree-two incidence realization applies to the indicated ordinary computable instance, subject to the rational-integrality input stated in the proof. The notes credit the standard reverse-mathematical theorems used in the reductions. [Manin/Lens manuscript](https://hexagonmath.org/2612.00539v1)

The full reversals have written proofs. [Finite calculations in Lean](FinitePopulationChecks.md) checks the dyadic total-weight identity, positive intersection under a covering inequality, and extraction of a positive member from a finite sum.
