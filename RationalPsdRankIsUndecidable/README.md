# Rational positive semidefinite rank is undecidable

**Status: written proof, not independently audited.** Uses as a named input that Z is Diophantine in Q (proved in Bhargava–Burungale, arXiv 2611.16130). Everything else is proved here by re-running Shitov's ∃R-hardness proof for psd rank over Q. No computation is used.

## Summary

The psd rank of a nonnegative matrix M is the least k such that M(i|j) = tr(A_i B_j) for k×k positive semidefinite A_i, B_j; it is the size of the smallest spectrahedral lift in the Gouveia–Parrilo–Thomas theory, the semidefinite analogue of nonnegative rank and extension complexity. Fawzi, Gouveia and Robinson showed that psd rank depends on the field (rational and real psd ranks can differ), and Shitov proved that real psd rank is ∃R-complete. We prove that **rational psd rank is Σ⁰₁-complete**: deciding psd_Q(M) ≤ r for rational M is exactly as hard as the halting problem. Real psd rank is decidable, so the rational–real gap is a non-computable function, and optimal rational psd factorizations have no computable size bound. The proof checks, lemma by lemma, that Shitov's reduction from polynomial equations to psd rank sends rational solutions to rational factorizations and back. The two places where his real argument uses square roots (Cholesky vectors and Gram–Schmidt) are replaced by range inclusions, rational congruences and rational projections. His bounded-domain step, which rescales by doubly exponential numbers, is replaced by a rational-point-preserving bounded encoding.

This is the semidefinite companion of the package RationalExtensionComplexityIsUndecidable, which treats nonnegative rank and linear extended formulations through Hexagon 2612.01153.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | {(M, r) : M rational nonnegative, psd_Q(M) ≤ r} is Σ⁰₁-complete | PROVED (input: Z Diophantine in Q) |
| 2a | psd_R is computable on rational matrices | PROVED (Tarski) |
| 2b | M ↦ psd_Q(M) − psd_R(M) is not computable | PROVED |
| 2c | No computable bound on the bit size of optimal rational psd factorizations | PROVED |
| 2d | psd_Q is upper but not lower semicomputable | PROVED |
| L | Rational versions of Shitov's Lemmas 4.4, 4.8, 5.2, 5.4, 5.5, 6.5, 6.6 and Observation 4.6 | PROVED |
| 3 | Rational semidefinite extension complexity of rational polytopes is undecidable | OPEN (no polytope realization theorem for psd rank, unlike 2612.01153 for nonnegative rank) |
| 4 | Fixed target rank: is psd_Q(M) ≤ r decidable for small fixed r (r = 2 is easy)? | OPEN |

## Open questions

1. **Polytopes.** Is there an analogue of Hexagon 2612.01153's construction P_A for psd rank, that is, a polytope whose semidefinite extension complexity over F equals psd_F(A) plus a field-independent constant? With it, Theorem 1 would give undecidability of rational semidefinite extension complexity.
2. **Fixed r.** The reduction targets 2k + 3 with k growing. Is there a fixed r₀ with psd_Q(M) ≤ r₀ undecidable? Shitov's reduction is not shape-uniform: the label set Σ(φ) depends on the values of partial sums.
3. **Hermitian and completely positive variants.** Shitov (FoCM 2024) proved ∃R-completeness for complex psd rank and cpsd rank. Do his reductions also preserve Q(i)-points, respectively rational points?
4. **Which subfields?** For which real fields K is psd_K computable? For real closed K it is, and for K = Q it is not, by Theorem 1. For a totally real number field K, H10 is undecidable (2612.08971, extending Bhargava–Burungale), and Siegel's four-squares theorem for totally positive elements replaces Lagrange in Lemma 3.1 (use some c ∈ Q that is not a square in K in place of 2). So the same proof should apply, but we have not checked it.

## Credits

- Y. Shitov, *The complexity of positive semidefinite matrix factorization*, SIAM J. Optim. 27 (2017), arXiv 1606.09065. The reduction is his; we verify that it is defined over Q.
- H. Fawzi, J. Gouveia and R. Z. Robinson, *Rational and real positive semidefinite rank can be different*, Oper. Res. Lett. 44 (2016).
- H. Fawzi, J. Gouveia, P. A. Parrilo, R. Z. Robinson and R. R. Thomas, *Positive semidefinite rank*, Math. Program. 153 (2015).
- J. Gouveia, P. A. Parrilo and R. R. Thomas, *Lifts of convex sets and cone factorizations*, Math. Oper. Res. 38 (2013).
- M. Bhargava and A. Burungale, arXiv 2611.16130.
- Hexagon 2612.01153, P. Graham (context: the linear case).
