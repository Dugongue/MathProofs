# Intermediate tensor isomorphism problems with determinant conditions

## What can be identified exactly?

For explicit three-tensors over $\mathbf F_3$, write $P_j$ for comparison requiring determinant one on the first $j$ independent maps. Thus $P_0$ is ordinary TI and $P_3$ is special-linear TI. All degree identifications here use deterministic polynomial-time many-one reductions unless a model is specified. The [earlier catalogue](../TensorDeterminantComparisons/Catalogue.md) gives the surrounding problems.

The following table concerns a decision problem on **raw tensors**. When both inputs are isotopic to multiplication of commutative local algebras of residue field $\mathbf F_3$ satisfying the indicated conditions, require the first determinant to be one. Otherwise use ordinary comparison. The multiplication coordinates, algebra and radical need not be supplied. Put $d=\dim\operatorname{Ann}(J)$ and let $s$ be the last nonzero radical power, so $J^{s+1}=0$. Each entry designates the degree of a problem with fixed parameters.

| Socle dimension | $s=0,1,2$ | $s=3$ | Each $s\ge4$ | No length restriction |
|---|---|---|---|---|
| $d=1$ | $P_0$ | $P_0$ | $Q$ | $Q$ |
| Each $d\ge2$ | $P_0$ | $P_1$ | $P_1$ | $P_1$ |

Here $Q$ asks for determinant one on a space with a nonsingular symmetric form, inside an otherwise arbitrary linked system of tensors. It is the unrestricted ordered orthogonal color of [Filtered classes](FilteredClasses.md) with no other determinant tests. The form and all linked tensors must travel by the same maps. This differs from simply comparing two abstract forms. We have $P_0\le Q\le P_1$.

**The entire table still holds if all three determinants must be one.** More generally, take any fixed set of allowed triples of sign bits. If adding $(1,1,1)$ preserves this set the test has ordinary degree in every cell. Otherwise the displayed degrees hold. This covers all 256 predicates on a single transporter's three bits. An impossible activation condition leaves only the ordinary problem.

* [One determinant on local algebras](SocleDimension.md) proves recognition and the full one-sign result from socle dimension two onward. A square-zero ideal is forced by its size. A second construction changes the last radical power without adding a sign. In the short case the proof uses [Ivanyos and Qiao, Theorem 7](https://arxiv.org/pdf/1708.03495#page=6) and determines the possible signs on the isometry group. Section 7 handles all simultaneous sign conditions.
* [An orthogonal determinant and local algebras](OrthogonalCarrier.md) gives both directions of the $Q$ equivalence. A functional on a fourth symmetric power stores the whole linked system. The determinant survives on a specified summand of the middle degree, while the other contributions cancel in dual pairs. The result extends to every fixed higher degree and to the earlier tangent-dependent length $s=3\dim(J/J^2)$ with tangent dimension at least two.

In the original ten lower-interval labels the list is therefore $L1$–$L4$ at $P_1$, $L6$ and $L8$–$L10$ at $P_0$, and $L5,L7$ at $Q$. The connection to $Q$ gives an explicit common target for the two latter entries. Showing a reduction $Q\le P_0$ would settle both at once. The labels $L1,\ldots,L10$ here refer to multiplication tests, independent of the later numbered color palettes.

## Which comparison methods are completely classified?

| Method | What the new result decides | Limit of the converse |
|---|---|---|
| [Affine comparison](AffineComparison.md) | For arbitrary lists of correction spaces, decide existence of one affine output or a finite disjunction in polynomial time in the problem descriptions at fixed field and fixed final widths. | Only linear images of independent profiles and directions, constants and free subspaces. |
| [Five subspaces](FiveSubspaces.md) | Between $P_2$ and $P_3$ the new index functions are ordered exactly by coordinatewise comparison. Every positive member is incomparable with the full earlier four-subspace family in this model. | Affine mixing, even with finite disjunction. |
| [Prescribed and independent profiles](ProfileClasses.md) | A finite criterion for all comparisons of prescribed subspace demands. Sharp bounds for single-line demands, several higher-dimensional cases and small probes. Independent-value tests give a separate rank family. | Only the specified profile operations. Probe counts allow adaptive decisions where indicated. |
| [Filtered classes](FilteredClasses.md) | In each of the three intervals, one order theorem for arbitrary finite mixtures of named and permutable linear and orthogonal pieces. This includes all 4,095 original nonempty palettes per interval. | Visible subquotients, with polynomially many branches and no coherent lift assumption. |

For example the five-subspace family at height one already gives an infinite antichain by taking distinct singleton indices. Raising the heights gives arbitrarily long chains on every index. Even for one degree $d$ at height $h$, an affine round trip must retain a slot with at least $3dh$ coordinates. Only three bits enter the final acceptance test. This distinguishes the number of simultaneous determinant values a method retains from the number it tests at the end.

The single-output forward maps act on actual tensors. An affirmative disjunction with multiple outputs gives an OR of comparisons. The latter alone does not give a many-one reduction to one of its outputs. The form and filtration constructions apply with arbitrary coupled data. They include paths of linear maps with arbitrary orientations and commuting isometries, with cancellation of the irrelevant determinant contributions. They preserve the older ordered or permutable conditions where required.

## What signs can be removed on moving labels?

[Joint permutation signs and local frames](MovingLabels.md) gives two additional reductions.

1. In odd characteristic, joint sign equations on a colored code reduce to ordinary code comparison under the orbit hypotheses of Theorem 1. Actual orbits and diagonal correlations need not be provided. Small colors, hidden partitions and sufficiently large natural alternating actions can occur together. The result preserves the possible sign vectors, although the realizing comparison can change.
2. Signed moving matrix lists reduce to signed codes using small or transportable frames on individual indecomposables of a projected list. The total residual span can be unbounded and its global frames can require superpolynomial size. The two results compose when their hypotheses both hold.

## What remains unresolved?

These results do not establish the unrestricted reverse arrows in
$$
                  P_0\le Q\le P_1\le P_2\le P_3.
$$
They also leave unrestricted comparisons among the shared-reference, independent-sign and odd-automorphism variants unresolved, along with arbitrary moving label actions and unrestricted three-sign correction comparisons outside the affine model. In particular they do not answer [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). The results here are mathematical arguments. No priority or strict separation of unrestricted complexity classes is asserted.
