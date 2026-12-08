# Free divisibility conditions and the sign barrier for Pell tori over polynomial rings

**Status: written proof, not independently audited.**

## Question

Over k[z] (k = Q̄ or C), products of r Pell tori a² − z(z − β)b² = 1 carry r integer indices, and Hilbert's tenth
problem in generic fibre dimension r contains integer equations in r unknowns, plus Pell-exponential links (package
PellExponentialLinksOverPolynomialRings). The least undecidable fibre dimension μ satisfies μ ≤ 11, and μ ≤ 9 under a
2026 preprint. Two questions were left open there: can one go below 9 integer unknowns, and can a torus index be forced
to be ≥ 0 without extra fibre dimension (which would let natural-number bounds, 8 unknowns in the same preprint, apply)?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For tori of one shape, the divisibility L′(n) \| L(n) between any two integer linear forms in the indices can be imposed **with no extra fibre dimension** (divisibility of Chebyshev polynomials U_{N−1} \| U_{M−1} iff N \| M, plus the torus group law) | PROVED |
| Cor 1.3 | μ ≤ ν_div ≤ ν, where ν_div is the least undecidable number of integer unknowns for polynomial equations plus linear divisibilities. An unknown that occurs only as a cofactor q in one equation q·L′(n) = L(n) costs no fibre dimension | PROVED (criterion; not traced through any published 9- or 11-unknown construction) |
| Lemma 2.1 | These divisibilities are sign-blind (invariant under each index involution n_j ↦ −n_j) | PROVED |
| Thm 2 | No one-index positivity gadget: any conjunction of fixed-point conditions (values and jets, ramified or split) and Chebyshev divisibilities on one index that holds for all large n holds for all n ∈ Z. So N is not cut out this way | PROVED |
| Prop 3 | Fibre dimension 2 with two same-shape tori: base equations, split equations (no jets) and divisibilities together are decidable, under the same hypotheses as the existing fibre-dimension-2 decision procedure (announced effective Siegel for genus ≥ 2 base-curve components; unconditional for genus ≤ 1) | CONDITIONAL as stated; the new divisibility step is PROVED (uses Lipshitz's decidability of existential (Z, +, \|)) |
| Main question | Undecidability in fewer than 9 integer unknowns; a sign-free positivity gadget with several indices or general moving moduli | OPEN |

## Open questions

- Does some published small-unknown construction have an unknown used only as a cofactor against a linear form? That
  would lower the fibre-dimension bound by one through Corollary 1.3.
- A positivity gadget that couples several indices, or uses a moving modulus not of Chebyshev-linear type; or a no-go
  covering all moving moduli.
- Fibre dimension 2 with split jets and divisibilities; fibre dimension 3 now contains polynomial equations with free
  divisibilities n_1 | n_2.

## Credits

J. Denef (Pell equations over polynomial rings); L. Lipshitz (existential theory of addition and divisibility);
Z.-W. Sun (11 integer unknowns, published; 9 integer and 8 natural unknowns, preprint arXiv:2609.01594); Y. Matiyasevich
and J. P. Jones (9 natural unknowns); classical Chebyshev polynomial facts (T. J. Rivlin). Builds on repository packages
PellExponentialLinksOverPolynomialRings, ProductsOfPellToriOverPolynomialRings, PellToriFibreDimensionTwoDecidable,
FixedBaseExponentialEquationsAndPellToriDecidability.

Proofs: [Proof.md](Proof.md).
