# PellExponentialLinksOverPolynomialRings

**Status: written proof, not independently audited.**

## Question

Over k[z] (k = Q̄ or C, coefficients in Z[z]), Hilbert's tenth problem is decidable for systems of generic fibre dimension ≤ 1 (conditionally on effective inputs for hyperbolic curves) and undecidable in fibre dimension 11 (products of Pell tori, package `ProductsOfPellToriOverPolynomialRings`). What is the least undecidable fibre dimension μ?

## Results

| Claim | Status |
|---|---|
| Theorem A: μ ≤ ν for any ν such that integer equations in ν unknowns are undecidable. So μ ≤ 11 (Sun 2021) and **μ ≤ 9 conditional on Sun's 2026 preprint** (9 integer unknowns) | PROVED (the 9 is conditional on an unrefereed preprint) |
| Lemma 2.1–2.2: the scaled Pell tori a² − z(z − β)b² = 1. The index n is visible at both ramified points 0 and β; the Pell values X_n(m), Y_n(m) are visible at split points | PROVED |
| Theorem B: in fibre dimension r (r scaled Pell tori), besides polynomial equations in the r indices, one can impose links "polynomial relation between n_j and Pell values X_{n_i}(m), Y_{n_i}(m)" at the ramified point β_j, and fixed-base Pell relations at split points, with no extra fibre dimension | PROVED |
| Corollary C: μ ≤ ν_exp ≤ ν, where ν_exp is the least undecidable number of unknowns for this Pell-exponential language; together with the earlier reduction to exponential–polynomial equations, fibre dimension r for products of 1-dimensional tori is an r-unknown fixed-base exponential–polynomial problem | PROVED |
| Proposition D: integral points of an s-dimensional torus component have rank ≤ s, so each fibre dimension carries at most one free integer | PROVED (sketch for non-split tori of dimension ≥ 2) |
| Natural-number bounds (8 or 9 unknowns) do not transfer: the index sign is invisible algebraically (torus symmetry n ↦ −n) | Observation; sign-free encoding OPEN |

## Open questions

- Is the Pell-exponential language of Theorem B undecidable in fewer than 9 integer unknowns? This would lower μ directly.
- Fibre dimension 2: it already contains integer points on plane curves and one-variable Pell-exponential equations P(n, Y_n(2)) = 0. Is it decidable?
- A sign-free way to force a torus index to be ≥ 0 without extra fibre dimension (it would give μ ≤ 8 from the preprint's natural-number bound).

## Credits

- Jan Denef: Pell equations over polynomial rings and the evaluation b(1) = n.
- Zhi-Wei Sun: 11 integer unknowns (Sci. China Math. 2021), and 9 integer / 8 natural unknowns (arXiv:2609.01594, preprint).
- Yuri Matiyasevich and James P. Jones: 9 natural-number unknowns.

Files: `Proof.md`.
