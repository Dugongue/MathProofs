# Tensor isomorphism by Frobenius orbits, incidence graphs and rare slices

These research drafts study ordinary three-tensor isomorphism over finite fields. A source is uniform on all arrays of the indicated shape. The target may be arbitrary. The three modes are distinguished, and the maps are independent invertible changes of bases. The results have different guarantees.

## Cubes over all finite fields

**[Frobenius orbits of six-cycles](CycleRefinements.md)** gives a deterministic source test, complete invariant and compressed description of all transporters in $2^{O(n)}\operatorname{poly}(\log q)$ bit operations. A canonical representative and an explicit list of all isomorphisms take $2^{O(n)}q^{O(1)}$. The decline probability is $O((\log n)^3/\sqrt n)$ uniformly in the field size.

One fixed system of quadratic equations now suffices. Its solutions over finite extensions come in conjugate families. These families supply extra marked vectors without increasing the number of variables. This removes the growing period in the exponent of [the earlier high-density result](../TensorCyclesAndSearch/LongCycles.md).

For any $q\to\infty$ the explicit listing bound is $q^{o(n)}$. For fixed $q$ it is exponential. These are guarantees on a recognizable class. They give no bound for the cost of completing a declined comparison.

## Fixed fields and the missing algorithm

**[A reduction to planted MinRank](SmallField.md)** uses $m=d^2+1$ random square slices of side $n$, with $d=\lfloor\sqrt n\rfloor-C$ for a sufficiently large constant $C$. In the planted law one uniformly hidden projective combination is conditioned to have nullity at least $d$.

A distinguisher of cost $T$ with inverse-polynomial advantage would give bounded-error listing in $q^{O(\sqrt n)}(1+T)$ time on a fraction $1-q^{-\Omega(\sqrt n)}$ of uniform source cubes. The guarantee permits arbitrary presentations of these sources. The paper also derives a Poisson law for the number of rare directions and limitations on tests using low-degree entry polynomials or partial observations.

An efficient distinguisher is an open step. The degree and query bounds do not rule one out. The fixed-field subexponential question in [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14) remains unresolved.

## Rectangular tensors

For **every** sequence $n\le c\le 2n+2$ and $q\to\infty$, ordinary isomorphism of $n$ by $n$ by $c$ arrays has deterministic $q^{o(n)}$ recognition and full transporter listing on a class of source probability $1-o(1)$. The four rows below give the proof by cases. Finitely many cases suffice even for a sequence moving between them.

| Width $c$ | Construction | More general dimensions |
| --- | --- | --- |
| $n\le c\le2n-3$ | [Rectangular cycles, especially §6](CycleExtension.md) | $a\le b\le c$, $a\to\infty$, $a+b-c\ge3$ |
| $2n-2$ | [Zero pairs over extensions](BoundaryTwo.md) | $a\le b$, $c=a+b-2$, $a\to\infty$ |
| $2n-1$ | [Two Hamiltonian cycles](BoundaryOne.md) | $a\le b$, $c=a+b-1$, $2a-b\to\infty$ |
| $2n$ through $2n+2$ | [Regular incidence graphs](GraphAnchors.md) | Includes further families near integer multiples of $n$ |

The first three papers measure time as $q^{o(c)}$ for their more general dimensions. The last uses dimensions comparable to $n$. The results also cover uniform $c$-dimensional spaces of square matrices under left-right equivalence in the indicated width range. Indeed the $c$-slice map of a random array is injective except with probability at most $q^{c-n^2}$. Conditional on injectivity its image is uniform, every ordered basis gives an equivalent presentation, and the label map is uniquely determined by the two ambient maps.

These are asymptotic statements. They give no concrete security estimate and make no distributional claim for alternating or symmetric tensors.
