# Extensions of the sharp smooth immersion cutoff

This folder extends [the even-codimension immersion cutoff](../SmoothImmersionCutoff/README.md) in several directions. That result says:

> For every even codimension c ≥ 2, smooth immersibility of closed simply connected m-manifolds in R^{m+c} is decidable for m ≤ 2c+1 and computably enumerable complete for m ≥ 2c+2.

**Status.** All proofs here are written informal proofs for specialist review. None is refereed and none is formalized in Lean. Where a step is only plausible, or depends on a gap, the file says so. Priority beyond the sources checked is provisional.

## Main results

| Result | Statement | Status | File |
|---|---|---|---|
| Arbitrary fundamental group | Even c, closed orientable m-manifolds with any π1: decidable for m ≤ 2c, c.e.-complete for m ≥ 2c+1. At m = 2c+1, inputs with first Betti number s are equivalent to s simultaneous integral quadratic equations. | written proof | [AnyFundamentalGroup.md](AnyFundamentalGroup.md) |
| Embeddings with boundary | Even c: smooth embeddability of compact m-manifolds with boundary in R^{m+c} is c.e.-complete for m ≥ 3c+3 (3c+5 if simply connected). Manin–Weinberger Thm 4.2 gives undecidability for m ≥ 10c+1. | written proof | [EmbeddingsWithBoundary.md](EmbeddingsWithBoundary.md) |
| PL locally flat codimension 2 | Closed oriented PL m-manifolds: decidable for m ≤ 4, c.e.-complete for m ≥ 5. Manin–Weinberger Thm 3.1(iv) gives undecidability for m+2 ≥ 10. | written proof | [PLCodimensionTwo.md](PLCodimensionTwo.md) |
| Complexity | P below dimension 2c for any π1. Explicit polynomial criteria in codimension 2. NP-hard at m = 2c+1 with π1 = Z, by a polynomial-size construction. Fixing rational Pontryagin data alone keeps c.e.-completeness. | written proofs; NP membership open | [Complexity.md](Complexity.md) |
| Two quadratic equations | At m = 2c+1 and b_1 = 2, immersibility sits between pairs of integral quadratic forms and pairs with congruence conditions. Five decidable subclasses are given. The 4-variable slice contains integral points on affine log K3 surfaces. | written proof; decidability open | [TwoQuadraticEquations.md](TwoQuadraticEquations.md) |
| Topological immersion | Even c ≥ 6, m ≤ 5c/2 − 5, any π1: decidable. Smooth is c.e.-complete in part of this range (from c ≥ 12 with any π1, from c ≥ 14 simply connected), so the smooth and topological problems differ. Codimension two: topological equals smooth. | written proof, modulo cited theorems | [TopologicalImmersion.md](TopologicalImmersion.md) |
| Closed embeddings | Open for m ≥ 2c−2. Proved barriers: oriented sources force e = 0, codimension-0 pieces inherit it, and the Haefliger–Wu stage is decidable at every m. Non-orientable sources are the one loophole. | barriers proved; problem open | [ClosedEmbeddings.md](ClosedEmbeddings.md) |
| Simply connected with boundary, m = 2c+1 | Decidable with at most two boundary components. In general equivalent to quadratic systems with a Lagrangian rank constraint. | partial proof; general case open | [SimplyConnectedBoundary.md](SimplyConnectedBoundary.md) |
| Odd codimension | ⟨τ_c, τ_c⟩ ≠ 0 for c = 9, 11, 13 and = 0 for c = 1, 3, 7, 15. The slice construction gives no hardness unless c ≡ 1 mod 8. | computations from the literature; complexity open | [OddCodimension.md](OddCodimension.md) |
| CP targets | Even c ≥ 10: immersing 2c-manifolds in CP^{3c/2} is c.e.-complete on one homotopy type, below the Euclidean cutoff. One even quartic equation is Diophantine-universal. | plausible; two gaps stated | [ComplexProjectiveTargets.md](ComplexProjectiveTargets.md) |
| Further cases | Non-orientable manifolds, manifolds with boundary, free group actions, targets CP^k and stably parallelizable manifolds, stable almost complex structures and Lagrangian immersions (both decidable). | mixed; see file | [FurtherCases.md](FurtherCases.md) |
| Notes on the base proof | Three corrections to the exposition of the original cutoff proof. | review notes | [BaseProofNotes.md](BaseProofNotes.md) |

