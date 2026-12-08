# Tensor isomorphism over Q: pencils, cubes and quaternions

**Status: written proof, not independently audited.**

Over Z, 2 × 2 × 2 tensor isomorphism already encodes principal-ideal testing and needs exponentially long plain witnesses. Over Q the picture is different:

- every format with a side of length 2 (matrix pencils, pairs of bilinear forms, 2 × 2 × 2 cubes) is in polynomial time, with polynomial-height witnesses;
- the fixed format 4 × 4 × 4 already encodes rational points on conics, and, under randomized reductions, quadratic residuosity;
- the search version is at least as hard as factoring.

A proposed "quadric dichotomy" for rational quadratic forms (definite ⇒ NP-hard) is refuted unless NP = coNP.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | 2 × 2 × 2 orbits over Q: finitely many degenerate ones, dual numbers, Q × Q, and one per quadratic field; TI in P with polynomial-height witnesses | PROVED |
| 2 | TI over Q in every format 2 × m × n (side 2 on any mode) is in P. Kronecker invariants plus a polynomial-time test for PGL_2(Q)-equivalence of the invariant factors, by factorisation over number fields. Witnesses of polynomial height | PROVED |
| 3 | Isotopy of unital associative algebras implies isomorphism, explicitly in polynomial time | PROVED (special case of a KNOWN theorem of Albert) |
| 4 | Conic solvability over Q ≤_Karp TI over Q in fixed format 4 × 4 × 4 | PROVED (from 3 and KNOWN facts) |
| 5 | Quadratic residuosity ≤ TI over Q (4 × 4 × 4) under randomized reductions | PROVED (from 3 and Voight's KNOWN equivalence) |
| 6 | Finding TI witnesses over Q (4 × 4 × 4) is factoring-hard | CONDITIONAL (GRH; randomized; via Rónyai) |
| 7 | On the quaternion family, TI over Q is in NP ∩ coNP and witnesses have polynomial height | PROVED (from KNOWN results) |
| 8 | "Quadric dichotomy" (indefinite ⇒ NP ∩ coNP, definite ⇒ NP-hard): equivalence of rational quadratic forms is in NP ∩ coNP for every signature, so the definite half would give NP = coNP | KILLED |
| 9 | The smallest format where TI over Q is hard (3 × 3 × 3, 3 × 3 × 4, 3 × 4 × 4 open); a polynomial witness-height law over Q in all formats; TI over Q in NP | OPEN |

Model: bilinear-map model over Q, fixed field, deterministic Karp reductions unless stated.

## Known versus new

- **Known:**
  - Kronecker's theory of pencils over arbitrary fields (Gantmacher).
  - GL_2-invariance of minimal indices (Ja'Ja').
  - Polynomial-time Smith form over Q[s] (Kannan) and factorisation over number fields (Lenstra; Landau).
  - Albert's isotopy theorem.
  - Recognising M_2(Q) is equivalent to conic solvability (deterministic) and to quadratic residuosity (randomized) (Voight, arXiv 1004.0994).
  - Explicit isomorphism with M_2(Q) is factoring-hard (Rónyai 1987).
  - Hasse–Minkowski; the Legendre–Holzer bound.
  - Over C, 2 × m × n tensors are classified in polynomial time (Chen–Friedland, via pencils).
- **Not found in the literature:**
  - The polynomial-time algorithm for 2 × m × n TI over Q (row 2), in particular the PGL_2(Q)-equivalence test for tuples of binary forms.
  - The transfer of conic and quadratic-residuosity hardness into tensor isomorphism in a fixed format (rows 4–6).
  - The Z-versus-Q contrast in format 2 × 2 × 2 (row 1 against the integral packages).

## Weakest step

Row 2 relies on standard but cited algorithmic facts: computing Kronecker invariants over Q in polynomial time via the Smith form over Q[s], and polynomial-time factorisation over number fields. The case analysis for PGL_2(Q)-equivalence (≤ 2 roots; a factor of degree ≥ 3; all factors of degree ≤ 2) is elementary but was checked only once.

## Open questions

1. Is TI over Q in P on 3 × 3 × 3? Bhargava's parametrisation relates it to genus-one curves with extra data.
2. Do rational witnesses have polynomial height in all formats?
3. Is TI over Q in a fixed format reducible to factoring?

## Credits

L. Kronecker; F. R. Gantmacher. J. Ja'Ja'. R. Kannan. A. K. Lenstra; S. Landau. A. A. Albert. J. Voight. L. Rónyai. G. Ivanyos, Y. Qiao, K. V. Subrahmanyam. L. Chen and S. Friedland. J. A. Grochow and Y. Qiao.
