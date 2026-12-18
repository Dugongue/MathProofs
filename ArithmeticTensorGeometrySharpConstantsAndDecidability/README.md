# Arithmetic tensor geometry: sharp constants, a better slice-rank exponent, and decidability

*Informal written proofs for review. Not independently audited, no formal verification, no priority claim.*

These four notes work through the textbook *Arithmetic Tensor Geometry Done Right* (an undergraduate introduction, December 2026, [book.pdf](https://perelmanai.github.io/atg/book.pdf)) to OpenAI's November–December 2026 preprints on arithmetic tensor geometry ([openai/math](https://github.com/openai/math), `preprints/`), and combine its lessons with earlier notes in this repository (`ArithmeticTensorBounds`, `ArithmeticTensorEngine`, `ArithmeticTensorFrontiers`, `AnnouncedAbcCrossoverIndexAndDependencyWeb`, `SchanuelConjectureCampaignIndex`, `PadicMultipleReachabilityMeetsFourExponentials`, `PadicMultipleReachabilityAtArbitraryLogRank`).

The preprints' main theorems (abc, ERH for Dedekind zeta functions, weak p-adic Schanuel / Leopoldt, the comparison theorems of *Euclidean geometry in the asymptotic spectrum of tensors* [EG] and *Arithmetic tensor geometry* [AT]) are **announced** results. Every item below says whether it is unconditional or which announced theorem it uses.

## Results

| Note | Main results | Inputs |
|---|---|---|
| [PlanarSpectrumPlacementAndSliceRank](PlanarSpectrumPlacementAndSliceRank.md) | **Slice-rank exponent 1/2 → (3√3−√7)/4 ≈ 0.6376** for the book's Chapter 12 theorem, by packing slices through a weighted Fermat point; and a proof that no triangle placement does better with this method (equilateral is optimal). Euclidean spectral points are bounded by a cut-weighted geometric mean of flattening ranks, so they never certify rank above the largest flattening rank on label-product sums. Group-algebra tensors of nonabelian groups and unit tensors of the same size agree at every Euclidean point yet are strictly ordered. Complete solution of the Chapter 7 placement problem on three sites, with a closed form for arbitrary wire sizes; on k ≥ 4 sites the uniform singleton-cut distribution is not realizable. | [EG] Thm 1.1, [AT] Thm 1.1 for the spectral items; geometry unconditional |
| [ExactConstantsForTheArithmeticBounds](ExactConstantsForTheArithmeticBounds.md) | The two-error rank bound ([AT] Thm 2.1) is **exact at every rational ratio**, via weighted cycles twisted by cyclotomic polynomials. A support form of the slice-rank bound valid for every q with no ratio condition, which removes a hypothesis of Problem 12.3 and improves the second-embedding bound from d^{1/2−o(1)} to d − o(d). Number-field and F_q(t) versions. Problem 12.4 sharpened to the window [(1−o(1))d − 1, d^{1+o(1)}] using 3-AP-free sets. The Smith-factor adelic inequality sharpened by −(λ/2) log r, extended to every number field, constant optimal, equality cases classified. | unconditional |
| [SharpnessOfTheAbcAndERHMechanisms](SharpnessOfTheAbcAndERHMechanisms.md) | At least log₂(1/η) + log₂log₂(1/η) − O(1) exceptional dyadic scales at level η (unconditional), so the triple-exponential count of the abc preprint's Theorem D is far from the truth under a Robert–Stewart–Tenenbaum-type hypothesis; decidability of exceptionality. Exact cut-rank gain of revealing a masked digit under threshold masks (Chapter 16, Problems 16.1, 16.5 in general form). The hidden r-subset test recovers at most |Ab| log C(m,r), only half the true cost in the equilateral picture. | mostly unconditional; one item given abc Thm A |
| [PadicLogarithmsDecidabilityAndUndecidability](PadicLogarithmsDecidabilityAndUndecidability.md) | The theory of Q_p with constants for algebraic numbers and their p-adic logarithms is Turing-equivalent to zero recognition, hence decidable given weak p-adic Schanuel (unconditional in log-rank ≤ 1 via Mahler). p-adic multiple reachability with fixed algebraic source and logarithmic targets is decidable, including the four-exponentials family of an earlier note. **Undecidability for every odd p** with a fixed 13×13 matrix once the source ranges over a one-parameter family: the obstruction is integrality of times, which no transcendence input removes. | given [LG] Thm 1.1 for decidability; undecidability unconditional |

The `.cpp` files are the sanity checks referred to in the notes (C++17); they are checks, not proofs.

## Open questions

Stated at the end of each note. Among them: is the slice-rank exponent (3√3−√7)/4 optimal over multi-site packings; is the number of abc-exceptional scales (2 − o(1)) log₂(1/η) unconditionally; does the masked-digit planar formula hold for the [EG] measurement itself.

## Credits

The framework and all announced theorems are OpenAI's preprints; the pedagogy and problems are those of *Arithmetic Tensor Geometry Done Right*. Classical inputs (Tao's slice-rank lemma, Behrend, Mason–Stothers, Mahler, Macintyre, Matiyasevich–Jones) are cited in the notes. One rectangular matrix-multiplication remark recovers Amanov–van den Berg–Zuiddam (arXiv 2610.30054) and is labelled KNOWN.
