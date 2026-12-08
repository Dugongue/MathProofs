# Exponential isomorphisms of class-2 nilpotent groups

**Status: written proof, not independently audited.**

Isomorphism of finitely generated nilpotent groups is decidable (Grunewald–Segal). This package shows that the isomorphisms themselves can be exponentially large in the presentation size, already for torsion-free class-2 groups of Hirsch length 6.

The examples are the integral Heisenberg group UT_3(Z[p√2]) and a twisted copy of it.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Central extensions G_φ of Z^n by Z^r with nondegenerate φ: isomorphisms G_φ → G_ψ ↔ pairs (A, C) with ψ(A·, A·) = Cφ | PROVED (standard) |
| 2 | For L = M_1 ⊕ M_2 ⊂ Q(√2)², the Pfaffian of the pencil of φ_L is c_L times the norm form of the trace dual of M_1M_2 | PROVED |
| 3 | (Theorem 2) G_1 = UT_3(Z[p√2]) and its twist G_2 (structure constants ≤ 6p²) are isomorphic, and every isomorphism acts on the centre as multiplication by ±ε^j (possibly composed with Galois conjugation), with \|j\| ≥ ⌊k/2⌋. For infinitely many p the central part has entries ≥ exp(c(p/log p)^{1/2}) | PROVED |
| 4 | The Mal'cev completions are isomorphic via data of height ≤ p | PROVED |
| 5 | Upper bound on least isomorphisms; NP membership of the isomorphism problem for these presentations | OPEN |

## Known versus new

- **Known:** decidability of isomorphism for f.g. nilpotent groups (Grunewald–Segal). The classification of class-2 torsion-free groups of Hirsch length 6 with rank-2 centre by λ-equivalence of binary quadratic forms (Grunewald–Segal–Sterling). The exponential lower bound for binary-form equivalence (Dietmann 2007).
- **Not found in the literature:** an explicit lower bound on the size of isomorphisms between f.g. torsion-free nilpotent groups in terms of presentation size (row 3).

## Weakest step

The size of the unit index k(p) for infinitely many inert p. This is proved in the companion package ExponentialWitnessesForIntegralTensorIsomorphism (Lemma 1.3). Everything else is linear algebra over Q(√2) plus the Pfaffian identity Pf(DᵀΩD) = det D · Pf Ω.

## Credits

F. Grunewald and D. Segal; F. Grunewald, D. Segal and L. Sterling; R. Dietmann. Also the tensor/group dictionary of J. A. Grochow and Y. Qiao.
