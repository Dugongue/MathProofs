# Alternating quotients, design graphs and arithmetic tensor rank

Six proof notes for independent review. The graph results concern full automorphism groups and uncolored graphs. The arithmetic results connect field intersections to ordinary tensor rank. Statements using recent uniformity estimates are distinguished below.

## Graphs

* [Fixed kernels](FixedKernels.md). For a fixed finite kernel with a central involution, the minimum graph order for an alternating quotient is a fixed sum of near-central binomial coefficients up to additive $O_K(n^2)$ on each residue class modulo four. The limiting ratio to the central binomial coefficient is integral. For cyclic kernels of order $2^r$, $r\ge3$, the error relative to $2^r\binom n{\lfloor n/2\rfloor}$ is bounded. This refines the [prescribed-kernel dichotomy](../HexagonExtremalProblems/PrescribedKernel.md).
* [Latin squares and Steiner triple systems](LatinSquares.md). Outside a fraction $\exp(-\Omega(n^2))$ of either labelled model, 5-WL gives every vertex a distinct diagonal color. In the Steiner model four generators suffice with the same tail. For Latin squares a separate switching argument gives 4-WL with a weaker tail. Here $n$ is the design order.
* [Recovery after hidden flips and noise](NoisyDesigns.md). A three-variable counting formula recovers either design graph under simultaneous unknown block flips, independent noise and adversarial local changes, subject to the stated size and noise bounds. The discreteness estimates transfer to the observed graph.

## Arithmetic

* [Independent fields](IndependentFields.md). A genus criterion characterizes finite partition of the full specialization parameters into families independent over the solvable closure. Over the rationals the criterion is automatic. One can select simultaneously from disjoint progression blocks, with optimal logarithmic order in the degree of a further base change.
* [Arithmetic rank](ArithmeticRank.md). For a concise geometrically diagonal tensor of dimension $d$ and order at least three, power $d-1$ detects every proper decrease of the permutation group. This is sharp. The argument also gives uniform specialization estimates for polynomial tensor families without a supplied splitting equation.
* [Mixed ranks](MixedRanks.md). When the joint group contains the product of the alternating groups and each projection is symmetric, mixed ranks encode exactly the square-class relations of the discriminants. Every binary relation space without a word of weight one occurs. Independent fields give simultaneous control on a single arithmetic progression.

The rank identities, detection thresholds and realization of relation spaces are algebraic. Uniform selection and counting conclusions use the specific external arithmetic inputs identified in the individual notes, including estimates from [Nguyen-Dang](https://hexagonmath.org/pdf/2612.10995v1). The graph arguments are independent of those estimates.

