# Spectral bands, affine fibers and finite-field tensor comparison

Informal proofs for independent review. The results concern specific families and a group order formula. There is no claim of priority, a general graph isomorphism algorithm in polynomial time, unrestricted two-sided unambiguity, or a general reduction from special-linear to ordinary tensor isomorphism.

## Graphs

* [Exterior multiplicity](Exterior.md) gives deterministic polynomial-time comparison if, outside a fixed interval $[-R,R]$, every adjacency eigenvalue has multiplicity at most a fixed $d$. Algebraic degrees are unrestricted. The argument uses classical results permitting cyclic factors of arbitrary prime order. It also treats rectangular blocks. Section 5 gives a separate improvement to growing parameters under additional preprint inputs.
* [Affine fibers](Fibers.md) gives deterministic polynomial-time comparison for a family of strongly regular graphs. It permits sparse errors in every row and column. Three differences in each variable recover coordinate axes up to an explicitly bounded action. An exterior-square formula gives the size of the group fixing each fiber, and a counting argument gives rigid examples in which every row has the same positive number of changed directions. These graphs fail the earlier block test started at the constant coloring.

## Finite-field tensors

* [Hidden frames](Frames.md) gives deterministic exact counts for ordinary and prescribed-determinant comparisons for full-spark cubes of side $n$ with $n+c$ hidden terms, for fixed $c\ge1$ and $n\ge2c+2$. The main addition is the case $c=1$ with arbitrary weight repetitions. The case $c\ge2$ uses the earlier extraction and frame results. The field size and characteristic may vary.
* [Weighted étale algebras](Orientation.md) counts Frobenius-compatible matchings with prescribed determinant in polynomial time without choosing a splitting. This supplies the sign needed even when there are factorially many candidate permutations.
* [Two bounded matrix groups](Operators.md) gives a stabilizer order formula using an ideal of bounded codimension. The algorithmic consequence for a single qualifying operator comparison uses the previously stated geometric chart and connected-order algorithms. It gives total unambiguous polynomial-time counts, and deterministic counts at polynomially bounded characteristic.

## Related work

The graph arguments use [Luks and Miyazaki](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf), the binary affine construction of [Dbouk, Germany, Mouawad and Najem](https://arxiv.org/abs/2612.24914), and the indicated earlier results. The list and neighborhood-cover methods overlap with [Graph isomorphism parameterized by rank-width, treewidth and leafage](https://hexagonmath.org/pdf/2612.07401v1). For the general tensor question see [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).
