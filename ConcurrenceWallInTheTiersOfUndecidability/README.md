# The concurrence wall in the tiers of undecidability

**Status: informal, not independently audited.** Proofs in [Proof.md](Proof.md).

Is the concurrence degree of the master theorem (`aa09927`, `f85aaa9`) a new way to rank
undecidable problems, or one of the five axes that survived the tiers analysis (ladder above
`Σ₁`, below `0′`, source, uniform versus fixed shape, thresholds; `09a6809`)? Answer: it is a
two-valued *threshold*, and the wall itself is transparent — it carries exactly the
position of Hilbert's tenth problem over the field on every axis, including non-uniform and
non-arithmetic positions.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Filtered equivalence.** For every field `k`, computable size-controlled reductions, independent of `k`, both ways between finite incidence systems and polynomial systems: `Real_k^{Δ≥3} ≡_m Real_k ≡_m H10(k)`, with bounded size ↔ bounded number of unknowns and degree. | proved |
| 2 | **Transparency.** Concurrence degree is a presentation invariant, not a set invariant: `Real_k^{Δ≥3}` has the degree, ladder level, uniformity and source of `H10(k)`; when `H10(k)` is 1-complete it is computably isomorphic to the halting set. | proved |
| 3 | **Every c.e. degree is a wall height.** Over computable fields the degrees of `Real_K^{Δ≥3}` are exactly the c.e. Turing degrees, with `Real_K^{Δ≤2}` decidable. | proved (from `5f66670`) |
| 4 | **A soft wall without arithmetic.** Over a computable pseudo-finite field (`df6a4ff`), degree-3 realisability is 1-complete, every bounded-size piece is decidable, and the field interprets no `ℤ`. The base census "the only road is the von Staudt road" holds for geometry, but the undecidability behind the wall comes from the field (Galois data here, not integers). | proved (from cited results) |
| 5 | **Threshold law.** For infinite `k` the threshold is `3` or `∞`, and `3` iff `H10(k)` is undecidable, so `θ(ℚ) = 3` by Bhargava–Burungale (arXiv:2611.16130); finite fields `∞`; for periodic chains `3` iff `H10(k^ℕ, σ)` undecidable, so `θ(ℝ) = ∞` but `θ^per(ℝ) = 3`. | proved |
| 6 | Bounded point-degree: an absolute bound on `Δ` suffices to carry `H10(k)`. | sketch |

## Open questions

1. A natural field with a soft concurrence wall (equivalent to the fragment-dichotomy question for that field).
2. The least configuration size undecidable over `ℚ(t)`, and over `ℚ` (such a size exists over `ℚ` unconditionally, by Bhargava–Burungale).
3. Is `ℚ_p` a field with no wall for finite configurations but a wall for periodic ones?
4. Does point-degree exactly 3 carry `H10(k)`?

## Credits

von Staudt; Sturmfels (1987); Myhill (1955); Sun; Bhargava–Burungale (arXiv:2611.16130: `ℤ` is Diophantine in `ℚ`, so `H10(ℚ)` is undecidable).
Prior packages: InfiniteConcurrenceAnalyticalHierarchy `fd386c0`,
GodelianConfigurationsAtConcurrenceThree `f26e069`, HilbertTenthDegreesOfComputableFields
`5f66670`, GaloisSourcesOfUndecidability `a996de0`, UniformVersusFixedShapeHilbertTenth
`df6a4ff`, FineGrainedUndecidabilityIIGenuinePartitions `09a6809`,
InstanceProfilesOfUndecidableProblems `c925d8f`, MyhillCollapseForDiophantineProblems `5530c26`,
RealisabilityRecognitionDichotomy `f85aaa9`, ConcurrenceDegreeMasterTheorem `aa09927`,
GenericityAndScopeBelowTheConcurrenceWall `c311205`.

Co-Authored-By: Claude Opus 5.5 &lt;noreply@anthropic.com&gt;
