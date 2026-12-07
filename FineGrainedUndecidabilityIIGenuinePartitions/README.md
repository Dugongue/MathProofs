# Fine-grained undecidability in algebra and logic. Part II: Genuine partitions

**Status: written synthesis with proofs or exact pointers; the underlying packages were internally audited by adversarial re-derivation on 2026-12-07 (Section 13 of Proof.md lists what changed); not human-reviewed.** The audited core is extracted in four standalone papers: HilbertTenthIndexSetsAndDegreeSpectra, HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete, UniformVersusFixedShapeHilbertTenth, and ConditionalReductionsInDiophantineUndecidability (all conditional results, each as an explicit implication). "BB" means assuming Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in Q. Results on product systems are conditional on Sun's universal system (arXiv 2609.01594).

Full text: [Proof.md](Proof.md). Part I: [FineGrainedUndecidabilityICollapseTheorem](../FineGrainedUndecidabilityICollapseTheorem/).

## Question

Part I shows that degree, generic behaviour, randomness, information, instance profiles and provable completeness do not rank creative Diophantine problems. Which partitions of undecidable problems are real?

## Answer: five axes

| Axis | Main statement | Status |
|---|---|---|
| Ladder above Σ₁ | Π₁, D₂, Π₂, Σ₂, Σ₃, Σ₄ rungs realised by natural questions (value-set counts, inclusion of Diophantine sets, "H10 decidable" and "H10 Turing complete" over computable fields); solution counts reach Π₂ / D₂ only via finite-fold / single-fold representations; function rings bounded only by Σ¹₁ | PROVED; counts CONDITIONAL; Σ¹₁ OPEN |
| Below 0′ | H10 over computable fields realises exactly the c.e. degrees; 1-degrees are those of positive Boolean closures; algebraic fields sit between Root(K) and its jump, at the bottom generically; arithmetic rings (subrings of Q under BB, rings of integers) are all complete | PROVED (BB where stated) |
| Source | arithmetic (models Z) vs Galois (pseudo-finite / PAC: simple theory, no interpretation of Z) vs residue inheritance vs topological; separated at the same Turing degree 0′ | PROVED; residue mechanism for non-henselian fields OPEN |
| Uniform vs fixed shape | Σ₁-complete but non-uniform H10 (every fragment decidable); fixed-shape generic decidability at universal shapes and for product systems outside a middle band; undecidability locus is a cone | PROVED (modulo the quoted inhomogeneous Birch theorem) |
| Thresholds | seven laws; undecidability and completeness thresholds can differ by any amount; table of known thresholds | PROVED |

Supplied here: common definitions; a dependency graph of all theorems with every conditional input marked; a 22-row problem × invariant table with every cell PROVED / CONDITIONAL / OPEN / n/a; positioning against Poonen, Shlapentokh, Koenigsmann, Pasten, Eisenträger–Miller–Park–Shlapentokh, Rybalov and Myasnikov, Gasarch, Davis and Matiyasevich; a ranked list of twelve open problems; the status of three parallel follow-up directions (fragment dichotomy, escaping Σ₁, finite-fold representations).

## New statements proved here

- Proposition 2.2: "infinitely many solutions" is Σ₁-hard over every infinite domain (free unknown) and Π₂ over C[z], C(t₁,t₂), R(t), Q((t)) with constants (transfer to computable witness rings).
- Proposition 5.2: over every algebraic extension F_p^{(N)} of a finite field every bounded fragment of H10 is decidable, so the computable fields realising all c.e. degrees are non-uniform.
- Theorem 5.1(b): non-uniform fields have empty undecidability locus at every shape.

The corrections found while cross-checking (C1–C8) are in Part I, §9; those relevant here are applied.

## Open questions (top five of the ranked list)

1. Finite-fold / single-fold Diophantine representations over Z (Π₂ rung for solution counts).
2. Σ₁ versus Σ¹₁ for H10 over C⁰ germs at 0 ∈ R³, C^k rings, entire functions. (Since settled in one case: Σ¹₁-complete for entire functions of two variables with e^{2πiz₁}, e^{2πiz₂} in the language; see AnalyticCompletenessOfDiophantineProblemsInTwoVariables. Plain languages remain open.)
3. Fragment dichotomy over Z: is every fragment decidable or 1-complete?
4. Σ₁-completeness of H10 over every number field.
5. A finitely generated or otherwise natural ring with H10 of intermediate degree.

## Credits

Davis; Matiyasevich; Soare; Calvert; Friedman–Stanley; Poonen; Shlapentokh; Koenigsmann; Pasten; Eisenträger–Miller–Park–Shlapentokh; Kramer–Miller; Miller; Jarden–Shlapentokh; Kapovich–Miasnikov–Schupp–Shpilrain; Myasnikov–Rybalov; Rybalov; Gasarch; Fried–Jarden; Lang–Weil; Cafure–Matera; Ax; Hrushovski; Chatzidakis–van den Dries–Macintyre; Shelah; Chernikov–Hils; Anscombe–Fehm; Fehm; Pop; Birch; Schmidt; Siegel; Grunewald–Segal; Jones; Sun; Denef; Kim–Roush; Pheidas; Videla; Eisenträger; Demeyer; Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman; Bhargava–Burungale; Miller–Shlapentokh; Cantone–Omodeo; Coste–Ruiz–Shiota; Artin; Fefferman–Kollár; Novikov; Boone.
