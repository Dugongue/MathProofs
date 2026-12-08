# Single-fold definitions of N inside Z, and exact solution counts over Z

**Status: written proof, not independently audited.**

## Question

Given single-fold Diophantine representations over N (claimed in a 2026 preprint), "exactly k integer solutions" over
Z is d.c.e.-complete as soon as N itself has a single-fold Diophantine definition in Z: a polynomial F(x, w) with exactly
one integer witness w for each x ≥ 0 and none for x < 0. Does such a definition exist, and what can be said without it?

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | Single-fold representations over N accept integer parameters (a = u − v, uv = 0 pins the split) | CONDITIONAL on single-fold over N |
| Thm 1.2 | Equivalent: N single-fold in Z; every c.e. subset of Z^k single-fold over Z; some variety over Z has integer points projecting bijectively onto N; the graph of x ↦ 2^x on N is single-fold over Z | CONDITIONAL on single-fold over N (the equivalence itself is elementary) |
| Rem 1.3 | Injective polynomial images are single-fold with one unknown: triangular numbers via w(2w + 1), odd squares via (4w + 1)² | PROVED |
| Rem 1.4 | If a single-fold definition of N in Z exists, one of degree ≤ 4 exists | PROVED |
| Thm 2.1 | Exponential Diophantine equations over Z (exponents required ≥ 0): "exactly k solutions" is d.c.e.-complete for every k ≥ 1, Π₁-complete for k = 0 | PROVED, unconditional (uses the single-fold exponential representation theorem over N, as cited) |
| Cor 2.2 | For exponential equations over Z, every solution-count property {#P ∈ M} (M ∩ ω computable) has the exact level given by the c.e.-index-set classification | PROVED, unconditional |
| Prop 3.1 | A uniformly c-fold definition of N in Z (exactly c witnesses for each x ≥ 0) would give d.c.e.-completeness of "exactly k" over Z for every k ≥ c^{m₀+1} | CONDITIONAL on single-fold over N |
| Main | A single-fold (or uniformly finite-fold) Diophantine definition of N in Z | OPEN |

## Open questions

- A polynomial F over Z whose integer zero set projects bijectively onto N (Theorem 1.2(iii)). One auxiliary unknown is
  impossible (earlier package); two or more is open.
- A uniformly c-fold definition of N in Z for some c (four squares, three triangular numbers and binary forms all have
  non-constant representation counts).
- Exact counts over Z for small k without either definition.

## Credits

Yu. Matiyasevich; J. P. Jones (single-fold exponential Diophantine representations); M. Davis; C. Smoryński; the authors
of the 2026 single-fold preprint over N; D. Cantone and E. G. Omodeo (simplified proof). Builds on repository packages
SolutionCountLevelsUnderSingleFoldRepresentations and InfinitelyManySolutionsAndTwoUnknowns.

Proofs: [Proof.md](Proof.md).
