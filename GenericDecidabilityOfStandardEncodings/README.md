# GenericDecidabilityOfStandardEncodings

**Status: written proof, not independently audited.**

Generic-case statements for Hilbert's tenth problem over Z in the standard encoding: polynomials in n unknowns of degree ≤ d with coefficients in a box [−H, H], H → ∞. Earlier density results in this repository used constructed encodings only.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | P(a zero with \|x\| ≤ X) ≤ (2X+1)^n/(2H+1): small solutions are rare | PROVED |
| 2.1 | Density of everywhere locally solvable f is 0 exactly for n = 1 and for (n, d) = (2, 2), positive otherwise, with a product formula. At (2, 2), 100% of instances are locally obstructed | PROVED (sieve and Lang–Weil quoted) |
| — | d = 1: solvable density ζ(n+1)/ζ(n) | PROVED (classical) |
| 3.1 | "Search a solution ∥ search a local obstruction" is a generic algorithm iff the integral Hasse principle holds for 100% of instances | PROVED |
| 4.1 | For n > (d−1)2^d: generically decidable, **unconditionally**, by a finite search with an explicit bound (no need to decide local solvability) | PROVED from van Ittersum, Acta Arith. 194 (2020), Thm 1.1 |
| 5 | Full table: decidable for d ≤ 2, n = 1, (2, 3); generically decidable in the Birch range; OPEN for n = 2, d ≥ 4 (needs effective Siegel) and 3 ≤ n ≤ (d−1)2^d, d ≥ 3 | as labelled |
| 6 | Rybalov's generic undecidability (arithmetic schemes, polynomial trees, Skolem-form systems over Z) concerns encodings with unboundedly many unknowns | KNOWN |

## Known versus new

KNOWN and cited: Siegel; Grunewald–Segal; Baker–Coates; Ekedahl's sieve (Poonen's form); Lang–Weil; van Ittersum's quantitative inhomogeneous Birch theorem; Poonen–Voloch (projective local densities); Browning–Le Boudec–Sawin (projective Fano hypersurfaces, rational points); Rybalov. Not found in the literature we searched: the affine-integral local dichotomy with the zero case (2, 2), the equivalence 3.1, and the use of van Ittersum's bound as a decision procedure at fixed shape.

## Weakest step

Theorem 4.1 uses van Ittersum's theorem as stated; we did not check that his constant c is computable.

## Open questions

1. Generic decidability at n = 2, d ≥ 4 (effective Siegel on a density-one set).
2. An affine-integral analogue of the random Fano Hasse principle for d < n ≤ (d−1)2^d.
3. Density of solvable plane curves of degree ≥ 3 (heuristically 0).
4. The dense coefficient-list encoding of all polynomials: which shapes dominate depends on the shape cost; no theorem yet.

## Credits

J.-W. M. van Ittersum; B. J. Birch; C. L. Siegel; F. Grunewald and D. Segal; A. Baker and J. Coates; T. Ekedahl; B. Poonen and J. F. Voloch; T. Browning, P. Le Boudec and W. Sawin; A. N. Rybalov.
