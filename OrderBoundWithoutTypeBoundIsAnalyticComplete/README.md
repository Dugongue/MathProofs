# OrderBoundWithoutTypeBoundIsAnalyticComplete

**Status: written proof, not independently audited.** Builds on two earlier packages of this repository (the Σ¹₁-completeness theorem for entire functions on C² and the Σ⁰₂ ceiling for growth rings). Light literature search (December 2026): no complexity classification of these problems was found beyond the undecidability results cited below.

## Question

Over entire functions on C² with the constants z_1, z_2, e^{2πiz_1}, e^{2πiz_2}, solvability of polynomial systems is Σ¹₁-complete. Any growth bound of finite order *with finite type* (or order < ρ, or finite order) drops it to Σ⁰₂. What happens for H^ρ, the functions of order at most ρ with arbitrary type, the setting of Pasten's undecidability theorem? It is an intersection of Σ⁰₂ rings but is not σ-compact.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For every integer ρ ≥ 1, H10 over H^ρ(C²) with z_1, z_2, e^{2πiz_1}, e^{2πiz_2} is Σ¹₁-complete | PROVED |
| Lemma 2.1 | Recurring runs of nondeterministic counter machines (some run visits the start state infinitely often) are Σ¹₁-complete | PROVED (Harel's recurring problem, direct proof) |
| Lemma 3.1 | A "ballast" register, driven by polynomial transitions with small witnesses, has size exp(n^{ρ + 1/(Z+1)}) if the start state is visited only Z times, and exp(n^{ρ+o(1)}) if it is visited infinitely often | PROVED |
| Rem 2 | Non-integer rational ρ > 1 | sketched, not written out |
| | One variable: level of H10 over H^ρ(C) with z (undecidable by Pasten) | OPEN |

## The picture

| Ring of entire functions on C² (language z_j, e^{2πiz_j}) | Level |
|---|---|
| all entire functions | Σ¹₁-complete |
| order ≤ ρ, arbitrary type (ρ ≥ 1 integer) | **Σ¹₁-complete** (this package) |
| order ≤ ρ, finite type; order < ρ; finite order; exponential type | Σ⁰₂-complete |

The type bound, not the order bound, makes the problem arithmetical. Without a type bound each solution picks its own rate ε_n → 0 in log|F| ≤ |z|^{ρ+ε}, and this freedom encodes a Büchi condition. A register whose size is exp(n^{ρ + 1/(Z+1)}) after Z visits stays of order ≤ ρ exactly when the visits never stop.

## Method

Lines z_2 = n carry integer data coupled from line n to line n + 1, as in the earlier packages: a run of a nondeterministic counter machine, a visit counter ζ, and a schedule counter m that increments when n reaches (m + 1)^{ζ+1}. A chain of ballast registers B^{(0)} = 2^{m+1} and B^{(k)}_{n+1} = B^{(k)}_n B^{(k−1)}_n reaches size exp(n^{ρ+δ}) with δ = 1/(ζ + 1). Completeness needs an interpolating weight: an even entire function with positive coefficients that dominates the data on every line and still has order ≤ ρ. The coupling is a shift by 1, a linear map, so composition does not raise the order.

## Open questions

1. One variable: is H10 over H^ρ(C) with the constant z arithmetical, and at what level?
2. The plain language {z_1, z_2} over H^ρ(C²).
3. Write out non-integer rational ρ > 1, and 0 < ρ < 1 (where e^{2πiz} is not available).

## Credits

- H. Pasten, Hilbert's tenth problem for rings of holomorphic functions of bounded order, arXiv 2406.12791 (undecidability for H^ρ in one variable).
- D. Harel, Effective transformations on infinite trees, with applications to high undecidability, dominoes, and fairness, J. ACM 33 (1986) (recurring problems are Σ¹₁-complete).
- S. C. Kleene; M. Minsky; J. Hadamard; Davis, Putnam, Robinson, Matiyasevich.
- Earlier packages of this repository: [GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo](../GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo/), [HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete](../HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete/).

See [Proof.md](Proof.md).
