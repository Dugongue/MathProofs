# Product systems at fixed shape: the middle band shrinks from n < k < 3n to n + 2 ≤ k ≤ 2n

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** Informal mathematics.

A product system with n products asks for x ∈ Z^s with Ax = b (r linear equations) and λ_i(x)μ_i(x) = ν_i(x) for n triples of affine forms. At a fixed shape, write k = s − r. Instances are integer points of a coefficient space. "Generically decidable" means decidable off a proper Zariski-closed set of instances, which is a proportion 1 − O(1/H) of instances of height ≤ H.

Previously (package GenericDecidabilityAtFixedShape) generic decidability was known for k ≥ 3n and k ≤ n, and the band n < k < 3n was open. Full proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | k ≥ 2n + 1: generic instances satisfy the **integral Hasse principle**, with an explicit finite set of relevant primes, so they are decidable. Method: fibre over the values of the n forms μ_i (affine-linear fibres); the degeneracy locus has codimension ≥ k − 2n + 1 ≥ 2 (incidence count on a Grassmannian); then Ekedahl's sieve and local-global for linear systems over Z. | PROVED |
| 2 | k = n + 1: integer solutions of a generic instance have explicitly bounded height (elementary Runge argument: the curve has 2^n rational points at infinity), so it is decidable. | PROVED |
| 3 | For the completed variety, ω(D) ≅ O(2n − k), where D is the boundary. So the proved upper range is exactly the log Fano range. k = 2n is log Calabi–Yau (Markoff-type), and n + 2 ≤ k ≤ 2n − 1 has ω(D) ample with non-ample boundary components. Exact reason the band resists: zero-dimensional fibres below 2n + 1, and Runge fails above n + 1. | PROVED (geometry); band OPEN |
| 4 | H_1: no band left, generically decidable at every shape. H_2: the band is {4}. In general the band has n − 1 shapes instead of 2n − 1. Corrected: an earlier version said that H_2 is "decidable outright by the known result". That is not a published result. It is the project's unaudited informal package TwoProductSystemsDecidable, so k = 4 for n = 2 is closed only conditionally on it. | PROVED (H_1, and the band count); H_2 at k = 4 conditional |

The constant 3 improves to 2, and the lower end moves from n to n + 1.

## Audit (2026-12-07)

| # | Verdict | Notes |
|---|---|---|
| (G0), Lemmas 2.1–2.3 | VERIFIED | Lemma 2.1 is local-global for linear systems over Z, via Smith normal form. |
| Thm 2.4 (k ≥ 2n + 1) | VERIFIED-MODULO-UNREAD (Ekedahl's sieve, Poonen's form) | Minor repair: apply the sieve to V(g) over Z[1/S], which has codimension ≥ 2 by the choice of S. The flat closure of Z_Q can be strictly smaller mod p than the set actually excluded. |
| Thm 3.1 (k = n + 1, Runge) | VERIFIED | The height argument and the genericity of (iii) were re-derived. |
| Prop 4.1 | VERIFIED | |
| Cor 4.2(a), (c), (d) | VERIFIED | |
| Cor 4.2(b) | GAP-REPAIRED (relabelled) | "H_2 decidable" is an unaudited project result, not a known one. Unconditionally, n = 2 is generically decidable at every k ≠ 4. |

Classification: Ekedahl, Runge and Ax–Kochen–Ershov are CLASSICAL. The application to product systems is NOT-FOUND-IN-LITERATURE.

## What is known and what is new

Known and used: Smith normal form; Ekedahl's infinite Chinese remainder theorem / geometric sieve (Ekedahl 1991; Poonen 2003; Bhargava, arXiv 1402.0031); decidability of the theory of Q_p (Ax–Kochen, Ershov); Runge's method (Runge; Bombieri–Gubler §9.6; Levin, J. Théor. Nombres Bordeaux 2008). The fibration-plus-sieve strategy for integral points is standard in spirit (compare Loughran–Smeets, arXiv 1511.08027; Cao–Huang, arXiv 1906.06967).

New as far as our search shows: the application to product systems; the codimension count that makes the fibration work exactly from k = 2n + 1; the observation that the k = n + 1 members are Runge curves; and the log-geometric description of the remaining band.

## Open questions

1. k = 2n (log Calabi–Yau): is there an integral Hasse principle with Brauer–Manin obstruction for generic instances?
2. n + 2 ≤ k ≤ 2n − 1: effective degeneracy of integral points, e.g. Levin's higher-dimensional Runge after blowing up the boundary.
3. n = 3, k ∈ {5, 6} is the first open case.

## Credits

T. Ekedahl, B. Poonen and M. Bhargava (geometric sieve); C. Runge, E. Bombieri, W. Gubler and A. Levin (Runge's method); J. Ax, S. Kochen and Yu. Ershov (decidability of p-adic fields); D. Loughran, A. Smeets, Y. Cao and Z. Huang (fibration and sieve methods, for comparison).
