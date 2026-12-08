# RationalCurveFibresOneVersusTwoPointsAtInfinity

**Status: written proof, not independently audited.**

Fix the shape of a Diophantine family U(a, ȳ) (parameters a in binary, integer unknowns ȳ) and ask how hard "does the fibre over a have an integral point?" is, as a function of the geometric type of the fibre. For rational curves the answer turns on the number of points at infinity: one point at infinity gives NP ∩ coNP, two can give NP-hardness.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | With ≥ 2 parameters the generic fibre type constrains nothing: a family with generic fibre A^1 can contain any NP-complete family over a hypersurface of parameters. Bounds therefore concern the open part where the type holds (all but finitely many parameters when there is one parameter) | PROVED |
| 2 | Affine-linear fibres: P, unbounded (Hermite normal form) and bounded (Lenstra, fixed dimension) | KNOWN |
| 3 | Fibres ≅ A^1 (one rational point at infinity), unbounded: in NP ∩ coNP and in zero-error randomized polynomial time with a factoring oracle; not NP-hard unless NP = coNP | PROVED |
| 4 | Fibres ≅ A^1, bounded height: NP-complete, even with the factorisation of the modulus supplied (family (y+h)² − a − bz) | PROVED from Manders–Adleman |
| 5 | Fibres ≅ G_m (two rational points at infinity): all integral points have polynomial height; the family (bv + c)w = a ("a divisor of a congruent to c mod b") is NP-hard under Las Vegas reductions, via subset product in (Z/3^k)^× | PROVED (prime sampling from Gallagher 1972; alternatively from announced ERH) |
| 6 | Smooth conics with compact real locus (ellipses): x² + 9^k y² = a is NP-hard under Las Vegas reductions; conjugate choices of Gaussian primes encode PARTITION through the class group of Z[3^k i] | PROVED from announced ExtendedRiemannHypothesis |
| 7 | Pell-type conics (two conjugate real points at infinity): in NP by succinct certificates; NP-hardness | KNOWN (Lagarias) / OPEN |
| 8 | Products with a fixed variety having an integral point keep the complexity, so G_m^r and G_m × A^s fibres also occur in NP-hard families | PROVED |

Equivalence: statements concern the decision problems themselves; reductions are polynomial-time many-one, or Las Vegas (expected polynomial time, never wrong) where stated.

## Known versus new

KNOWN and cited: Manders–Adleman NP-completeness of αx² + βy = γ and of bounded quadratic congruences; Lagarias's succinct certificates for binary quadratic equations; Lenstra's fixed-dimension integer programming; root finding modulo prime powers; Shor's NP-completeness (under randomized reductions, assuming RH) of "divisor in an interval". Not found in the literature: the NP ∩ coNP bound for all A^1-type families; NP-hardness of the residue-class divisor problem with an unconditional prime-sampling step; NP-hardness of representation by x² + 9^k y² from class groups of orders; the one-versus-two points at infinity dichotomy as stated.

## Weakest step

The uniform count of primes ≡ r (mod 3^k) below 27^k used to sample primes (Gallagher's theorem for a fixed odd prime power modulus, taken from its citations and not re-read). The announced Extended Riemann Hypothesis gives an independent route to the same step.

## Open questions

1. Is there a one-parameter family U(x, ȳ) with G_m or compact-conic generic fibre and NP-hard integral-point problem? All hardness examples here use two or three parameters.
2. Pell-type conics with the real quadratic field varying with the parameters: NP-hard?
3. Fibres ≅ A^n, n ≥ 2: NP ∩ coNP? This reduces to p-adic solvability of fixed-shape systems in n variables.
4. Derandomise the reductions.

## Credits

L. Adleman and K. Manders; J. C. Lagarias; H. W. Lenstra Jr.; R. Kannan and A. Bachem; J. Berthomieu, G. Lecerf and G. Quintin; Q. Cheng, S. Gao, J. M. Rojas and D. Wan; A. Dwivedi, R. Mittal and N. Saxena; P. X. Gallagher; J. C. Lagarias and A. M. Odlyzko; M. Agrawal, N. Kayal and N. Saxena; S. Goldwasser and S. Micali; P. Shor; A. Schulz and C. Telha; M. Mamah. Extended Riemann Hypothesis as announced by L. Alpöge (December 2026, full proof not yet public).
