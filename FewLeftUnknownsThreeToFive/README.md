# Few left unknowns, 3 ≤ r ≤ 5: complexity, barriers and no-gos

BLIN_r asks: given integer matrices A_1, …, A_r and a vector c, are there x ∈ Z^r and y ∈ Z^N with (Σ x_i A_i) y = c? It is known that r ≤ 2 is decidable ([FewLeftUnknowns](../ManinThresholdCompanions/FewLeftUnknowns.md), Theorem A) and that r ≥ 6 is undecidable, conditional on Sun–Xie (Hexagon 2612.00568; see [SunXieBilinearCrossovers](../SunXieBilinearCrossovers)). This folder continues [FewLeftUnknownsPinning](../FewLeftUnknownsPinning). Full statements and proofs: [Proof.md](Proof.md).

**Status: informal written proofs, not independently audited. None of r = 3, 4, 5 is settled.**

## Results
- **Complexity (IV).** BLIN_1 is in P. BLIN_2 is NP-hard, and NP-complete on its Pell-pinned fragment, by a 3SAT reduction through simultaneous incongruences on a Pell orbit, using strong divisibility and primitive divisors. So BLIN_3, BLIN_4 and BLIN_5 are NP-hard unconditionally.
- **Three-cubes barrier at r = 3 (III).** Primitive representation of ±m by any n-ary form reduces many-one to BLIN_n. So a decision procedure for BLIN_3 would decide sums of three cubes for cube-free k, and integral points on P² minus a cubic or a quartic. Effective Mordell, effective Siegel and abc together do not imply decidability of BLIN_3.
- **Structure of BLIN_3 (III).** The solutions split into a main open stratum, curve strata and finitely many points. The main stratum satisfies a Hasse principle, so it is decidable, when the determinantal factor D₁ is constant or a power of a linear form. It is also decidable when all factors of D₁ are linear and D₁, H₁ have no common zero. Genus-0 curve strata are decidable. A zero-cost congruence gadget imposes any finite set of projective residue conditions. Rank ≤ 1 instances are decidable for every r. The plane analogue of line periodicity is false.
- **Exponent channels (II).** With a Pell orbit for a fixed discriminant plus m free integers, the exponent reaches the free integers only through residues (discrete-log conditions) or a logarithmic band. At r = 3 the exponent can never be read as an integer. At r = 4 reading it as an integer forces MRDP-type coupling, which costs 9.
- **Sun–Xie at five (I).** Reaching 5 inside the Sun–Xie architecture needs the residual and the sign on one trace. Two no-go lemmas block this, so a new sign gadget is required. Other results:
  - A variable-base Lucas pair costs 2, with the base free.
  - The evenness gap in the earlier cost audit is closed.
  - BLIN_5 follows conditionally on an unproved Landau-type hypothesis (H_R) about an explicit exponential sequence.
- **Variants (IV).**
  - Left unknowns over N: undecidable at 5 (conditional on Sun–Xie), decidable at ≤ 2.
  - BLIN_5 with one four-squares row added: undecidable, conditional on Sun–Xie. A quadratic row is worth exactly one left unknown.
  - Real quadratic rings and fixed B give no gain.
- **Literature (II, IV).** Every known undecidable divisibility/exponential theory found so far defines multiplication and runs through HTP, so none goes below 6. Robinson 1949 and register-machine routes are killed.

## Open
- r = 3, 4, 5 over Z.
- Whether BLIN_2 is in NP.
- Exact equivalence of BLIN_3 with a named class.
- Trace laws of degree ≥ 2 in the residual.
- The hypothesis (H_R).

## Credits
Sun–Xie, Hexagon 2612.00568 (Z.-W. Sun, J. Xie); Sun, arXiv 1704.03504 and 2609.01594; Stockmeyer–Meyer (simultaneous incongruences); Matiyasevich, Jones, Robinson, Lipshitz, Semenov, Starchak, Chistikov–Mansutti–Starchak, Rybalov (2601.00835), Martínez-Ranero (2611.05687), Barros–Cadilhac–Pérez (2606.14167), as cited in Proof.md.
