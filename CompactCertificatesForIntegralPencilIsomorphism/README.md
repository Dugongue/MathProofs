# Compact certificates for integral pencil isomorphism

**Status: written proof, not independently audited.**

This package extends the compact-certificate method of CompactCertificatesForIntegralCubeIsomorphism from 2 × 2 × 2 cubes to integer tensors of format 2 × n × n whose pencil form det(xM_1 + yM_2) is irreducible over Q. For these, tensor isomorphism over Z is in NP for every n. This is a format where Grunewald–Segal give decidability and where witnesses involve units of degree-n orders.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Normal form. A 2 × n × n integer tensor with irreducible pencil form is multiplication (Z + Zθ) × L_2 → L_3 in the field K = Q(θ), θ = M_1^{-1}M_2 | PROVED |
| 2 | Its isomorphisms are exactly (uφ, λφ, uλφ), with uφ(Z + Zθ) = Z + Zθ', λφL_2 = L'_2, uλφL_3 = L'_3 | PROVED |
| 3 | For n ≥ 3, at most n choices of φ, u is determined up to sign, and all are computable in polynomial time | PROVED |
| 4 | (Theorem C) Isomorphism over Z on this class is in NP, n part of the input; compact certificates verified by ideal chains | PROVED (weakest step below) |
| 5 | Principal-ideal testing in orders with a given primitive element ≤_Karp this problem | PROVED |
| 6 | Exponential plain witnesses for n ≥ 3; reducible pencil forms; coNP membership | OPEN |

Model: bilinear-map model, GL_2(Z) × GL_n(Z) × GL_n(Z), no permutation of modes.

## Known versus new

- **Known:**
  - Decidability of integral orbit problems (Grunewald–Segal).
  - Compact representations, and principal-ideal testing in NP for number fields (Thiel, J. Complexity 1995; Buchmann–Thiel–Williams).
  - Polynomial-time factorisation over number fields (Lenstra; Landau).
  - The Landau regulator bound and the Blanksby–Montgomery unit lower bound.
  - Over C, pencil classification is Kronecker's.
- **Not found in the literature:** the normal form with the pinned two-dimensional mode (rows 1–3) and NP membership of integral 2 × n × n TI on this class (row 4).

## Weakest step

Lemma 2.4: the existence of an admissible multiplier whose unit part has polynomially bounded logarithm. It combines Minkowski's second theorem for the unit lattice, the Landau bound on the regulator and a Blanksby–Montgomery lower bound on non-torsion units. Each ingredient is cited, not re-derived. The verification step itself (ideal chains) is elementary.

## Open questions

1. Do 2 × n × n integral tensors with irreducible pencil form need exponential plain witnesses for n ≥ 3?
2. Extend to reducible pencil forms. Factors of degree ≤ 2 leave infinitely many outer choices, as in the cube case.
3. coNP membership under GRH.

## Credits

F. Grunewald and D. Segal. J. Buchmann, C. Thiel, H. C. Williams. A. K. Lenstra, H. W. Lenstra, L. Lovász; S. Landau. P. E. Blanksby and H. L. Montgomery. E. Landau; S. Louboutin. L. Kronecker.
