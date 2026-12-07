# Degree and dimension bounds for schemes of lines on smooth hypersurfaces

**Status: informal written proofs, not independently audited, not refereed.** One half of the main frontier statement is prior art (a 2026 preprint); this is marked below.

Question: hexagon:2612.00619 shows every projective scheme W is the full scheme of lines F₁(X) of some smooth hypersurface X ⊂ P^N of degree d. How small can (N,d) be, and where does a non-reduced F₁ first appear?

Full text: [Proof.md](Proof.md).

## Results

| Statement | Status |
|---|---|
| Smallest (N,d) with non-reduced F₁ is (4,4) | classical (Fermat quartic threefold) |
| At any line, F₁ has embedding dimension ≤ 2N−6 and needs ≤ d−3 local equations; both attained at once (Theorem A) | proved here; the inequalities are probably folklore |
| Non-reduced F₁ exists for every d ≥ N ≥ 4 (Theorem B.2) | proved here; probably folklore |
| F₁ is reduced for N ≤ 3, d ≤ 3, and d = 4 with N ≥ 5 (Theorem B.1, B.3) | proved here |
| F₁ is reduced for 5 ≤ d ≤ N−1, over C | **prior art**: C. Yu, arXiv:2610.38812, Cor. 6.4 (preprint) |
| Hence, over C: F₁ can be non-reduced exactly when d ≥ N ≥ 4 | combination of the three rows above |
| Effective universality: N = (r+1)(r+2)−1 without padding coordinates, explicit degree; N = κ(W)+3 after projection, e.g. 2 dim W + 3 for smooth W (Theorem C) | proved here |
| Necessary conditions N ≥ 3+⌈e/2⌉, d ≥ r+3, d ≥ 2N−3+r−e (Theorem D) | proved here |

Consequences: on quartics every singularity of F₁ is a hypersurface singularity; no fixed N and no fixed d carries all singularity types; the minimal N is exactly 3 for reduced finite schemes and exactly 4 for curvilinear non-reduced finite schemes.

## Open

- Exact minimal N for a given W, between max(dim W, ⌈e/2⌉)+3 and κ(W)+3. Unknown already for a general smooth curve (4 or 5).
- Removing the additive term max(2, ⌈δ/2⌉) from the degree bound.
- Positive characteristic; an independent proof of reducedness for 5 ≤ d ≤ N−1.

## Credits

C. Yu (arXiv:2610.38812) for the dimension and reducedness theorems used in Theorem B.5 and D.3; Harris–Tschinkel (arXiv:math/9809015) for the quartic threefold; B. Segre for the bound on families of lines; Kleiman–Altman for the smoothness criterion; hexagon:2612.00619 for the existence theorem.
