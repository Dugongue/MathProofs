# QuadricFibresDefiniteVersusIndefinite

**Status: written proof, not independently audited.**

For fixed-shape Diophantine families whose fibres are affine quadrics, the complexity of "is there an integral point on the fibre?" is decided by the real place, not by the geometry of the generic fibre. One and the same family, αy² + β(z_1² + ⋯ + z_4²) = γ, is NP-complete where the form is definite and in NP ∩ coNP where it is indefinite. The package also assembles a "fibre type → complexity" table and an "NP-hard ⟹ type" theorem.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Definite quadric families of every rank ≥ 4 are NP-complete (deterministic reductions from Manders–Adleman via Lagrange's four squares and Gauss's three triangular numbers) | PROVED |
| 2 | Padding c·Σz_j² with c larger than the target transfers hardness between definite ranks; definite ranks 2 and 3 are NP-hard under Las Vegas reductions | PROVED from announced ExtendedRiemannHypothesis |
| 3 | Indefinite diagonal families of rank ≥ 4: in NP ∩ coNP, and in deterministic polynomial time given the primes dividing 2Πq_i; one prime is a coNP certificate | PROVED (from the Eichler–Kneser integral Hasse principle and Dietmann's search bound) |
| 4 | The same family is NP-complete on its definite region and in NP ∩ coNP on its indefinite region, with the same geometric generic fibre | PROVED |
| 5 | With a height bound, indefinite quadric families of every rank ≥ 3 are NP-complete | PROVED from Manders–Adleman |
| 6 | NP-hard ⟹ type: unless NP = coNP, an NP-hard family is not affine-linear, not A^1, and not an indefinite diagonal quadric of rank ≥ 4 on its region; split tori G_m^r and definite quadrics of every rank ≥ 2 do occur | PROVED (ranks 2–3 from announced ERH) |
| 7 | Indefinite ternary quadrics, Pell-type conics, norm-form tori of degree ≥ 3, genus-one fibres | OPEN |

## Known versus new

KNOWN and cited: Manders–Adleman; Dietmann's polynomial search bound for nonsingular quadratic equations in ≥ 3 variables; the Eichler–Kneser local–global principle for representations by indefinite forms in ≥ 4 variables; Colliot-Thélène–Xu on the Brauer–Manin obstruction in the ternary case; Lagarias's certificates for binary quadratic equations. Not found in the literature: the definite/indefinite complexity split at fixed shape (Theorems 1, 3, 4), the padding transfer, the bounded indefinite NP-completeness in rank 3, and the table with Theorem 7.

## Weakest step

The 2-adic case of the local test in Theorem 3 (mod 8 search and Hensel lifting), written once; and the cited integral Hasse principle, used for non-primitive representations.

## Open questions

1. Indefinite ternary families: is the integral Brauer–Manin obstruction decidable in coNP (or with a factoring oracle), or can spinor norms carry NP-hardness?
2. Pell-type conics with a varying real quadratic field; genus-one families; norm-form tori of degree ≥ 3.
3. A deterministic NP-hardness proof for definite ranks 2 and 3.

## Credits

K. Manders and L. Adleman; R. Dietmann; M. Eichler; M. Kneser; J.-L. Colliot-Thélène and F. Xu; J. C. Lagarias; C. F. Gauss; J. L. Lagrange; A. Baker and J. Coates; S. Smale. Extended Riemann Hypothesis as announced by L. Alpöge (December 2026, full proof not yet public).
