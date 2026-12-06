# Frontier open questions I

Answers to recently posed open questions in four areas: integer tilings, ℓ-ary partitions, Rupert's problem and achievement sets of series.

**Status: written proofs, informal, not independently audited.** One result depends on a 2025 preprint, used as a black box; this is marked below.

## Results

| Question | Result | Status | Proof |
| --- | --- | --- | --- |
| Greenfeld–Tao, Question 1.11 ([arXiv:2505.06757](https://arxiv.org/abs/2505.06757)): is bounded integer solvability of f∗a = g in Z² decidable, for f finitely supported and g periodic? | **Yes.** In every Zᵈ, a periodic integer solution exists iff ⟨g,μ⟩ ∈ Z for every rational μ on Zᵈ/NZᵈ with f̃μ in the ideal vanishing on the torsion points of V(f̃). This condition is decidable. Their Theorem 1.8 (bounded ⇒ periodic in Z²) then answers the question. | Written proof | [IntegerTilingDecidability.md](IntegerTilingDecidability.md) |
| Greenfeld–Tao, Question 1.12 | Reduced: it is equivalent to "a bounded integer solution satisfies the criterion above". | Partial | same file |
| Calkin–Wilf problem CW2, as restated by Coons ([arXiv:2611.08109](https://arxiv.org/abs/2611.08109)) | **Yes.** For k = aℓ+r with ℓ ≤ k < ℓ², max_{n<ℓ^{m+1}} b_{k,ℓ}(n) = y_m, where y_{m+2} = a·y_{m+1} + min(r+1, a+1)·y_m. Maximal growth is linear only at k = ℓ²−1. | Written proof | [CalkinWilfMaximalGrowth.md](CalkinWilfMaximalGrowth.md) |
| Coons: is the limsup growth exponent strictly increasing in k? | **No.** It fails at (ℓ−1)(ℓ−2)/2 consecutive pairs below ℓ²; the first is ℓ = 3, k = 4, 5. | Written proof | same file |
| Coons: the liminf question | **No.** b_{k,ℓ}(ℓ^m − 1) = 1 for ℓ−1 ≤ k ≤ max(ℓ, 2ℓ−3). | Written proof | same file |
| Głąb–Prus-Wiśniowski survey, Problem 6 ([arXiv:2512.17285](https://arxiv.org/abs/2512.17285)) | For every q ∈ (q₁, 1), where q₁ ≈ 0.6823 is the real root of q³+q−1, the sequence (qⁿ) has an explicit periodic subsequence whose achievement set is a Cantorval. The range (1/2, q₁] remains open. | Partial. Depends on Nowakowski's criterion ([arXiv:2512.17761](https://arxiv.org/abs/2512.17761)), except q = 3/4, which is proved directly. | [CantorvalGeometricSubsequences.md](CantorvalGeometricSubsequences.md) |
| Same survey, Problem 13 | The constant 3 is sharp. | Written proof (short) | same file |
| Satheeskumar–Benoit §5 ([arXiv:2608.14912](https://arxiv.org/abs/2608.14912)): Nieuwland number of a centrally symmetric polytope vs its polar | For long prisms Q×[−L,L], the Nieuwland number is diam(Q)/minwidth(Q). For symmetric Q the polar bipyramid has the same value, so duality holds on this family. Corollary: a circular cylinder at least as tall as it is wide is not Rupert. | Written proof; partial answer | [RupertPrismsAndSamuraiFunctions.md](RupertPrismsAndSamuraiFunctions.md) |
| Steininger–Yurkevich §3 ([arXiv:2609.10788](https://arxiv.org/abs/2609.10788)): samurai functions | Samurai bounds are complete: a solid is non-Rupert iff some samurai function is constant on its projections. This is tautological as a proof method. | Written proof | same file |

## Open

- Greenfeld–Tao Q1.12 in dimension d ≥ 3.
- Problem 6 on (1/2, q₁]. The criterion used here cannot reach q ≤ 1/φ.
- Whether Nieuwland duality fails for a long bipyramid paired with a thin plate.

## Credits

The questions belong to the cited authors. The tools used are Greenfeld–Tao's Theorem 1.8, Laurent's torsion theorem (effective by Beukers–Smyth and Aliev–Smyth), Nowakowski's Cantorval criterion, and the k = ℓ case of the partition bound due to Defant and to Coons–Spiegelhofer.
