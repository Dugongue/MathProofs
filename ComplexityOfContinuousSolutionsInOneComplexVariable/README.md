# The complexity of Hilbert's tenth problem for continuous functions of one complex variable

**Status: written proof, not independently audited.**

Hilbert's tenth problem over the ring of continuous functions C → C (with the constant z) is decidable by an earlier package (ContinuousComplexFunctionsOneVariable), with no complexity bound. A system is solvable there iff the projection of its zero set to the z-line has a continuous section.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The decision procedure runs in deterministic doubly exponential time: H10 over C(C, C) is in 2-EXPTIME | PROVED, given the correctness of the earlier decision procedure |
| 2 | Two-point connectivity of complex varieties (are two given integer points in the same connected component of Z(G)?) reduces to H10 over C(C, C) (and over smooth functions) | PROVED |
| 3 | Two-point connectivity is NP-hard | PROVED |
| 4 | H10 over C(C, C) is PSPACE-hard if two-point connectivity is (connectedness itself is PSPACE-hard by Scheiblechner) | CONDITIONAL |
| 5 | Smooth and real-analytic functions: HN-hard; no complexity bound for their decision procedures | lower bound PROVED; upper bound OPEN |

The known lower bound was hardness for Hilbert's Nullstellensatz problem (NP-hard; in AM from the announced extended Riemann hypothesis). Item 2 is a second, genuinely topological source of hardness: the section must travel inside the fibre from one prescribed value to another.

## Known versus new

Known: decidability (earlier packages), doubly exponential algorithms for Gröbner bases, Whitney stratification (Mostowski–Rannou) and cylindrical algebraic decomposition (Collins), PSPACE-hardness of connectedness of complex varieties (Scheiblechner). Not found in the literature: items 1–3 as statements about this ring (light search).

## Weakest step

Item 1 inherits the correctness of the earlier decision procedure (its own weakest steps are a collar retraction and the constancy of Milnor data along strata) and uses the Mostowski–Rannou bound for a stratification of the closure adapted to the open part, not re-derived.

## Open questions

1. EXPSPACE, EXPTIME, PSPACE? PSPACE-hard? coNP-hard?
2. Is two-point connectivity of complex varieties PSPACE-hard (does Scheiblechner's subspace-arrangement construction give it)?
3. Complexity of the smooth and real-analytic procedures (effective Artin approximation in the local germ step).
4. Continuous germs at points of local dimension ≤ 2: the same bookkeeping should give 2-EXPTIME; not written out.

## Credits

T. Mostowski, E. Rannou (Whitney stratification complexity); G. E. Collins (cylindrical algebraic decomposition); J. T. Schwartz, M. Sharir (connectivity via CAD); T. W. Dubé, E. Mayr, A. Meyer (Gröbner basis degree bounds); P. Scheiblechner (connectedness is PSPACE-hard); Lê Dũng Tráng, J.-L. Verdier, R. Thom, J. Mather (fibration theorems used by the decision procedure).
