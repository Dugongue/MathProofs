# Tensor comparison by slice rank and symmetry

Informal, AI-assisted proofs for review. No claim of priority or formal verification. All tensors are dense over explicitly presented finite fields. The three spaces are named, with independent changes of basis. Ordinary comparison uses general linear groups (GL) and special-linear comparison uses determinant-one groups (SL). **The unrestricted question for $\mathsf{UP}\cap\mathsf{coUP}$ remains open in these notes.**

## Bounded slice rank over finite fields of odd characteristic

For every fixed $s$, the first result gives exact comparison counts on a polynomial-time test domain containing **every tensor of slice rank at most $s$ over the algebraic closure**, against arbitrary targets. It includes ordinary and special-linear comparison with no bound on any of the three dimensions or on the field size. The count belongs to total $\mathsf{FUP}$ with zero on failed source tests. It is deterministic polynomial time at polynomially bounded characteristic. The consequence for either comparison language is membership in $\mathsf{UP}\cap\mathsf{coUP}$ on this domain.

The proof has four steps.

1. [Recovering large subspaces](Subspaces.md) finds a product of subspaces on which the form vanishes. Their codimensions are bounded in terms of $s$. No input decomposition is needed. The test can accept some larger slice ranks.
2. [Comparisons in odd characteristic](Odd.md) retains all changes of complementary spaces in a linear category with involution. A linear identity recovers the remaining trilinear term by division by two. The quotient parameters have bounded dimension, but there may be arbitrarily many orthogonal signs.
3. [Simultaneous signs](Signs.md) proves that bounded projections suffice to detect a fixed geometric component and to count all such components. The key bound is on the rank of the subgroup of signs preserving a component.
4. [Exact rational counts and determinant images](Exact.md) combines the component calculation with connected group orders and yields counts with simultaneous determinant equations of signed binary exponents. The exponent needed for the determinant image is polynomial even when the number of components is exponential.

[Consequences](Consequences.md) gives the corresponding domains for bounded geometric rank and bounded analytic rank, as well as a recursive version allowing unbounded direct sums, field degrees and castling.

## Results in all characteristics

* [Bounded upper rank](Rectangles.md) gives deterministic polynomial-time GL and SL decisions, including extension degrees, whenever the matrices obtained by contracting in one mode all have bounded rank. Only a bound on the rational contractions is needed. Exact counts are in total $\mathsf{FUP}$. This condition differs from bounded slice rank. For example, [Odd, Section 7](Odd.md) gives a form of slice rank at most three with a high-rank contraction in every slot.
* [Projective slices](Projective.md) gives total $\mathsf{FUP}$ counts when the marked slices determine the full intertwiner algebra. It removes the semisimplicity requirement in the projective-generator setting and allows rectangular pencils, arbitrary multiplicities and marks in separate Frobenius orbits. Unmarked applications require recovery of a suitable family of marks. Explicit test domains and a density bound appear in Sections 7 and 9.
* [Noncentral diagonal stabilizers](Symmetry.md) treats tensor systems with recoverable lines. The main promise theorem uses transitive nonabelian socles and bounds on two groups controlling scalar ambiguity. A separate total theorem treats weighted multiplication tables of products of nonabelian simple groups with additional tensor data.

## Unrestricted stabilizers and conditional transfers

[Short lists of possible orders](Alternatives.md) gives a deterministic calculation of the reduced Lie algebra, dimension and local multiplicity of the stabilizer when the characteristic exceeds the sum $n$ of the three dimensions. The list of candidates for the binary logarithmic order level has length $O(n\log(n+2))$ in this range and $O(\min(n^2\log q,n^4))$ in general. The smart-query applications use the earlier full-order record theorem and its stated structural dependencies. The final approximation implications are sufficient criteria. The required approximations are not established here.

The rank-based results use the geometric component and fixed-dimensional group methods linked in the proofs. They are independent of the full-order certificate hypothesis and of the separate group promises in the last two notes.
