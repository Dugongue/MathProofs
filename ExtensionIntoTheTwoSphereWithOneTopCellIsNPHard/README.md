# Extension into S² with one top cell is NP-hard

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Question

An earlier package showed that extending a map A → S² over a 4-dimensional pair with one relative top cell is equivalent to solving one integer quadratic equation, and is therefore decidable. Unrestricted 4-dimensional extension into S² is undecidable (Čadek–Krčál–Matoušek–Vokřínek–Wagner). What is the feasible complexity of the decidable one-top-cell case?

## Results

| # | Statement | Status |
|---|---|---|
| A | One-top-cell extension into S² (simplicial input, H⁴(X, A) cyclic) reduces in polynomial time to one quadratic equation with binary coefficients | PROVED, using the cited polynomial-time obstruction computation of Čadek et al. |
| B | One quadratic equation with unary coefficients reduces in polynomial time to one-top-cell extension into S², with H⁴(X, A) ≅ Z | PROVED |
| C1 | One-top-cell extension into S² is NP-hard (deterministic many-one), already with H⁴(X, A) ≅ Z | PROVED |
| C2 | Counting the cohomology classes g*(ι) realised by extensions is #P-hard (parsimonious from #X3C) | PROVED (uses the cited parsimonious #P-completeness of #X3C) |
| C3 | One-top-cell extension into CP² is NP-hard; its decidability is equivalent to the cubic case of Hilbert's tenth problem | PROVED (equivalence from the earlier package) |
| – | Dimension ≤ 3: in P | PROVED (linear algebra) |
| ? | Is one-top-cell extension into S² in NP? It is if one quadratic equation in many unknowns (binary coefficients) is in NP | OPEN |

**Threshold table for maps into S²:**
- dim ≤ 3: P;
- dim 4 with one top cell: decidable and NP-hard;
- dim 4 with s top cells: NP-hard for every s, undecidable for large s.

## Known versus new

The equivalence with single quadratic equations, the decidability (Siegel; Grunewald–Segal) and the undecidability of unrestricted extension (Čadek et al.) are known. NP-hardness and #P-hardness of the one-top-cell case, and the polynomial-size simplicial realisation, were not found in the literature.

## Weakest step

Theorem A cites the polynomial-time computability, in fixed dimension, of the primary obstruction o(u₀) (Čadek et al.). The hardness results (B, C) do not use it.

## Open questions

1. Is a single quadratic Diophantine equation in many unknowns, with binary coefficients, in NP? Lagarias settled two unknowns.
2. Are the unary- and binary-coefficient versions equivalent?
3. Counting homotopy classes (not cohomology classes) of extensions: each realised class carries one or two homotopy classes, through H⁴(X, A; Z/2).

## Credits

M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner; C. L. Siegel; F. Grunewald and D. Segal; J. C. Lagarias; K. Manders and L. Adleman; R. M. Karp; H. B. Hunt III, M. V. Marathe, V. Radhakrishnan and R. E. Stearns.
