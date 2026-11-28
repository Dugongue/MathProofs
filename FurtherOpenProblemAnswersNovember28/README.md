# Seven answers to open questions

| Question | Answer | Proof |
| --- | --- | --- |
| [Kynčl’s maximum conjecture](https://mathoverflow.net/a/337289) | In a regular graph, the maximum number of distinct positive exponents in one supported graph-polynomial monomial equals the degree. A minimum-degree deletion order gives a degeneracy bound for general graphs. | [Proof](GraphPolynomialRad.md#kynčls-maximum-conjecture) |
| [Minimum-exponent follow-up](https://mathoverflow.net/questions/337187/chromatic-number-and-graph-polynomial#comment843286_337289) | The eight-vertex Möbius ladder refutes the proposed minimum of chromatic number minus one. | [Proof](GraphPolynomialRad.md#the-minimum-conjecture-fails-on-the-eight-vertex-möbius-ladder) · [Lean certificate](GraphPolynomialMinRad.lean) |
| [Gerling’s multiorbital converse](https://arxiv.org/html/2609.01866v5#S3.SS8) | Two faithful actions of C₃₀ on the same 242-leaf star have identical multiorbital bivariate chromatic polynomials and different orbital polynomials. | [Proof](MultiorbitalCounterexample.md) |
| [Chen’s permanent congruences](https://mathoverflow.net/questions/404768) | Proves the prime congruence, refutes the proposed prime-power congruence, and proves it in the range n ≥ 2h for odd primes. The note credits Fu, Lin and Sun for the earlier Euler formula. | [Proof](ChenPermanentCongruences.md) |
| [Signed Laplacian permanent](https://mathoverflow.net/questions/269925) | Extends Bapat’s sharp lower bound to every edge signing, with a weighted version and an equality classification. | [Proof](SignedLaplacianPermanent.md) |
| [Inverse boundary moments](https://mathoverflow.net/questions/229107) | Classifies smooth Jordan domains with eventually vanishing negative arclength moments and determines exactly when the vanishing forces a circle. | [Proof](NegativeBoundaryMoments.md) |
| [Schatten prefix rearrangement](https://mathoverflow.net/questions/490183) | For pairwise orthogonal left supports, one ordering achieves the optimal exponent min(1/2, 1/p) simultaneously for every prefix in the Schatten p-norm. | [Proof](SchattenPrefixRearrangement.md) |

The Möbius ladder certificate was checked independently with Lean 4.33.1 and uses only the standard axioms. All seven answers include complete informal proofs. The proofs link to the original questions and credit the prior results they use.
