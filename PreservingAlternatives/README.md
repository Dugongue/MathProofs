# When preserving alternatives changes decidability

The simplest example is a network of copies of the Boolean matrix with rows $11$ and $10$. A path of any finite length has decidable existential support comparisons. Joining the ends into a cycle gives computably enumerable completeness. Two parallel edges already suffice. The local matrices have not changed.

Each vertex takes one vector indexed jointly by its incident edge indices. Its entries are unknown finite subsets of the natural numbers. A network evaluation takes the union, over allowed configurations, of the sums of one chosen exponent per vertex. The tests compare two such outputs by inclusion. Arbitrary finite instances can reuse vectors and pin indices. One evaluation alone is a finite computation.

## Results

| What can vary | Decision boundary |
|---|---|
| [Tensor support](Tensor.md) | Connectivity in every restricted box and local refinement of overlapping neighborhoods characterize existential decidability. Failure of either test gives arithmetic universality. |
| [Interaction graph](Tensor.md) | For nonempty edge matrices with nested rows, the nonrectangular edges must form a forest. The cycle rank counts the fewest edge deletions needed for decidability. |
| [Grouped tensor powers](Tensor.md) | First hard power is one for failing supports, two for other nonrectangular supports, and never for rectangular supports. |
| [Order of quantified moves](Arithmetic.md) | Positive equations of finite sets with union and sumset realize the entire arithmetical hierarchy. A final universal block can be eliminated. |
| [Geometric observations](Geometry.md) | Every fixed finite family of rational directional maxima gives a decidable theory. Preserving the full convex hull of signed lattice supports in dimension at least two suffices for arithmetic. |
| [Retained values and scalar operations](Truncation.md) | Every fixed top $k$ is decidable for affine lifts. A nonzero additive defect of a polynomial with nonnegative coefficients restores arithmetic even for the maximum alone. |

## What the distinction measures

The rank-two triangle matrix and the two by two identity have the same rational flattening rank. Only the identity can directly read two independent alternatives by the tests of the tensor chapter. Yet the grouped square of the triangle can do so too. In the convex setting, even a quotient that loses every nonvertex can encode products through segment directions. These examples distinguish the information needed to implement arithmetic from the number of values stored.

The scalar construction combines the power-of-four grammar of [Jeż](https://ii.uni.wroc.pl/~aje/prace/CSR2009.pdf#page=3) with the progression argument of [Ganz](https://hexagonmath.org/pdf/2612.00860v1#page=166). It uses only nonnegative exponents. The convex theorem instead uses the availability of both signs. The network theorem concerns comparison of finite supports. It makes no assertion about ordinary numerical tensor contraction, rank computation or tensor isomorphism.

**Status.** Written research proofs for review. [Tensor](Tensor.md) includes a Lean proof of the union construction from two isolated endpoint rows in a restricted box. The combinatorial classification, hierarchy transfers, geometric argument and complexity bounds are informal. No independent peer review or priority is claimed.