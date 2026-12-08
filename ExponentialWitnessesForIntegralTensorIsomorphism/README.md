# Exponential witnesses for integral tensor isomorphism

**Status: written proof, not independently audited.**

Tensor isomorphism over Z is decidable (Grunewald–Segal), and for 2 × 2 × 2 tensors it is polynomial-time equivalent to principality testing in real quadratic orders (Grochow–Qiao–Stange–Sun, arXiv 2611.00735). This package proves that the witnesses themselves cannot be short. Already in format 2 × 2 × 2, isomorphic integer tensors can require isomorphisms whose bit length is exponential in the input size.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For O = Z[p√2], p ≡ ±3 (mod 8): the isomorphisms between the module tensors t_L : O × L → L are exactly (uφ, λφ, uλφ) with φ ∈ Gal, u ∈ O^×, λφ(L) = M | PROVED |
| 2 | (Theorem 1) For infinitely many p, the tensors t_O and t_{ε^m O} (ε = 1 + √2, m = ⌊k/2⌋, k the unit index) are isomorphic, have height ≤ 6p², and every isomorphism has an entry ≥ exp(c(p/log p)^{1/2}). Least witness bit length 2^{Ω(s)} | PROVED |
| 3 | For every polynomial q, some isomorphic 2 × 2 × 2 integer tensors have no witness of bit length ≤ q(s) | PROVED |
| 4 | In every format, the least integral witness is bounded by a computable function of the size | PROVED (from KNOWN decidability) |
| 5 | Over Q the same pairs have witnesses of height ≤ p | PROVED |
| 6 | Matching upper bound 2^{O(s)} for 2 × 2 × 2; TI over Z in NP via compact certificates; witness law over Q | OPEN |

Model: bilinear-map model over Z, three independent GL(Z) actions (Proof.md §0). In format 2 × 2 × 2 the size statements do not depend on whether some modes use inverse transposes.

## Known versus new

- **Known:** decidability of integral orbit problems (Grunewald–Segal, Ann. Math. 1980). Equivalence of 2 × 2 × 2 TI over Z with principality decision (Grochow–Qiao–Stange–Sun 2026, via Bhargava). The binary quadratic form analogue: integrally equivalent binary forms can need transforming matrices of size exp(cH^{1/2}) (Dietmann, Math. Proc. Camb. Phil. Soc. 143 (2007), Theorem 1, built on Pell-type equations). That generators of principal ideals in real quadratic orders can be exponentially large is classical, and it is the reason compact representations are used.
- **Not found in the literature:** the explicit witness-size lower bound for tensor isomorphism over Z (rows 2–3), the complete description of the transporter for module tensors over a quadratic order (row 1, elementary), and the Z-versus-Q contrast on the same family (row 5).

## Weakest step

Lemma 1.3, that the unit index k(p) is ≥ c(p/log p)^{1/2} for infinitely many inert p. The proof is a short counting argument plus the prime number theorem in progressions mod 8. A secondary point is the convention-independence of the size bound, which uses the 2 × 2 format.

## Contrast with bilinear Manin problems

Unbounded Manin bilinear problems have least witnesses that eventually dominate every computable function. For integral tensor isomorphism the least witnesses grow at least exponentially in bit length and at most computably.

## Credits

F. Grunewald and D. Segal (integral orbit problems). J. A. Grochow, Y. Qiao, K. E. Stange and X. Sun (complexity of tensor isomorphism over commutative rings, the 2 × 2 × 2 case). M. Bhargava (higher composition laws). R. Dietmann (lower bound for binary forms).
