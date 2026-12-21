# The sharp defining degree of a three-factor Segre secant

For complex tensors of format $r\times r\times r$, the minimum degree bound for equations defining the border rank at most $r$ locus set-theoretically is
$$
                            \exp(\Theta(r^2)).
$$
The lower bound already holds with just a constant number of slices, and at an explicit integral exterior point. These manuscripts strengthen [the earlier degree and generator estimates](../OrbitAndSecantEquations/README.md). They are informal mathematical proofs for independent review.

1. [Quadratic exponent](SecQuadratic.md). Alternating commutator data force a subrepresentation of a prescribed dimension vector even under degeneration. A fixed system of 64 Schubert conditions then gives exponentially many points on a line. The matching upper estimate follows from the degree of the parametrization.
2. [Explicit exterior tensors](DetSegre.md). Section 4 constructs the point with the sharp exponent in polynomial time. Every separator there also requires exponential cost as a sum of products of powers or a limit thereof, counting summands and distinct base degrees. The exponents are unrestricted.
3. [Many hard equations](SecQuiverGenerators.md). At one point at least $\exp(\Omega(r^4))$ independent polynomial generators of degree $\exp(\Omega(r^2))$ or higher are needed locally. This also holds for border cactus rank, as does the separating degree lower bound. The degree upper bound in item 1 uses ordinary rank parametrization and concerns the border rank locus.
4. [Concise tensors](ConciseGenerators.md). With all flattening ranks full, the generator count obtained here is $\exp(\Omega(r^{5/2}))$. The argument also works for the principal component of commuting tuples and, in the indicated dimensions, a chart of the variety of reductions.
5. [Multiplicity comparison](RepSegre.md) and [effective bounds](RepEffective.md). In a neighborhood of rectangular weights, rank $N+1$ in dimension $N$ suffices asymptotically for the full multiplicities of any single orbit, and rank $N$ does not. The proof gives versions for sums of powers and partially symmetric tensors.

In items 3 and 4 the counted generators each require border arithmetic circuits of size at least $\exp(\Omega((\log r)^2/(\log\log r)^2))$, using the external arithmetic theorem in [the circuit transfer](../OrbitAndSecantEquations/Transfer.md). This conclusion concerns ideal generators. The unrestricted circuit complexity of every separator at the explicit exterior point remains a separate question.
