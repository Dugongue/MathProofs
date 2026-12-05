# Problem classes: four further laws

**Status: informal written proofs, for review. Not independently audited, not formalised. No computation was used.** Each file tags its items PROVED, PARTIAL, KILLED, KNOWN or OPEN. Citations marked (recall) were not re-read against the source.

This folder continues [Problem classes over a common domain](../ProblemClassesOverACommonDomain/Proof.md) and its [tractable regions](../ProblemClassesOverACommonDomain/TractableRegions.md). In that framework a counting problem is a character of a probe monoid, its coordinates are its values on probes, and the tractable problems lie on a face cut out by non-negative deficiencies.

Here the framework is crossed with four recent folders of this repository:
- [DefectOrderLaw](../DefectOrderLaw/README.md);
- [FourierSquareSpectra](../FourierSquareSpectra/README.md);
- [WeakETHHighGirth](../WeakETHHighGirth/README.md);
- [CombinatorialProofTransfers](../CombinatorialProofTransfers/README.md).

## Results

| File | Main statement | Status |
|---|---|---|
| [CycleWeightedPermanents.md](CycleWeightedPermanents.md) | Permanents with multiplicative cycle weights f form a counting class under block-diagonal sum. **Dichotomy:** FP iff f(k) = −(−c)^k for all k ≥ 2 (a rescaled determinant), otherwise #P-hard on 0/1 zero-diagonal matrices. **Face:** the tractable set is cut out by the linear deficiencies f(k)f(l) + f(k+l) = 0, read off one 0/1 probe each. **Defect:** inside the class the defect is 0 or at least ⌊n/k⌋, with no intermediate dial. **Mixtures:** a fixed finite mixture of class members never cancels hardness. The cancelling immanant sum of DefectOrderLaw is a sum of n+1 tractable class members, and cancellation only appears in the immanant basis. | PROVED modulo a density hypothesis that holds for exponential-polynomial f. Hardness at negative-integer cycle weights uses Mertens–Moore's fermionant theorem: #P-hard for −D with D ≥ 3, only ⊕P-hard at D = 2 (their open conjecture), see the review note in the file |
| [SmithCountsAndTheFace.md](SmithCountsAndTheFace.md) | **Integrality law:** a count given by one local linear system over a finite abelian group satisfies f(X)f(X+t₀+t₁) / (f(X+t₀)f(X+t₁)) ∈ ℤ₊, a group index. **Separation:** tractable coset counting over S₃ has this ratio equal to 3/2, so the tractable face is strictly larger than the "single Smith count" functions, and the relational face is larger than the homotopy face in this sense. **Layered formula:** on the face, counts are bounded sums of local Smith orders divided by obstruction indices; in homotopy the indices are trivial on all probes iff the k-invariants vanish. The determinant quotient of prescribed-determinant tensor isomorphism and the spectrum-fibre index of deformed Fourier squares are instances. | Integrality law and separation PROVED; layered formula PARTIAL (solvable groups, abelian groupoids, H-spaces) |
| [HighGirthPhaseDiagram.md](HighGirthPhaseDiagram.md) | **Exact phase diagram** of the high-girth family of WeakETHHighGirth, in the knobs θ = log_N(number of ternary variables) and γ = log_N(girth): exponent s*·min(θ, 1−γ), unconditionally, via a new kernel of size O(cyclomatic number). Girth is free exactly on θ+γ ≤ 1; the published equivalence is one point on the kink line. **Counting** has the same diagram (weighted kernel, transfer matrices, CRT). **Exchange-rate theorem:** projecting an easy part with a near-unanimity polymorphism onto the k variables of the hard part preserves the fine-grained exponent, and an auxiliary-free bounded-arity projection exists iff the easy part has a near-unanimity polymorphism. The Horn and strong 2-CNF backdoor cases are exponent-regime transcriptions of Lampis (arXiv 2407.09683). | PROVED except where marked; XOR easy part PARTIAL |
| [RegularGraphCoordinates.md](RegularGraphCoordinates.md) | **Coordinate ring on d-regular inputs:** the polynomial ring on the order and the counts of connected motifs with all degrees in [2, d], assuming RegularGraphCountIsolation, itself unaudited. On connected d-regular inputs the ring is not polynomial: d-regular motifs become point masses. **Universal law:** on any target set closed under disjoint union, every polynomial relation among connected coordinates is linear, because the Zariski closure of an additive semigroup is a subspace. **d = 2:** indistinguishability by 2-regular probes is equality of nonzero spectra. | PROVED (A, B modulo the cited isolation theorem); d = 3 OPEN |

## What was killed
- "Face counts are Smith counts" in its literal form. It is vacuous when the matrices are only required to be poly-time computable, and false when they are local.
- "Finite defect ⇔ tractable" inside the cycle-weight class: rescaled determinants are tractable with defect ≥ ⌊n/2⌋. The corrected gauge-fixed statement holds.
- "No hardness cancellation inside the closure of a class": Lagrange combinations of n+1 α-permanents give the diagonal product.
- A counting version of the general backdoor exchange rate: #2SAT is #P-complete, so for counting the easy part must be affine.
- A deeper common theorem behind free-loop, graph-exponent and 2-regular cancellation: all three are the change-of-domain theorem of the parent folder.

## Open questions
1. #P-hardness of the fermionant Ferm_2 (conjectured by Mertens and Moore). It is exactly the remaining corner of the cycle-weight dichotomy, and both reductions in the file degenerate there.
2. Whether coset counts over S₃ (or any non-abelian group) are bounded sums of local Smith counts. The integrality law never rules out p-groups.
3. Whether e₂, the exponent of k-variable 3-CNF with a dense 2-CNF part, equals the 3-SAT size exponent; and the exact exchange rate for an XOR easy part.
4. Whether indistinguishability by cubic probes implies cospectrality.

## Notes
- The section on tensor isomorphism in SmithCountsAndTheFace.md refers to a companion note, "CharacterFraming", on prescribed-determinant tensor isomorphism over finite fields that is not yet published here. The section states the hypotheses it uses.

## Credits
Bläser, Dell and Fouz (cover polynomial); Mertens and Moore (fermionant); Crane (α-permanent); Bulatov–Dalmau, Dyer–Richerby, Bulatov–Grohe (counting dichotomies); Baker–Pixley (near-unanimity); Lampis (backdoors and fine-grained exponents); Tovey; Dell–Grohe–Rattan, Roberson and Seppelt (homomorphism indistinguishability). Full references are in the individual files.
