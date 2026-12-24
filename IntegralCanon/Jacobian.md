# Graph canonization from the critical group

For a connected finite simple graph $`X`$ with Laplacian $`L`$ write
```math
K(X)=\mathbb Z^{V(X)}_0/L\mathbb Z^{V(X)}
```
where the subscript denotes coordinate sum zero. This is a finite abelian group, since the Laplacian has kernel the constants over the rationals by its sum-of-squares form. Its presentation in the basis $`e_v-e_o`$ for $`v\ne o`$ is the reduced Laplacian with row and column $`o`$ deleted, since the columns sum to zero. Write $`r_p(X)=\dim_{\mathbb F_p} K(X)/pK(X)`$.

**Theorem.** Delete all bridges, and for each remaining connected piece $`Y`$ retain the primary parts of $`K(Y)`$ with $`r_p(Y)\le r`$. Suppose that in each piece every nonzero vertex difference $`e_u-e_v`$ for $`u\ne v`$ survives in this product. There is a deterministic $`n^{O(r)}`$-time canonical form, also with ordered vertex colors. The condition is polynomial-time testable. In particular this holds whenever all critical groups of the pieces have generator rank at most $`r`$, or when the original connected graph has critical group of generator rank at most $`r`$.

Here and below a one-vertex piece satisfies the separation test vacuously. The rank condition concerns a finite abelian group. It is independent of the number of cycles used in a presentation.

## Separating vertices

