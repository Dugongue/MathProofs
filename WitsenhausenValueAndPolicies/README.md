# Witsenhausen control · ProofAtlas 359

**Research notes, 15 December 2026.** We propose an exact solution by convergent limits for the scalar Gaussian problem. The cost has a certified error at each stage. The policies converge in mean square on the same underlying Gaussian inputs, even if the optimum is nonunique. The proof does not give a general stopping rule for distance to the particular selected optimizer. The [audit and prior claims](WReview.md) explain the scope, earlier results and remaining questions. The proposal awaits independent review.

Throughout, the source standard deviation is $\sigma$, the noise variance is one, and $k$ is the actual weight multiplying the squared first control. Thus the usual benchmark with parameter $0.2$ uses $k=0.04$ and $\sigma=5$. The first state $f(x)$ corresponds to control $f(x)-x$, and the second estimate $g(y)$ corresponds to control $-g(y)$.

## Constructing the answer

1. [The value series and optimal policies](AtlasControl.md) gives the core proof. Finite tests describe every optimum up to null changes and select one convergent sequence. Section 7 bounds the errors of a list covering all optima.
2. [Precision and running time](WPrecision.md) replaces the large action grids by polynomial integration and real algebraic decision procedures. For fixed positive rational parameters the proposed time bound for cost error $2^{-p}$ is $2^{O_{k,\sigma}(p\log(p+2))}$ bit operations.
3. [Posterior stability and selection](WSelection.md) proves a sharp stability bound under shared noise, counts large fluctuations of the original sequence and treats computability when an optimum is isolated.

## What the policies look like

* [Recurrent jumps and decoder transitions](WStructure.md) proves that every optimum has large jumps on both tails in a region including the benchmark. It also estimates complex poles and the loss from imposing a slope limit on the decoder. Section 8 extends the region to sufficiently small weights at every $\sigma>1/2$.
* [Slope limits on the first controller](WRamps.md) derives the leading cost of replacing the jumps by ramps. The coefficient is a minimum over optimal pairs of a sum of integrals across jumps.
* [Small weights and the gain over affine control](WCheap.md) computes a leading equivalent for the improvement, including its constant, for fixed $\sigma>1/2$. It locates the two transitions out of the central region and derives the limiting decoder profile.

The [five reproducible checks](WChecks.md) test individual calculations. The arguments are mathematical manuscripts. A full numerical implementation and formal verification remain open tasks.
