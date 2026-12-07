# InfinitelyManySolutionsAndTwoUnknowns

**Status: written proof, not independently audited.**

Two questions at the edge of decidability over Z: what can be proved about "infinitely many integer solutions" without finite-fold Diophantine representations, and exactly what the decidability of equations in two unknowns depends on.

## Results

| # | Statement | Status |
|---|---|---|
| A1–A2 | "Infinitely many solutions" over N or Z is Π⁰₂ and Σ⁰₁-hard; "finitely many" is not c.e. | PROVED (A2 classical) |
| A3 | INF over N and INF over Z are many-one equivalent (single-fold one way, finite-fold Lagrange the other) | PROVED |
| A4 | Finite-fold representations over N alone give Π⁰₂-completeness over Z; no single-fold statement over Z is needed | CONDITIONAL on finite-fold over N |
| A5 | For exponential Diophantine equations, INF is Π⁰₂-complete over N and over Z | PROVED from Jones–Matiyasevich (1984) |
| A6 | Exact solution counts over Z need a single-fold Diophantine definition of N in Z | PROVED (reduction) |
| A7.1 | A subset of Z Diophantine with ONE auxiliary unknown is finite ∪ residue classes ∪ a set of size O(√X); so N (or any positive-density subset of N) is not | PROVED (uses Siegel) |
| A7.2 | Quadratic-form, norm-form, Pell and Vieta definitions of N are never single-fold (symmetry / orbits) | PROVED |
| — | A single-fold definition of N in Z; N with two auxiliary unknowns | OPEN |
| B1 | Two unknowns: decidable on genus 0, genus 1, Runge curves, Bilu's unit-rank class (Thue, superelliptic); in general decidable under effective Siegel, hence under effective Mordell, hence under explicit abc | assembled from KNOWN results |
| B2 | Two unknowns and degree ≤ 3: decidable | PROVED from B1 |
| B3 | Decidability of the two-unknown problem gives decidability in every residue class; whether it gives effective Siegel is open | PROVED / OPEN |

## Known versus new

KNOWN and cited: Siegel; Baker; Baker–Coates; Runge, Walsh; Bilu; Poulakis–Voskos, Alvanos–Bilu–Poulakis; Elkies; Jones–Matiyasevich; Lagrange, Gauss–Legendre. Not found in the literature we searched: Theorem A7.1 (one auxiliary unknown), the observation that finite-fold over N suffices for Z (A3–A4), and B3. These are elementary and may be folklore.

## Weakest step

A7.1 relies on Siegel's theorem and the structure of integral points on genus-0 curves with one or two places at infinity, written once. B1 quotes Bilu's criterion from secondary statements.

## Open questions

1. Is N Diophantine over Z with two auxiliary unknowns?
2. A single-fold Diophantine definition of N in Z.
3. Does decidability of the two-unknown problem imply effective Siegel?
4. Decidability of cubic equations in three unknowns (sums of three cubes).

## Credits

C. L. Siegel; A. Baker; J. Coates; C. Runge; P. G. Walsh; Yu. Bilu; D. Poulakis; E. Voskos; P. Alvanos; N. Elkies; M. Davis; J. P. Jones and Y. Matiyasevich; F. Grunewald and D. Segal.
