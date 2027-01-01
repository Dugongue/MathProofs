# Rigid graphs, spectral bands and paired observations

**Main classical result.** For each fixed rational $R\ge0$, graph isomorphism and full automorphism group recovery are in deterministic polynomial time if all adjacency eigenvalues outside $[-R,R]$ are simple. Inside that band both the number and the multiplicities of eigenvalues are unrestricted. The same result allows repeated exterior roots of bounded multiplicity and bounded algebraic degree. It applies to nonrigid graphs as well.

**Scope.** These are informal mathematical proofs for review. No priority claim is made. Unrestricted rigid graph nonisomorphism in promise $\mathsf{UP}$ is unresolved by these arguments. The classical results use established permutation group algorithms. The growing-parameter results additionally rely on earlier work with recent preprint inputs.

## Reading order

* [The spectral theorem and an explicit family](Examples.md) gives the short proof and constructs connected rigid graphs with growing minimum degree and unbounded multiplicities at both $-2$ and $(1+\sqrt5)/2$.
* [Multisets of cosets](Cosets.md) compares weighted lists in potentially exponential permutation domains. A series with small steps reduces this to ordinary strings. A separate reduction covers large elementary abelian steps with small conjugation image.
* [Components with shared names](Components.md) combines local comparisons without choosing independent renamings or enumerating component permutations. Even unboundedly many exceptional neighbors are allowed if the number per name is small.
* [Approximate separation and spectral bands](Spectra.md) proves the reduction to those components. Equitable refinement converts average disagreement of adjacency rows into a bound on the edges left after toggling dense blocks. It includes a local spectral excess bound and a rectangular version.
* [Paired observations](Paired.md) gives a robust inequality for approximate positive semidefinite rank and a sufficient condition for polynomial-time comparison. Two independent readings of the same hidden vertex constrain how many well separated rows an invariant class can have.
* [A joint test](Joint.md) allows different sufficient conditions on different ordered pairs of colors. For every graph that fails, one block simultaneously has high approximate rank of its observation law and a large repeated singular value seen by an unresolved row difference. Passing is decidable directly from the graph.

## Parameters and dependencies

In the growing-parameter version one can allow multiplicities $O(\sqrt{\log(n+2)})$ outside a symmetric band of radius $2^{O(\sqrt{\log(n+2)})}$. The same multiplicity bound can be imposed on large singular values of individual blocks in the joint test. These claims use [the geometric and transport results](../RigidGraphComparison/README.md) with their inputs, including [Ye's preprint](https://hexagonmath.org/2701.00751v1). The classical simple-exterior proof uses [Luks](https://doi.org/10.1016/0022-0000(82)90009-5) and elementary geometry of a line in place of these stronger inputs.

The observation laws serve to state and prove sufficient conditions. The algorithms use deterministic finite graph and group operations.
