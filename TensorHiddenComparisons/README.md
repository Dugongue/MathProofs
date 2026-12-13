# Hidden tensor comparisons and recovery from ranks

These research notes concern finite fields. The general reduction from special linear to ordinary tensor isomorphism in [Chen et al., Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) remains open.

## Special linear comparisons

[The sharp query exponent](SharpQueries.md) proves a lower bound of $(q^{n-1}-1)/(18r^2)$ queries in a two-sided model with at most $r$ positions per side and subexponential query size. For fixed $q>2$ this matches the exponential rate of exhaustive vector marking. The result assumes a source with only scalar automorphisms and access to the hidden target only through the specified comparisons. A general reduction can read the target entries.

## Recovering information from ranks

* [Approximate basis recovery](WeightRecovery.md) uses linear programming and list recovery to reconstruct all but $O_q(a)$ basis lines from weights with uniform additive error $a$, in deterministic time $q^{O_q(a+1)}\operatorname{poly}(n)$. The last section explains a limitation of vector queries for finding generators.
* [Prescribing a common subspace](PolynomialMarks.md) gives a deterministic method for choosing the first two marked subspaces in the [projective pencil algorithm](../TensorProjectivePencils/PencilImages.md). The final completion step still has a quadratic exponent in the error parameter.
* [Rank estimates for pairs of contractions](ContractionEstimates.md) gives rank bounds using coordinatewise products and an algorithm for estimating Fourier coefficients under a bound on the distance from diagonal matrices.

## Ordinary isomorphism with a detector

The following three notes give conditional algorithms for a uniformly random source and an arbitrary target. A detector must distinguish a specified distribution with a hidden tangent condition from a uniform cube. No efficient detector is supplied.

1. [Recovering marked points](TangentDetector.md) derives a search algorithm from that distinguishing advantage.
2. [Using a small contraction quotient](TangentQuotient.md) reduces the number of guesses by solving for the induced linear maps.
3. [Contracting through one singular slice](SingularBridge.md) gives the strongest bound. For coranks in $[L,2L]$ with $L\to\infty$ and $L=o(\sqrt n)$, the time is $(1+T)q^{O_q(L)}\operatorname{poly}_q(n,1/\epsilon)$, where $T$ and $\epsilon$ are the detector time and advantage. With logarithmic $L$ this gives polynomial overhead and an arbitrarily small inverse-polynomial exceptional fraction by choosing the constant appropriately.

These estimates concern coverage of the source distribution. They give no unconditional subexponential algorithm for general ordinary cubes.
