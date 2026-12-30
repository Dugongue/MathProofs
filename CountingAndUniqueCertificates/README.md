# Counting and unique certificates for graph comparisons

These informal, AI-assisted mathematical proofs compare the strength of several unambiguous verification problems. The general questions of graph isomorphism in UP and of unique certification of counting functions remain open here.

**Main distinction.** Even for one explicit polynomial, the constant coefficient can count graph isomorphisms while a seemingly modest additional measurement encodes arbitrary counting problems. Three examples use quite different mechanisms.

| Laurent polynomial | Constant term | Data sufficient for all of $\mathrm{\#P}$ |
| --- | --- | --- |
| [Pinned graph](Pins.md) | Stabilizer count with an image restriction | Support-size masses or a single factorial-weighted square sum |
| [Graph intertwiners](WalkMasks.md) | Graph isomorphism count | Full-support mass or a quadratic moment |
| [Row and column inventories](Inventories.md) | Incidence comparison count | Squared-frequency histogram or factorial-weighted square sum |

For each row, unique evaluation of the constant term on the original combinatorial inputs is equivalent to $\mathrm{GI}\in\mathrm{UP}\cap\mathrm{coUP}$. Unique evaluation of the richer data is equivalent to $\mathrm{PP}=\mathrm{UP}$. The proofs give both reductions in each comparison. They do not establish that the two complexity conditions differ.

## Proof guide

* [Counting and unique evaluation](Counting.md) gives the certificate conventions, closure argument, and coefficient extraction for circuits with unrestricted intermediate cancellation.
* [Transport and two-sided graph isomorphism](Transport.md) handles isometry, incidence structures, stabilizers, split algebras and counts from Euler tours.
* [Overlap and alignment](Alignments.md) treats rectangular supports, distance energies, weighted maps, cyclic words and sign switching.
* [Algebraic comparisons](Algebra.md) gives counting reductions for noninvertible intertwiners, masks, determinant thresholds, frames, intersection tests and meet homomorphisms.
* [Side exchanges and distance histograms](Involutions.md) proves NP-completeness for side-exchanging involutions and for equal scattering traces with unary-bounded positions. It also gives counting reductions for complete packings and discrepancy inventories.
* [Symmetry statistics](Symmetries.md) covers returns to a set, cycle and sign sums, conflict graphs, collision under a fixed noise rate and odd occupancies.
* [Measurement transfer](Measurements.md) explains the effect of heat, wave, oscillator, integral, moment, walk and tensor measurements. It covers arbitrary equivalent circuit presentations with the stated bounds.
* [Off-diagonal observation](Displacements.md) gives a further counting reduction for a binary sign system associated with coordinate algebras.

## How to read the implications

An NP-complete decision test with unique verification of **both** answers would give $\mathrm{NP}=\mathrm{UP}=\mathrm{coUP}$. A counting-hard function with unique exact evaluation would give $\mathrm{PP}=\mathrm{UP}$. In each case the stronger hypothesis conversely supplies the corresponding certificates by the reductions here. Hardness alone gives no unconditional refutation. The one-sided positive orbit question has the precise strength of $\mathrm{GI}\in\mathrm{UP}$ by the two-root construction.

All bounds refer to explicit inputs unless a succinct representation is specified. Counting hardness uses polynomial-time Turing reductions. No priority claim is made.
