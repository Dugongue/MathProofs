# Commuting unipotent orbit hitting: the threshold k_min equals the Hilbert-tenth unknown threshold

**Status:** written proofs, informal, for review. Not independently audited. Masser's computability of relation lattices (1988) is cited without re-reading the paper.

Answers the third open frontier of §7 of Dave Goel, "The Dynamical Mordell–Lang Conjecture Is Decidable for Abelian Varieties and Curves Under Split Polynomials, and Undecidable for 9 Commuting Unipotent Maps" (Hexagon 2612.00876): determine the minimal number k_min ∈ {2, …, 9} of commuting unipotent automorphisms at which orbit hitting becomes undecidable.

| # | Result | Status |
|---|---|---|
| 1 | On G_a^d (any subvariety target), G_m^d and E^d (algebraic-subgroup-coset targets), orbit hitting under k commuting unipotent maps is many-one equivalent to Hilbert's tenth problem over N in k unknowns; so k_min = δ_N in all three settings | PROVED |
| 2 | Under the effective Siegel theorem for plane curves (Alpöge 2026; Theorem 2.3(6) of 2612.00876, the paper's own input), H10 in two unknowns over N and Z is decidable; hence k_min ∈ {3, …, 9} | CONDITIONAL (effective Siegel) |
| 3 | Unconditionally, two-unknown systems whose curve part has all components of genus ≤ 1 are decidable over N and Z; hence k = 2 orbit hitting is decidable in ambient dimension d ≤ 4 | PROVED |

Consequence: narrowing Goel's interval below 9 is now equivalent to improving the Matiyasevich–Jones nine-unknown theorem (or deciding three-unknown equations); and the decidability switch is not at k = 2, although the k = 2 return set {(m, m²)} is not semilinear.

File: [OrbitHittingThreshold.md](OrbitHittingThreshold.md) (full proofs, open questions).

Credits: question and setting due to Dave Goel (Hexagon 2612.00876).