For clarity we recall the graph Abel–Jacobi fact of [Baker and Norine](https://arxiv.org/abs/math/0608360). In a bridgeless connected graph the classes $`q(v)=[e_v-e_o]`$ are pairwise distinct. Otherwise an integral function $`f`$ would satisfy $`Lf=e_u-e_v`$ with $`u\ne v`$. Take the nonempty proper set where $`f`$ attains its maximum. Summing $`Lf`$ there gives the sum of the positive integer drops across its cut. The right hand side gives at most one. Hence the cut has one edge, a bridge.

Root each piece in turn at every possible $`o`$, using the reduced presentation above. Root-preserving isomorphisms transport all the values by an induced isomorphism of the finite group. Whether two projected values coincide is independent of the root by subtraction. Use the [simultaneous coordinate theorem](Coordinates.md) and take the least of the resulting labeled graphs, retaining any given vertex colors. All presentations have polynomial bit size. This proves the assertion for one piece.

Across a bridge joining two sides, the group is the direct sum of the groups of those sides. In the degree-zero lattice quotient first kill the difference of the two endpoints, which is the Laplacian of the indicator of one side up to sign. Every degree-zero vector then has a unique representative of degree zero separately on each side. The remaining Laplacian relations are exactly the two internal lists, since the extra terms at the endpoints are multiples of the killed difference. Iteration proves the direct sum assertion. Each summand has primary ranks at most those of the whole.

The pieces form a tree linked by the deleted bridges. Root that tree in turn at each possible piece. Process upward, supplying at each vertex its original color, the multiset of codes for the child pieces attached there and a flag for the attachment to the parent. Canonize that colored piece and store its ordered graph with the child codes in sorted order at the corresponding positions. Induction on the tree shows that equality of codes means precisely an isomorphism respecting the attachment. To obtain an ordinary labeled graph recursively expand the pieces in that order and restore the bridges. Minimize over roots and sort connected components for a disconnected graph. The recursive data can be stored as trees with length delimiters, with polynomial total size even if a copy for every subtree is kept. No permutation between repeated components needs to be tried.

## Every graph occurs inside a graph with cyclic critical group

**Extension theorem.** Every finite simple graph occurs as an induced subgraph of a polynomial-size simple bridgeless graph with cyclic critical group. Such an extension can be constructed in deterministic polynomial time given an ordering of the vertices. The construction does not prescribe an isomorphism-invariant choice of extension.

First adjoin a new universal vertex to the input if needed to get a connected graph $`F`$ on $`n\ge2`$ vertices, preserving the old induced subgraph. The empty case can be treated by a triangle. Add a further vertex $`o`$, joining it to every $`i\in V(F)`$ by internally disjoint paths of positive lengths $`l_i`$ with fresh interiors. Every edge of $`F`$ belongs to a cycle through $`o`$. Every path belongs to such a cycle using a neighbor of its endpoint. The resulting graph is simple and bridgeless.

For the reduced Laplacian presentation at $`o`$, put the value at $`o`$ equal to zero. Along path $`i`$ let the first vertex have generator $`x_i`$. The degree-two relations express the successive generators as $`2x_i,3x_i,\ldots,l_i x_i`$, with the same endpoint convention for length one. These eliminations have unit pivots. The remaining vertex relations have coefficient array
```math
C=I+L_F\operatorname{diag}(l_1,\ldots,l_n).
```
The presentation may use its transpose, which has the same Smith factors. Each leading square submatrix $`C_j`$ has positive determinant, since its added term is similar by a positive diagonal change to a positive semidefinite symmetric matrix.

Choose lengths in the input order so that each $`C_j`$ has cyclic cokernel. A nonsingular integer matrix has cyclic cokernel precisely when its corank is at most one modulo every prime, by the invariant factors. Begin with $`l_1=1`$. In the next step the old leading block is unchanged. Primes not dividing its determinant are harmless. At a prime dividing it, the old rank is $`j-2`$ for the step of size $`j`$. When the new length is zero modulo this prime the last column is a unit vector and the rank is at least $`j-1`$. Some minor of order $`j-1`$ is then nonzero. It is affine in the new length since only the last column varies. At most one residue is forbidden at this prime.

If there are $`b`$ distinct primes dividing the old determinant, avoidance of one residue for each is a translate of avoiding zero at each, by the Chinese remainder theorem. We use the following weak consequence of [Iwaniec's theorem on the Jacobsthal problem](https://doi.org/10.1515/dema-1978-0121). For $`b`$ distinct primes every interval of $`O((b+1)^4)`$ consecutive integers, with a sufficiently large absolute constant, contains an integer coprime to their product. The cases $`b=0,1`$ are immediate. Thus a suitable positive length exists in this range. Factoring the determinant or finding the forbidden residues is unnecessary. Try lengths in increasing order, testing cyclicity by Smith form.

For completeness the lengths stay polynomial throughout. If all previous lengths are at most $`n^5`$, Hadamard's bound gives $`\log_2|\det C_{j-1}|=O(n\log n)`$, hence $`b=O(n\log n)`$. The next bound $`O((n\log n)^4)`$ is below $`n^5`$ for sufficiently large $`n`$, uniformly in the stage. Induction applies, and the finitely many smaller input orders affect only absolute constants. Thus the extension has $`O(n^6)`$ vertices. The same argument bounds the total bit cost polynomially by the integer normal form bounds in [the coordinate proof](Coordinates.md).

## What this means for isomorphism

The cyclic class therefore contains induced graphs of arbitrary complexity. The length selection may depend on the input order. Canonizing one selected extension and restricting to the old vertices would require compatible selections on isomorphic inputs, even if the old vertices were marked.

There is a concrete symmetry distinction. On any connected bridgeless graph the action on the critical group gives an affine action on the vertex labels $`[e_v-e_o]`$, with translation $`[e_{g(o)}-e_o]`$ for an automorphism $`g`$. The labels are distinct, so this embeds the automorphism group into the affine group of $`K(X)`$. For cyclic $`K(X)`$ that affine group is an extension of an abelian group by an abelian group. Thus its subgroups are metabelian. In particular one cannot require all permutations of an induced five-clique to extend in this class, since the symmetric group on five letters is not metabelian. This observation concerns symmetry-preserving extensions. It does not preclude other reductions.
