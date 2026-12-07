# Fine-grained undecidability in algebra and logic. Part I: the Collapse Theorem

**Status: written synthesis with proofs or exact pointers; the underlying packages were internally audited by adversarial re-derivation on 2026-12-07 (Section 9a of Proof.md); not human-reviewed.** The audit changed parts A1, A3 and A4 as shown in the table below. Results marked "assuming Bhargava–Burungale (arXiv 2611.16130)" use that Z is Diophantine in Q; results on product systems are conditional on Sun's universal system (arXiv 2609.01594).

Full text: [Proof.md](Proof.md). Part II: [FineGrainedUndecidabilityIIGenuinePartitions](../FineGrainedUndecidabilityIIGenuinePartitions/).

## Question

Undecidable Diophantine-type problems (Hilbert's tenth problem over Z, rings of integers, Q, function fields, function rings, product-system fragments, mapping-degree sets) look very different. Is any standard measure of "how undecidable" able to rank them?

## Answer

On the creative problems, no. One theorem (Theorem A) with nine parts, each with exact scope, and an accounting (Theorem B) of which input each part needs.

| Part | Candidate tier | Collapse | Input needed |
|---|---|---|---|
| A1 | 1-, m-, tt-, T-degree, computable isomorphism type | every creative problem ≅ halting set | M1: Myhill (padding not needed) |
| A2 | generic / coarse / density behaviour (constructed encodings only; nothing is claimed for standard coefficient-list encodings) | every c.e. profile occurs under some encoding; a c.e. problem has this property iff it is creative | M1 (cylinder spectrum) |
| A3 | hard cores | no c.e. family is one (non-c.e. hard sets of no-instances do exist) | only "c.e." |
| A4 | randomness of the solvability probability Ω | left-c.e., Turing-equivalent to the problem, never random when the code has computable measure | only "c.e." + Kučera–Slaman; known in substance (Bienvenu–Downey 2009) |
| A5 | information content of answer sequences | supremum exactly 2 log n | M1 (m-degree invariant) |
| A6 | which no-instances a theory refutes | pairs (P, refuted part) are effectively inseparable, all computably isomorphic | M2: Muchnik–Smullyan + a provable backward half (precise hypothesis given; false without it) |
| A7 | weakest theory proving completeness | a property of the definition; only Π₂ strength matters | M3: Gödel II + conservation |
| A8 | independence by forcing | decidability statements are absolute | Mostowski / Shoenfield |
| A9 | Diophantine reducibility among listable rings | one top class | Pasten |

Mechanism accounting (Theorem B): A1, A2, A5 follow from one mechanism, computable isomorphism of cylinders; A3, A4 hold for every c.e. problem, including intermediate degrees, so they are not about completeness; A6 needs the pair version plus provability; A7 is about definitions, not sets.

What survives each collapse (Section 7): degrees below 0′ over computable fields; levels above Σ₁; generic decidability at a fixed shape and the undecidability locus; uniformity of templates; the source of undecidability; ε₀ ranks of single instances; definitions of one set needing different strengths.

## Corrections found while unifying (Section 9)

- C1: "H10(Z) is uniform with 11 unknowns and degree 4" is overstated; the 11-unknown and degree-4 fragments are separately Σ₁-hard.
- C2: "residue inheritance is redundant" is proved for henselian fields; for non-henselian fields between Q and Q((t)) the mechanism is undetermined.
- C3: the C[z] fibre-dimension-2 stratum is at least as hard as integer points on plane curves, not known equivalent.
- C4: transfer of hardness along linked models needs algebraic parameters for parameter-free H10.
- C5: the instance-profile collapse needs a T-provable backward half (exact cases listed).
- C6–C8: clarifications and flagged dependencies (Nash/continuous interval, degree-set uniformity, Coste–Ruiz–Shiota approximation).

## Known versus new

Each ingredient is classical or proved in the cited repository packages. New here: the unified statement with exact scope, the mechanism accounting, Corollary 6.1 (which collapses persist at intermediate degrees), the precise provability hypothesis of A6 for the stock (Proposition 5.2), and the corrections. The one new theorem found while unifying (exact encoding spectra of cylinders) has its own package: [EncodingSpectraOfCylinders](../EncodingSpectraOfCylinders/).

## Open questions

1. Absolutely generically undecidable encodings of non-creative cylinders.
2. Information profiles of H10 at intermediate degrees.
3. Con(T) versus uniform Σ₁-reflection as the cost of reducing H10 to "T proves solvable".
4. EA-provable completeness of the whole stock (a case of Friedman's conjecture).
5. Σ₁ upper bounds for C⁰ germs at 0 ∈ R³, C^k rings and entire functions; failure would create a tier above Σ₁ where the collapse does not apply.

## Credits

Myhill; Muchnik; Smullyan; Rogers; Post; Davis, Putnam, Robinson, Matiyasevich; Jones; Sun; Barzdin; Kummer; Kučera–Slaman; Chaitin; Jockusch–Schupp; Downey; Hirschfeldt; McNicholl; Astor; Kapovich–Miasnikov–Schupp–Shpilrain; Rybalov; Gödel; Schmerl; Beklemishev; Shavrukov–Visser; Friedman; Sieg; Parsons; Harrington; Mostowski; Shoenfield; Pasten; Poonen; Shlapentokh; Koenigsmann; Gasarch; Denef; Kim–Roush; Pheidas; Videla; Eisenträger; Demeyer; Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman; Bhargava–Burungale; Anscombe–Fehm; Coste–Ruiz–Shiota; Novikov; Boone.
