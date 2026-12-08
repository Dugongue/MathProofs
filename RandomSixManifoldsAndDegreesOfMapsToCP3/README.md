# Random 6-manifolds and degrees of maps to CP³

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Question

For closed smooth simply connected spin 6-manifolds, Wall's invariants include an integral cubic form G, and the degrees of maps M → CP³ are exactly the values of G. In the worst case, "is there a map of degree 12?" is NP-hard, and for the single manifold #3CP³ the degree set is the sums of three cubes, whose decidability is open. Here we ask:
- What happens for random Wall manifolds?
- What happens for a fixed manifold #_k CP³ and a random degree?

## Results

Model: the cup-form coordinates μ_iii, μ_iij, μ_ijk are uniform in {−H, …, H}, subject to Wall's parity condition μ_iij ≡ μ_ijj (mod 2). Every such μ is realised (Wall; a compatible p₁ always exists).

| # | Statement | Status |
|---|---|---|
| 1 | With b₂ = b and fixed H ≥ 1: P(D(M, CP³) ≠ Z) ≤ (1 − (2H+1)^{−35})^{⌊b/5⌋}. On the complement, a linear-time certificate exists and maps of every degree are constructed in polynomial time | PROVED (elementary: a 5-block equal to x₁³ + ⋯ + x₅³, and the five-cubes identity) |
| 1′ | Hence the degree problem is generically decidable and generically solvable in polynomial time, with exponentially small abstention. The NP-hard instances (all coordinates even) have exponentially small probability | PROVED |
| 2 | Fixed b ≥ 17, d ≠ 0, H → ∞: P(d ∈ D(M, CP³)) → ∏_p ρ_p(b, d), the product of p-adic solvability probabilities | PROVED modulo the cited inhomogeneous Birch theorem and a sketched sieve tail |
| 3 | #_k CP³ with d uniform in [−X, X]: k = 2 has density 0, so "no" coarsely decides. k = 4 has density 1 (Davenport plus Demjanenko), so "yes" coarsely decides, unconditionally. k ≥ 5 is all of Z, in P | PROVED from cited theorems |
| 3′ | k = 3: the congruence test "d ≢ ±4 mod 9" coarsely decides D(#3CP³, CP³) iff almost all d ≢ ±4 mod 9 are sums of three cubes. That holds under V. Wang's hypotheses | PROVED equivalence; the conclusion is CONDITIONAL (Wang's hypotheses) |
| – | Errorless generic decision for k = 2, 3, 4; unconditional coarse decidability for k = 3 | OPEN |

**Exact picture.**
- Random Wall manifolds with many classes have every integer as a degree, except with probability exponentially small in b₂, and maps of each degree are found in polynomial time. The worst-case NP-hardness sits on an exponentially rare parity pattern.
- For fixed b₂ ≥ 17 and growing coefficients, the degree question is purely local (Birch), with a product of local densities as limiting probability.
- On the fixed manifolds #_k CP³, the average-case picture tracks the sums-of-k-cubes problem: trivially coarse for k = 2 and k = 4; for k = 3, coarse exactly when the conjectured density statement holds.

## Known versus new

Known: Wall's classification; Birch's theorem; the Ekedahl sieve; Davenport's almost-all theorem for four cubes; Demjanenko's theorem; Wang's conditional density theorem for three cubes; the five-cubes identity. Related: the Hasse principle for random Fano hypersurfaces (Browning, Le Boudec and Sawin) concerns homogeneous zeros in fewer variables, not the inhomogeneous representation used here. Not found in the literature: Theorems 1, 1′, 2 as statements about random 6-manifolds, and the coarse-decidability table of Section 3 phrased for degree sets.

## Weakest step

Theorem 2:
- the inhomogeneous form of Birch's theorem (cited);
- the tail estimate of the sieve. Degenerate binary cubic restrictions mod p are treated only in outline.

Theorem 1 is elementary, but its constant (2H+1)^{−35} is poor.

## Open questions

1. A rate in Theorem 1 uniform in H, for example via Birch on random 17-blocks.
2. Errorless generic algorithms for sums of four cubes on d ≢ ±4 mod 9: is Demjanenko's argument polynomial-time constructive?
3. An unconditional positive lower density for sums of three cubes.
4. The probability that a random Wall manifold with fixed b₂ ≥ 17 has every integer as a degree, as H → ∞.

## Credits

C. T. C. Wall; B. J. Birch; T. Ekedahl; B. Poonen and M. Stoll; M. Bhargava, J. E. Cremona, T. Fisher, N. G. Jones and J. P. Keating; H. Davenport; V. A. Demjanenko; V. Y. Wang; D. R. Heath-Brown; T. D. Browning, P. Le Boudec and W. Sawin; H. Duan and S. Wang.
