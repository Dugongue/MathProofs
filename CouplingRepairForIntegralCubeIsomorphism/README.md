# Coupling repair for integral cube isomorphism

Status: written proof, not independently audited.

Grochow–Qiao–Stange–Sun (arXiv 2611.00735, Theorem 1.7) state that isomorphism of 2 × 2 × 2 integer tensors under GL_2(Z)³ is polynomial-time equivalent to principality decision in real quadratic orders, and hence lies in BQP. The package CompactCertificatesForIntegralCubeIsomorphism shows that their proof of the upper bound is unsound for non-fundamental discriminants. Two non-isomorphic cubes of discriminant 5832 pass their test. Their test checks the three slice ideals independently and drops Bhargava's coupling κ_1κ_2κ_3 = 1.

This package adds the coupling check. It recovers the BQP conclusion for all discriminants, and polynomial time for negative ones. It does not recover equivalence with principality *decision*.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Coupled criterion (Prop. 2.1). For a field isomorphism φ fixed once for all three slots, the cubes are isomorphic via φ iff: (i) the three orders match; (ii) each J_i = L′_i·φ(L_i)^{-1} is principal in its order O_i; (iii) J_3O = J_1J_2O, where O = O_1 + O_2 + O_3; (iv) the generator logarithms satisfy ℓ_1 + ℓ_2 − ℓ_3 ∈ R_1Z + R_2Z + R_3Z (real case). In the imaginary case, (iii)–(iv) become a check over at most 36 unit pairs. | PROVED |
| 2 | Theorem A. For non-square D < 0, 2 × 2 × 2 tensor isomorphism over Z is decidable in deterministic polynomial time, with polynomial-size witnesses. | PROVED |
| 3 | Theorem B. For non-square D > 0 it is in BQP. It polynomial-time Turing-reduces to regulator computation plus principal-ideal search that returns generator logarithms modulo the regulator, in real quadratic orders. | PROVED, given Hallgren's algorithm for non-maximal orders (see weakest step) |
| 4 | With the classical square and degenerate cases, 2 × 2 × 2 tensor isomorphism over Z is in BQP for every input. This is the conclusion of their Theorem 1.7, now with a complete proof. | PROVED (same proviso) |
| 5 | The counterexample cubes fail coupling conditions (iii) and (iv). | PROVED |
| 6 | Classical polynomial-time reduction to principality *decision* for non-fundamental discriminants. | OPEN |

## Known versus new

- **Known:**
  - Bhargava's composition law for 2 × 2 × 2 cubes.
  - Hallgren's quantum algorithms for the regulator and the principal ideal problem.
  - The reduction principality ≤ tensor isomorphism of Grochow–Qiao–Stange–Sun, which is unaffected.
  - Their statement for fundamental discriminants.
- **Not found in the literature:**
  - the coupled criterion of row 1;
  - the repaired upper bounds of rows 2–4 for non-fundamental discriminants.
- **A second gap, also repaired.** The original proof allows the conjugation to be chosen separately in each slot. Proposition 2.1 fixes one field isomorphism for all three.

## Weakest step

Theorem B applies Hallgren's algorithm to invertible ideals and regulators of non-maximal real quadratic orders. His method uses only the infrastructure of reduced invertible ideals of a fixed discriminant, which exists for every order, and his Pell-equation application already covers Z[√d] for non-squarefree d. The error analysis for general conductors has not been re-checked here.

## Open questions

- Is 2 × 2 × 2 tensor isomorphism over Z classically polynomial-time reducible to principality decision for all discriminants? The coupling asks whether a unit lies in O_1^×O_2^×O_3^×, which in general is not the unit group of any order.
- Is it in coNP for non-fundamental discriminants? Membership in NP is proved in the companion package.

## Credits

M. Bhargava (higher composition laws); J. Grochow, Y. Qiao, K. Stange, X. Sun (arXiv 2611.00735); S. Hallgren (quantum algorithms for Pell's equation and the principal ideal problem); J. Buchmann and U. Vollmer (infrastructure of quadratic orders); D. Cox (orders and proper ideals).

Files: [Proof.md](Proof.md).
