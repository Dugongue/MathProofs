# Quadric families over rings of integers: the archimedean places decide

Status: written proof, not independently audited.

Over Z, diagonal quadric families of rank ≥ 4 are in NP ∩ coNP when indefinite and can be NP-complete when definite (earlier package QuadricFibresDefiniteVersusIndefinite). This package carries that dichotomy to the ring of integers O_K of a fixed number field K. The complexity is decided by the archimedean places of K: a single isotropic archimedean place puts the family in NP ∩ coNP, and total definiteness allows NP-completeness.

## Results

| # | Statement | Status |
|---|---|---|
| A | Rank ≥ 4 diagonal families over O_K, on the region where the form is isotropic at some archimedean place: in NP ∩ coNP, and in deterministic polynomial time given the prime factorisation of N(2nΠq_i) and the prime ideals above those primes | PROVED, given the cited integral Hasse principle (strong approximation for spin groups) |
| B | If K has a complex place (e.g. Z[i]), no rank ≥ 4 diagonal quadric family over O_K is NP-hard unless NP = coNP | PROVED (from A) |
| C | If K is totally real with infinitely many inert primes (K = Q, K cyclic, or [K:Q] prime), then for every r ≥ 4 some totally definite rank-r family is NP-complete over O_K under deterministic reductions, e.g. x² + b(z_1² + ⋯ + z_4²) = A | PROVED |
| C' | Lemma: "∃ x, \|x\| ≤ c, x² ≡ A (mod b)" stays NP-hard (deterministically) with b restricted to products of powers of primes from any polynomially listable infinite set of odd primes | PROVED |
| D | Consequence: x² + b(z_1² + ⋯ + z_4²) − A is NP-complete over Z and over Z[√2], and in NP ∩ coNP over Z[i] | PROVED |
| E | Totally real K without inert primes (e.g. biquadratic); rank 2 and 3 over O_K; non-diagonal families | OPEN |

## Known versus new

KNOWN and cited: the integral Hasse principle for forms in ≥ 4 variables isotropic at an archimedean place (Eichler, Kneser, Hsia–Kitaoka–Kneser; Colliot-Thélène–Xu); the Manders–Adleman NP-completeness of bounded square roots modulo b; Lagrange's four squares and Gauss's three triangular numbers; Chebotarev's density theorem. The case K = Q of A and C is the earlier package. Not found in the literature: the complexity dichotomy over O_K, the reduction with a prescribed set of primes (C'), and the use of a conjugate-spread lemma to force rationality of solutions over totally real fields.

## Weakest step

The citation of the integral Hasse principle in Theorem A in the exact generality used (any number field, rank ≥ 4, isotropic at one archimedean place). Theorem C does not use it.

## Open questions

1. Totally real fields with no inert primes: is there still an NP-hard totally definite family of rank ≥ 4?
2. Rank 3 (spinor exceptions over number fields) and rank 2 (norm tori of varying orders) over O_K.
3. Non-diagonal families: a polynomial-time dyadic local test via Jordan splittings.

## Credits

K. Manders and L. Adleman; M. Eichler; M. Kneser; J. S. Hsia, Y. Kitaoka and M. Kneser; J.-L. Colliot-Thélène and F. Xu; O. T. O'Meara; N. Chebotarev; M. O. Rabin; M. Agrawal, N. Kayal and N. Saxena.

Proof: [Proof.md](Proof.md)
