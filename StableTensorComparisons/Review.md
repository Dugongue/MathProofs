# Scope and literature review of six tensor proofs

This is an informal mathematical review of *Tensor separation laws*, revision 6f7b9d109b01b83c0d849b58662112ddc8c56430. The review found no counterexample or proof gap requiring withdrawal in the stated settings. It is neither external refereeing nor a priority determination. The literature comparisons below distinguish inherited tools from specific claims for further review.

## 1. Catalysts

The paired algebra uses the opposite product in the second coordinate. Both projections are faithful after restricting to the one-leg supports. The canonical block relation cancels by testing all finite sort-preserving homomorphisms. The argument against strict orbit degenerations separately needs equality of stabilizer dimensions. Support cancellation alone would not prove that assertion. The orthogonal-array rank formula and the Latin completion count pass these checks.

Inequivalent states constructed from arrays and multipartite catalysis have substantial precedents. See [SLOCC of absolutely maximally entangled states](https://arxiv.org/abs/2003.13639), [local unitary equivalence for arrays](https://arxiv.org/abs/2411.04096) and [tensor rank and stochastic catalysis](https://arxiv.org/abs/1003.3059). Flat nonzero spectra do not imply full rank on every smaller side. The specific issue here is finite orbit-boundary incomparability after an arbitrary common tensor factor. [Weighted cancellation](Phases.md) now handles arbitrary products from a continuous family on four parties.

## 2. Wires

The field multiplication twist is classical, of Albert generalized twisted-field type. The nonisotopy argument uses the noncommuting normalized right translations only on the nonzero table. The coefficient comparison is valid because the distinct Frobenius powers have degrees below the field size. In the diagonal degeneration the axis terms have exponent positive $N$, so the parameter tends to zero. Opposite triangular factorizations give the capacity lower bound. Conditional averaging for the limit is performed separately on each Latin component.

**Extension to the raw tensors.** The two untrimmed duplicated division tables are also incomparable under every common positive power with arbitrary nonzero catalyst. Their block relations cannot be isomorphic: the unique output of degree $2N-1$ singles out the axes, whose unique full row and column distinguish the zero inputs. Restricting to the complements would identify the nonzero Latin tables. For powers and catalysts the unweighted homomorphism argument recovers the original relation. In the stabilizer equations for a power, write $A_x+B_y+C_{B(x,y)}=0$ with vector labels and componentwise multiplication. Setting $y$ equal to the zero vector forces the first list constant, and setting $x$ to zero forces the second constant. Surjectivity forces the third constant. The same dimension argument as for the Latin support now excludes strict degenerations. The finite-field contraction metrics and the complex duplicated tensor spectra are separate observations.

## 3. Companions

The congruence choice for each new prime is one modulo eight, one modulo every small odd prime and one modulo every earlier selected prime. The norm conics are locally soluble, including at the auxiliary ramified prime by reciprocity. The generator obstruction uses maximal-order spans of the tensor-power lattices. It does not require the tensor product of integer rings to be maximal. A rational component is essential to the stated projection proof. The independent ideal classes can be shared across members as shown in [partition costs](Mixed.md).

Class-group orbit parametrizations precede this argument. Compare Bhargava, *Higher composition laws I*, and [O'Dorney on Dedekind domains](https://arxiv.org/abs/1508.02777). For ideal equivalence see also [Marseglia](https://arxiv.org/abs/1805.09671). The specific refinement to check for priority is the exact simultaneous number of rational primes for every subfamily and power.

## 4. Determinants

The criterion compares the standard product lattice with an ideal twist. The doubling condition in the class group is required only without a rational coordinate. In the other case the scalar correction is an invertible element of the localized rational integer ring. With no rational coordinate, replacing selected two-primary generators by halves need not preserve the original subgroup, but produces a containing subgroup with the required doubled classes and no larger generator count. This is why Chebotarev can supply an optimal set. The formula concerns independent slot maps, with the stated special repeated-slot case. It gives no general diagonal-action criterion.

## 5. Cuts

The exact cut mixture uses [Vrana and Christandl](https://arxiv.org/abs/1603.03964) on a single product and [Naslund](https://arxiv.org/abs/1701.04475) for the partition-rank upper bound. See [Christandl, Vrana and Zuiddam](https://arxiv.org/abs/1709.07851) for quantum functionals and [On quantum functionals for higher-order tensors](https://arxiv.org/abs/2604.18283) for related separations and direct sums. A general statement that grouped tests can improve singleton bounds would overlap prior work.

For the joint exponent proof the projected covering polyhedron is pointed and the finite optimum admits an extreme minimizer. The probability estimate on ordinary components and one-ended attachments bounds the union of their splitting events by the total expected cut weight, with no independence assumption. Empty unmarked sets cost zero. When there are two or three parties every cut is already singleton up to complement. The specific sharp bound concerns the smaller of two optimized benchmarks on complex hypergraph direct sums.

## 6. Trees

The exact word formula uses connected propagation and a cut isolating each tree edge. The smallest-face dimension governs the polynomial correction even when the first-order exposed face is larger. For example take edge columns $(2,2)$ and $(4,1)$ of bond dimensions. In log coordinates the segment is $(\log 2,\log 2)+t(\log 2,-\log 2)$ for $0\le t\le1$. The objective is $2(2^t+2^{-t})$, minimized only at the first endpoint, while the gradient there exposes the whole segment. Thus the exponent of the polynomial loss is zero. Rounding in a bounded tube avoids any rationality assumption on the face. No leading constant or unrestricted graph version is asserted.

**Further extension.** The full finite-power theorem holds for a common connected hypergraph in which deleting any one hyperedge disconnects it. Indeed a component of the deletion gives a cut crossing only that edge. Restriction to the smallest common label set and equality at incident vertices still propagates globally. Thus the same exact multinomial sum holds, with the same minimal-face correction, since its proof uses only the bond columns. This includes hyperedges of arbitrary sizes.
