# Honest Diophantine definitions of Z over C[z] need exponentially many witness components

**Status: written proof, not independently audited.** The main question (is Z honestly Diophantine over C[z]?) remains OPEN; this package proves what an honest definition must look like and settles the trade-off for torus-type definitions.

"Honest" means: integer a has a C[z]-witness of degree polynomial in log|a|, non-integers have none. Denef's classical definition (via the Pell equation x² − (z² − 1)y² = 1) needs degree exactly |a|. Given Yu's theorem (NP = D over Z), an honest definition of Z is equivalent to NP = D over C[z] for integer inputs (earlier package WitnessDegreeGrowthOverComplexPolynomialRings).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | If a fixed system defines a subset of Z, the number of integers with a witness of degree ≤ D is at most the number of connected components of the degree-≤D witness variety. Hence an honest definition of Z needs ≥ exp(D^ε) components | PROVED |
| 1.1 | Exponential component counts do occur for fixed systems (Pell torus with a factorisation: ≥ 2^D components), so (1) alone is no obstruction | PROVED |
| 2 | If the component counts are O(D^r), then on at least half of [−M, M] the least witness degree is > (M/B)^{1/r} | PROVED |
| 2' | Definitions built from r Pell tori with all other unknowns determined (Denef's and all its product variants) have O(D^r) components | PROVED |
| 3 | For each r there is an r-torus definition of Z with witness degree O(\|a\|^{1/r}); so the optimal exponent for r tori is exactly 1/r | PROVED |
| 4 | Any Diophantine definition of an infinite subset of Z uses generic fibre dimension ≥ 1 at all but finitely many of its members | PROVED |
| 5 | If the set of polynomials with 0/1 coefficients is honestly Diophantine over C[z], then so is Z (and, given Yu, every NP subset of Z) | PROVED |
| — | Is Z honestly Diophantine over C[z]? | OPEN |

The seed asked to prove honesty or find an obstruction such as a Mason–Stothers degree lower bound. Neither was achieved. What is proved is that every group-like (torus) witness family is exponentially dishonest with an exact exponent, and that honesty forces combinatorially large witness families whose integer read-out would have to come from coefficient conditions, which C[z]-equations (holding pointwise in z) do not obviously express.

## Known versus new

Known: Denef's definition and its degree |a|; the honest definitions over F_q[z] (earlier package ShortSolutionsPolynomialRings); the fibre-dimension-0 degree bound (earlier package). Not found in the literature (light search): Theorems 1–5 as stated.

## Weakest step

None of the proofs is deep; the limitation is scope. Theorem 2 applies only under its component-count hypothesis, which is verified here only for Pell-torus definitions, not for all fibre-dimension-one definitions (open question 4).

## Open questions

1. Honest definition of Z over C[z] (equivalently, given Yu, NP = D over C[z] for integer inputs).
2. Is the set of 0/1-coefficient polynomials, degree comparison or composition Diophantine over C[z] at all?
3. A fixed system defining a subset of Z with exp(D^ε) integers of witness degree ≤ D.
4. Do all definitions through one-dimensional fibres (elliptic, hyperbolic, affine-line) need degree ≥ |a|^ε?

## Credits

J. Denef (Diophantine definition of Z in polynomial rings via Pell equations); J. Yu (NP = D over Z, hexagon 2612.00279, informal proof); J. Milnor, R. Thom (Betti number bounds); Chebyshev polynomials. Repository packages: WitnessDegreeGrowthOverComplexPolynomialRings, ShortSolutionsPolynomialRings, CountingBoundedDegreeSolutionsOverPolynomialRings.
