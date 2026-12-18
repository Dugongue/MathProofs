# Multiple reachability for non-diagonalizable linear maps: the plane and dimension nine

**Status:** written proofs, informal, for review. Not independently audited. Some citations (Bochnak–Coste–Roy, Karimov–Kelmendi–Ouaknine–Worrell) are given by description rather than exact theorem number.

Addresses Dave Goel, Hexagon 2612.00955, which decides multiple/infinite reachability for diagonalizable plane maps and leaves the non-diagonalizable case open (Question 8.1(4)) and dimensions 2–9 open for undecidability.

| # | Result | Status |
|---|---|---|
| 1 | Infinite reachability is decidable for every non-diagonalizable M ∈ Q^{2×2}; with Goel's Theorem 1.3(3), for every 2×2 rational matrix | PROVED |
| 2 | Eigenvalue ±1: two-visit reachability is computably equivalent to ISP₂ (integer points in planar semialgebraic sets); ISP₂ reduces to MR≥m and OMR_m for every m ≥ 2 with a fixed target of m parallel lines | PROVED |
| 3 | So a decision procedure at eigenvalue ±1 would decide two-unknown Hilbert's tenth problem and would halt exactly on badly approximable algebraic numbers | PROVED |
| 4 | H10 over N in d unknowns reduces to MR≥d for the d×d unipotent Jordan block with target {x₁ = 0} ∪ {x₁ = 1}; hence undecidable in dimension 9 (previous threshold 10, Karimov–Kelmendi–Ouaknine–Worrell) | PROVED |
| 5 | Non-diagonalizable plane with \|λ\| ∉ {0, 1}: decidability of MR≥m / OMR_m (recast as a lattice-point problem for exponentially definable sets) | OPEN |

Files: [PlaneOrbitReachability.md](PlaneOrbitReachability.md) (full proofs); `hits.cpp` (random check of the line-target encodings at λ = ±1, 200,000 instances, no mismatches; sanity check only).

Credits: problems and the diagonalizable theory are Dave Goel's (Hexagon 2612.00955); dimension-10 undecidability is Karimov–Kelmendi–Ouaknine–Worrell's.
