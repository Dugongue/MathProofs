# Few left unknowns and few products: decidability against feasibility

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Integer bilinear systems with r left unknowns (BLIN_r) are decidable for r ≤ 2 and undecidable for r ≥ 12; product systems H_n (linear system plus n products) are decidable for n ≤ 2 and undecidable for large n. Where do NP-hardness and membership in NP sit against these decidability thresholds?

| # | Statement | Status |
|---|---|---|
| 1.1 | H_n ≤_p BLIN_{n+1}, solutions 2-to-1 (1-to-1 on a nonnegative box) | PROVED |
| 1.2 | H_1 is anchored BLIN_2; the anchor-free pencil is what gives BLIN_2 deterministic NP-hardness, which is open for H_1 | remark |
| 2.1 | BLIN_2 is not in coNP unless NP = coNP; so "r ≤ 2 in NP ∩ coNP" holds for r = 1 only | PROVED from KNOWN |
| 2.2 | Membership of BLIN_2 in NP, branch by branch of its decision procedure: six branches have polynomial-size witnesses (one of them from the announced EffectiveMordell); the cubic Thue branch and the Pell branch remain | PROVED for (i)–(v), PROVED from announced EffectiveMordell for (vi), OPEN for (vii), (viii) |
| 3.1 | With a box: BLIN_1 and H_0 are already NP-complete and #P-complete (parsimonious on [0, 1], factor exactly 2 on [−1, 1]) | PROVED |
| 4 | Two-row table of decidability, NP-hardness and NP-membership thresholds for BLIN_r and H_n | summary |

## Known versus new

KNOWN (this repository): BLIN_1 ∈ P and BLIN_2 NP-hard deterministically (FewLeftUnknownsThreeToFive, R6); Theorem A and Theorem B of FewLeftUnknowns; H_1 ∈ NP, NP-hard under Las Vegas reductions, H_4 deterministically (NPHardnessWithOneParameterOrOneProduct); H_2 decidable. KNOWN (literature): Manders–Adleman, Stockmeyer–Meyer, Baker, Sun. Not found: the embedding H_n ≤ BLIN_{n+1} as a stated reduction, the coNP corollary, the branch-by-branch NP analysis of Theorem A, and the box thresholds (the last two are routine).

## Weakest step

Theorem 2.2 depends on the exact case structure of the decision procedure for r = 2 and on polynomial bit-length bounds for its auxiliary resultant constants, checked at the level of degrees and Hadamard bounds only.

## Open questions

1. BLIN_2 ∈ NP: needs succinct certificates for points of a fixed Pell orbit in a residue class modulo an exponentially large modulus (compact representations of units), and short integral points on cubic Thue curves F(x, y) = d with F part of the input.
2. Deterministic NP-hardness of H_1, H_2, H_3, and whether BLIN_2 reduces to some H_n.
3. Hardness above NP (PSPACE, NEXP) for BLIN_3, …, BLIN_11, which are not known to be decidable.

## Credits

A. Baker; K. Manders and L. Adleman; L. Stockmeyer and A. Meyer; R. D. Carmichael; Z.-W. Sun; P. X. Gallagher; R. Kannan and A. Bachem; F. Manin (the bilinear problem). The announced EffectiveMordell is due to L. Alpöge (announced December 2026, full proof not yet public).