## How the picture fits together (even c)

| Dimension m | Input class | Complexity of immersibility in R^{m+c} |
|---|---|---|
| m ≤ 2c−1 | any π1, orientable | P (normal-map input model) |
| m = 2c | any π1, orientable | decidable; exact complexity open |
| m = 2c+1 | b_1 ≤ 1 | decidable; NP-hard for b_1 = 1 |
| m = 2c+1 | b_1 = 2 | open; equivalent to a problem about pairs of integral quadratic equations |
| m = 2c+1 | b_1 large (some fixed s₀) | c.e.-complete |
| m ≥ 2c+2 | simply connected, one homotopy type | c.e.-complete |

The rational mechanism in every hard case is the identity p_{c/2} = e² for oriented rank-c bundles with c even. Structures whose classifying maps are H-maps, such as stable almost complex structures and the complexified tangent bundle for Lagrangian immersions, carry only linear data. Their existence is decidable in every dimension.

## Open questions
1. **Pairs of quadratics.** Is the integral solvability of two simultaneous quadratic equations in arbitrarily many variables decidable? This is equivalent to immersibility at m = 2c+1 with b_1 = 2, up to congruence conditions.
2. **NP membership at m = 2c+1, b_1 = 1.** The Euler class of every normal bundle can need exponentially many bits, so a certificate must be indirect. The missing input is a succinct-certificate theorem for one inhomogeneous integral quadratic in many variables.
3. **Simply connected, m = 2c.** For c ≡ 2 mod 4 and c ≥ 6, middle forms are forced to be even. NP-hardness would follow from (c−3)-connected 2c-manifolds with a definite even middle form and a prescribed Sq² action.
4. **Closed embeddings** in even codimension. Hardness must come from embedding-calculus stages T_k with k ≥ 3, or from non-orientable sources ([ClosedEmbeddings.md](ClosedEmbeddings.md)).
5. **Lagrangian-type systems.** Their decidability settles compact simply connected manifolds with boundary at m = 2c+1 ([SimplyConnectedBoundary.md](SimplyConnectedBoundary.md)).
6. **CP targets.** Close the realisation and residue gaps of [ComplexProjectiveTargets.md](ComplexProjectiveTargets.md).
7. **Odd c = 9.** Compute the Samelson products ⟨ξ̃, ξ̃⟩ and ⟨τ_9, ξ̃⟩ in π_16 SO(9) ([OddCodimension.md](OddCodimension.md)).
8. **Topological immersion** for c = 4, and above the Krannich–Randal-Williams range.

## Credits and sources
- **Manin–Weinberger**, *Algorithmic aspects of immersibility and embeddability*, [arXiv:1812.09413](https://arxiv.org/abs/1812.09413). Source of the input model, the immersion and embedding thresholds compared above, and the M × D^k embedding construction.
- **Čadek–Krčál–Vokřínek**, [arXiv:1307.6444](https://arxiv.org/abs/1307.6444). Polynomial-time lifting in the stable range.
- **Manin**, *Rational homotopy type and computability*, [arXiv:2007.10632](https://arxiv.org/abs/2007.10632).
- **Classical inputs:**
  - Hirsch–Smale immersion theory;
  - Grunewald–Segal on integral quadratic equations;
  - Kervaire–Milnor almost-parallelizable manifolds;
  - Wall's surgery theory;
  - Galatius–Randal-Williams, [arXiv:2208.11507](https://arxiv.org/abs/2208.11507);
  - Krannich–Randal-Williams, [arXiv:2109.03500](https://arxiv.org/abs/2109.03500);
  - Kachi–Mukai (Math. J. Okayama Univ. 42, 2000), and the homotopy-group tables in [arXiv:2610.28447](https://arxiv.org/abs/2610.28447);
  - Epelbaum, [arXiv:2406.07788](https://arxiv.org/abs/2406.07788).
- **Number-theory sources** for the pair problem are cited in [TwoQuadraticEquations.md](TwoQuadraticEquations.md).
