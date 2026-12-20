# Border ranks of symmetric tensors from graphs

**Real feasibility.** For a graph with adjacency matrix $A$ on $m$ vertices consider the cubic
$$
 \sum_i x_i^3+3z\,x^\top A x+3z^2w.
$$
The ordinary and symmetric real Euclidean border ranks are both $m+2+b_{\mathbb R}(A)$, where $b$ minimizes rank after arbitrary diagonal changes and deletion of vertices at unit cost. Deciding either rank threshold is complete for the existential theory of the reals on this family of fully specified symmetric zero-one tensors. Over the complex numbers the matching formula uses complex diagonal changes.

**Approximation.** There is a constant-factor NP-hard gap separating affirmative real symmetric upper bounds from negative ordinary complex lower bounds. The negative conclusion survives arbitrary complex perturbations of sufficiently small constant relative Frobenius norm. For this gap even the cubic with the last monomial omitted and bounded-degree graphs suffices.

## Proofs

1. [Diagonal completion and a six-row example](CubicDiagonal.md) relates both complex border ranks to a matrix minimum to within two terms, with a subset sum reduction.
2. [Binary approximation gap](CubicGap.md) converts a bounded-occurrence satisfiability gap to a rank gap and removes signs and weights. [Stability](CubicRobust.md) proves the perturbation bound.
3. [Exact formula](CubicExact.md) removes the two-term uncertainty with one monomial. Over the complex numbers it also includes the two border cactus ranks via Ganz's common-subspace theorem.
4. [Square classes](CubicFields.md) treats split formal degenerations over fields of characteristic zero. It gives unbounded differences between the real and complex answers and a failure of a local test over the rationals.
5. [Real completeness](RealCompleteness.md) reduces bounded real feasibility using a six-row matrix with an interval of real responses.
6. [Higher orders](OddDegree.md) extends the formula to every fixed odd order at least three. In particular, taking its fixed positive definite integral moment matrix in the real case gives the same completeness result on the displayed family there. Simply use the graph from step 5 and replace the additive offset $m+2$ by $ms+2$ for order $2s+1$.

These are informal mathematical proofs submitted for review.
