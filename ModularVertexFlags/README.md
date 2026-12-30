# Graph isomorphism via commutator ideals and vertex flags

AI-assisted informal proofs for review. No priority claim or unrestricted GI upper bound is intended.

## Theorem

Use graph adjacency and color projections over a fixed prime field, optionally augmented by matched invariant matrices. Let $E$ be the simultaneous centralizer algebra on the source vertex space. Suppose the matrix sizes in the simple factors of $E/\operatorname{rad} E$ are bounded by a fixed constant. Then graph isomorphism and the full isomorphism coset are computable in deterministic polynomial time. There is no bound on extension degrees, number of factors or radical depth.

Equivalently the multiplicity of each indecomposable summand of the vertex module for the given matrices is bounded. Indeed the endomorphism ring of each indecomposable is local by Fitting's lemma. The standard Krull–Schmidt description of the endomorphism algebra modulo its radical gives one matrix factor per isomorphism type over its residue division ring, a field by Wedderburn. The matrix size is its repetition count.

* [Vertex flags](Flags.md) derive nested partitions from radical powers. Only the directions visible on within-block differences need be used. A commutator ideal gives a simpler sufficient test.
* [Local transport and assembly](Algorithm.md) use at most $d$ determining differences at a split with matrix size $d$. The resulting tree group admits polynomial color transport.

The test applies to exclusion of a prescribed phase translation by matching each source phase color with its successor on the target. A self-comparison gives the full automorphism order for the chosen structure and hence a square-order test. Phase colors on a self-comparison retain only the phase-preserving subgroup.

## A comparison with characteristic zero

For context see [Evdokimov and Ponomarenko on cellular algebras](https://theory.cs.uni-bonn.de/ftp/reports/cs-reports/1995/85136-CS.pdf). The following comparison fixes the input matrices to adjacency, color projections and the all-ones matrix. It makes no assertion about the multiplicities after other refinements.

For $r\ge 1$ use $V_r=\mathbb F_2[t]/(t^{2r+1})$ with the symmetric pairing

$$
(f,g)=[t^{2r}]fg+[t^{2r-2}]fg.
$$

The Gram matrix is nonsingular by its antidiagonal. Even and odd powers give orthogonal nondegenerate spaces. Both are nonalternating by the self-pairings of $t^r$ and $t^{r-1}$. Each admits an orthonormal basis. To see this split off unit vectors until the remainder is alternating, then absorb each hyperbolic plane into one unit line. For a unit $u$ and a hyperbolic pair $a,b$ orthogonal to it, the three vectors $u+a,u+b,u+a+b$ are orthonormal.

In the combined bases multiplication by $t$ is self-adjoint and swaps parity. Its binary matrix is adjacency of a simple bipartite graph $H_r$ with shores of sizes $r,r+1$. Modulo two it is a single nilpotent Jordan block of length $2r+1$.

Take the disjoint union of $H_1,\ldots,H_k$ and add one universally adjacent vertex of a separate color. Over the binary field the old adjacency extended by zero and the hub projection belong to the generated algebra. For just these two operators the indecomposables are distinct, each occurring once. Enlarging the operator algebra cannot create a repeated indecomposable here, since restricting two equal nonzero summands would give repeated summands for the smaller algebra. Thus the theorem applies with bound one.

Over the rationals each old bipartite block has a zero eigenvector by its unequal shore sizes. Their span intersected with the zero-sum hyperplane has dimension at least $k-1$. It carries identical one-dimensional summands for all listed matrices, since the new hub sees zero total. Its orthogonal complement is invariant by symmetry. This gives multiplicity at least $k-1$ on $(k+1)^2$ vertices.

The bounded multiplicity hypothesis is substantive. For an uncolored empty graph in sizes prime to the characteristic the zero-sum space already gives $n-1$ identical summands for the listed operators.
