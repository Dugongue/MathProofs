# Compact certificates for integral cube isomorphism

**Status: written proof, not independently audited.**

Isomorphic 2 × 2 × 2 integer tensors can need witnesses of exponential bit length (package ExponentialWitnessesForIntegralTensorIsomorphism). This package shows that the problem is nevertheless in NP. The certificates are compact witnesses: products of powers of small matrices, checked by chains of small ideals. It also proves the matching plain upper bound, so the worst-case least witness has bit length 2^{Θ(s)}. Finally, it exhibits two cubes with identical associated quadratic forms that are not isomorphic. This shows that a published reduction to principal-ideal testing needs repair for non-fundamental discriminants.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Normal form. A non-degenerate integer cube is isomorphic over Z to multiplication L_1 × L_2 → L_3 for lattices in a 2-dimensional algebra K (quadratic field, Q × Q, or dual numbers), computable in polynomial time. Its isomorphisms are exactly (λ_1φ, λ_2φ, λ_1λ_2φ) with λ_1φL_1 = L'_1, λ_2φL_2 = L'_2, λ_1λ_2φL_3 = L'_3 | PROVED |
| 2 | The cubes T = 3·(multiplication of Z[3√2]) and T' (entries (9,−2), (−36,9), (−36,9), (162,−36)) have identical forms Q_1 = Q_2 = 9x² − 162y², Q_3 = 162x² − 9y² (D = 5832) but are not isomorphic (entry gcd 3 vs 1). Any test that uses only the three forms or their ideal classes is unsound for non-fundamental discriminants | PROVED |
| 3 | On projective cubes (in particular for fundamental D) the coupling is vacuous: isomorphism ⇔ ∃φ ∈ Gal with two ideal-class equalities | PROVED |
| 4 | (Theorem A) 2 × 2 × 2 TI over Z is in NP. Certificates are compact witnesses (products of binary-exponent powers of polynomially many commuting small rational matrices), verified deterministically by chains of small ideals | PROVED |
| 5 | (Theorem B) Some witness has entries ≤ exp(C·D log D) ≤ exp(C'H⁴ log H); polynomial bit length unless D > 0 is a non-square. With the earlier lower bound: least witness bit length 2^{Θ(s)} in the worst case | PROVED (upper); lower bound from the earlier package |
| 6 | Principality decision in real quadratic orders ≤_Karp 2 × 2 × 2 TI over Z | PROVED |
| 7 | For fundamental discriminants, 2 × 2 × 2 TI over Z is in NP ∩ coNP | CONDITIONAL on GRH (via Thiel's theorem) |
| 8 | coNP for general discriminants; TI ≤ PIP on non-projective cubes; the BQP bound for non-fundamental discriminants | OPEN |

Model: bilinear-map model, GL_2(Z)³, no permutation of modes. All array conventions give the same orbits, and the compact format is closed under inverses and transposes.

## Known versus new

- **Known:**
  - Compact representations of quadratic and algebraic integers (Buchmann–Thiel–Williams 1995; Thiel, J. Complexity 11 (1995)).
  - Principal ideal testing in NP, and in NP ∩ coNP under GRH (Thiel).
  - Bhargava's parametrisation of 2 × 2 × 2 cubes (Ann. Math. 2004).
  - The equivalence of 2 × 2 × 2 TI over Z with principality decision was claimed by Grochow–Qiao–Stange–Sun (arXiv 2611.00735, Theorem 1.7). The direction PIP ≤ TI (row 6) is theirs, in a slightly different construction.
  - Dirichlet's class number formula for orders; Kronecker's classification of singular pencils.
- **Not found in the literature:**
  - The coupled lattice-triple description (row 1) in this elementary form.
  - The counterexample of row 2, and the observation that the proof of Theorem 1.7 in arXiv 2611.00735 uses Bhargava's parametrisation outside the fundamental case and drops the coupling κ_1κ_2κ_3 = 1. Their Theorems 4.3–4.4 themselves are stated for fundamental discriminants and are not contradicted.
  - NP membership of 2 × 2 × 2 TI over Z (row 4); the plain witness upper bound and the resulting 2^{Θ(s)} law (row 5).

## Weakest step

- The bookkeeping in Theorem B: discriminants of the multiplier rings via formula (3.1), and the regulator bound for the intersection orders. The constants are crude, but the exponent being polynomial in H is all that is used.
- The degenerate cases (Lemma 1.3) are argued briefly via Kronecker's classification.
- Row 7 rests on Thiel's GRH result as reported in the literature. We did not re-derive it.

## Open questions

1. Is 2 × 2 × 2 TI over Z in coNP (under GRH) for all discriminants? The extra ingredient is certifying that an explicit unit is not in O_1^×O_2^×O_3^×.
2. Does 2 × 2 × 2 TI over Z reduce to principal-ideal testing on non-projective cubes?
3. Which larger formats keep compact certificates? See the companion package CompactCertificatesForIntegralPencilIsomorphism for 2 × n × n pencils with irreducible determinant.

## Credits

M. Bhargava (higher composition laws). J. Buchmann, C. Thiel, H. C. Williams (compact representations). C. Thiel (short proofs, NP and coNP bounds). J. A. Grochow, Y. Qiao, K. E. Stange, X. Sun (2 × 2 × 2 TI over Z and principality). F. Grunewald and D. Segal (integral orbit problems). D. A. Cox (forms and orders).
